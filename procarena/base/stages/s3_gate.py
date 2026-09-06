"""S3 -- the faithfulness gate (design 4).

A cheap high-recall screen in front of an expensive high-precision adjudicator:

    screen (Flash/high, binary)  --lossless-->  pass
                                 --lossy----->  adjudicate (Pro/high)
                                                  not genuine -> pass, it was a false positive
                                                  genuine     -> regenerate S2 with `missing`
                                                                 and screen again, once

The two screens are not the same call.  Pass 1 carries the flag-on-doubt instruction: a
false positive there costs one Pro call, a false negative ships a lossy base task.  Pass 2
drops the bias.  By then the description has been repaired against concrete feedback, so
flag-on-doubt would mostly manufacture false positives -- and on this pass a flag can end
in dropping the record, which is not a cost a bias should be allowed to force.

A record judged genuinely lossy on the second pass drops immediately with
`wellrounded_lossy` and receives no further processing; S4 never runs on it.
"""

from __future__ import annotations

from dataclasses import dataclass, field

from .. import prompts
from ...common import replies
from ...common.config import Config
from ...common.corpus import Task
from ...common.journal import Journal
from ...common.llm import Client
from . import s2_prompt

LOSSY = "lossy"
LOSSLESS = "lossless"


@dataclass
class Result:
    ok: bool
    prompt: str = ""
    status: str = ""
    detail: str = ""
    screens: list[str] = field(default_factory=list)
    adjudications: list[dict] = field(default_factory=list)
    regenerations: int = 0

    def summary(self) -> dict:
        """The `gate` block of the emitted record (design 7)."""
        last = self.adjudications[-1] if self.adjudications else {}
        return {
            "screen": self.screens[-1] if self.screens else "",
            "screens": list(self.screens),
            "adjudicated": bool(self.adjudications),
            "genuine": bool(last.get("genuine", False)),
            "missing": last.get("missing") or None,
            "regenerations": self.regenerations,
        }


def _screen(task: Task, client: Client, config: Config, journal: Journal, *,
            wellrounded_prompt: str, modified_plsql: str, biased: bool,
            index: int) -> str:
    prompt = prompts.S3_SCREEN.format(
        dialect=prompts.DIALECT_NAMES[task.dialect],
        database=task.database,
        schema=task.schema_text,
        wellrounded_prompt=wellrounded_prompt,
        modified_plsql=modified_plsql,
        bias=prompts.S3_SCREEN_BIAS if biased else "",
    )
    reply = client.complete(prompt, model=config.screen_model,
                            effort=config.s3_screen_effort, label=f"s3.screen{index}")
    verdict = _read_verdict(reply.text)
    journal.call("s3_screen", reply, label=f"pass{index}", biased=biased,
                 verdict=verdict)
    return verdict


def _read_verdict(text: str) -> str:
    """One word, or the flag if the model would not keep to one word.

    Defaulting an unreadable screen to `lossy` rather than to `lossless` keeps the failure
    mode on the safe side: a wrong `lossy` costs one adjudication, a wrong `lossless`
    ships an unchecked prompt.
    """
    lowered = text.strip().strip("`.\"' \n").lower()
    if lowered == LOSSLESS or lowered.endswith(LOSSLESS):
        return LOSSLESS
    if lowered == LOSSY or lowered.endswith(LOSSY) or LOSSY in lowered:
        return LOSSY
    return LOSSLESS if LOSSLESS in lowered else LOSSY


def _adjudicate(task: Task, client: Client, config: Config, journal: Journal, *,
                wellrounded_prompt: str, modified_plsql: str, index: int) -> dict:
    prompt = prompts.S3_ADJUDICATE.format(
        dialect=prompts.DIALECT_NAMES[task.dialect],
        database=task.database,
        schema=task.schema_text,
        wellrounded_prompt=wellrounded_prompt,
        modified_plsql=modified_plsql,
    )
    reply = client.complete(prompt, effort=config.s3_adjudicate_effort,
                            label=f"s3.adjudicate{index}")
    try:
        parsed = replies.parse(reply.text, ("genuine", "missing"))
        genuine = parsed.data.get("genuine")
        if isinstance(genuine, str):
            genuine = genuine.strip().lower() in ("true", "yes", "1")
        verdict = {"genuine": bool(genuine),
                   "missing": str(parsed.data.get("missing") or "").strip()}
    except ValueError as error:
        # An unreadable adjudication is treated as "not genuine": the adjudicator exists
        # to overturn an over-eager screen, and a reply we cannot read is not evidence
        # that anything is actually missing.
        verdict = {"genuine": False, "missing": "", "unparseable": str(error)}
    if verdict["genuine"] and not verdict["missing"]:
        # A genuine verdict with nothing concrete to add cannot drive a regeneration.
        verdict["genuine"] = False
        verdict["downgraded"] = "genuine=true with no missing information"
    journal.call("s3_adjudicate", reply, label=f"pass{index}", **{
        key: value for key, value in verdict.items() if key != "missing"})
    journal.event("s3_missing", index=index, missing=verdict["missing"][:4000])
    return verdict


def run(task: Task, client: Client, config: Config, journal: Journal, *,
        wellrounded_prompt: str, modified_plsql: str, rules: list[str]) -> Result:
    result = Result(True, prompt=wellrounded_prompt)

    for index in range(1, config.correction_loops + 2):
        biased = index == 1
        verdict = _screen(task, client, config, journal,
                          wellrounded_prompt=result.prompt,
                          modified_plsql=modified_plsql, biased=biased, index=index)
        result.screens.append(verdict)
        if verdict == LOSSLESS:
            return result

        adjudication = _adjudicate(task, client, config, journal,
                                   wellrounded_prompt=result.prompt,
                                   modified_plsql=modified_plsql, index=index)
        result.adjudications.append(adjudication)
        if not adjudication["genuine"]:
            journal.event("s3_false_positive", index=index)
            return result

        if index > config.correction_loops:
            break

        result.prompt = s2_prompt.run(
            task, client, config, journal, modified_plsql=modified_plsql, rules=rules,
            missing=adjudication["missing"], label=f"s2.regen{index}")
        result.regenerations += 1
        journal.event("s3_regenerated", index=index)

    result.ok = False
    result.status = "wellrounded_lossy"
    result.detail = (result.adjudications[-1]["missing"]
                     if result.adjudications else "screened lossy twice")
    return result
