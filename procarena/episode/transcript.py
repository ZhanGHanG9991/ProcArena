"""What an episode leaves on disk.

`transcript.jsonl` is the play-by-play and `episode.json` is the summary, and the summary's
`recovery` block is the point of both: the oracle, entry by entry, with when and how the
solver got each one.  That is what makes an information-recovery rate a projection of this
file rather than something a later scoring design has to reconstruct from prose.

Nothing here judges the submission.  `procarena episode grade` does, separately, through the
grading that already exists.
"""

from __future__ import annotations

import json
from pathlib import Path


class Transcript:
    def __init__(self, directory: Path) -> None:
        self.directory = directory
        directory.mkdir(parents=True, exist_ok=True)
        self.path = directory / "transcript.jsonl"
        self.path.write_text("", encoding="utf-8")

    def step(self, **fields) -> None:
        with self.path.open("a", encoding="utf-8") as handle:
            handle.write(json.dumps(fields, ensure_ascii=False, default=str) + "\n")

    def submission(self, text: str, *, form: str) -> str:
        name = "submission.json" if form == "diff" else "submission.txt"
        (self.directory / name).write_text(text, encoding="utf-8")
        return name

    def episode(self, payload: dict) -> None:
        (self.directory / "episode.json").write_text(
            json.dumps(payload, indent=1, ensure_ascii=False), encoding="utf-8")


def read(directory: Path) -> dict:
    path = Path(directory) / "episode.json"
    return json.loads(path.read_text(encoding="utf-8")) if path.is_file() else {}
