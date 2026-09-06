"""The nine tools, their schemas, and the dispatch that runs one.

Every constraint in benchmark-design 6.3 that can be structural is structural rather than
checked:

* `sample_rows` takes a table name and a count, never SQL, so "read-only" is a property of
  the signature;
* `compile_plsql` rolls back to its savepoint unconditionally, so "compilation only" is a
  property of the transaction rather than a promise about the source;
* `submit` returns `"received"` whatever it was handed, so "silent evaluation" is a
  property of the return statement -- including about the submission's *form*, which is
  why a diff that does not apply is recorded and not reported (design 5.3).

`get_schema` and `describe_table` are answered from `db_context.schema_text`, the exact
string the single-turn solver was shown.  One rendering in the benchmark; a tool that went
to `information_schema` instead would be a second one.
"""

from __future__ import annotations

import json
from dataclasses import dataclass, field


class ToolError(ValueError):
    """Arguments a tool cannot act on. Returned to the solver, never raised at it."""


@dataclass
class Outcome:
    """What one tool call produced: text for the solver, and facts for the record."""

    text: str
    meta: dict = field(default_factory=dict)
    terminal: bool = False


def schemas(*, selector: bool, sample_max: int, submission: str,
            environment: bool = True, ask_user: bool = True) -> list:
    """The tool list handed to the provider, in the order the solver meets them.

    `submit` is never optional: it is the submission channel, and holding it constant is
    what lets a single-turn run and a multi-turn run be graded by the same code and
    compared without an asterisk.
    """
    tools = [
        _fn("get_schema",
            "The complete schema of the database this task runs against: every table and "
            "every column, with types and example values.", {}),
        _fn("describe_table",
            "The columns of one table, from the same schema rendering as get_schema.",
            {"table": {"type": "string", "description": "The table name."}},
            required=["table"]),
        _fn("sample_rows",
            "Real rows from one table, so you can see what the data actually looks like. "
            "Read-only.",
            {"table": {"type": "string", "description": "The table name."},
             "limit": {"type": "integer",
                       "description": f"How many rows, at most {sample_max}."}},
            required=["table"]),
        _fn("ask_user",
            "Ask the person who wants this work done about the requirements. They answer "
            "what they know about what the program should do; they do not write code and "
            "will not tell you whether your answer is correct. You may raise more than one "
            "point in a single question. Broad requests to review or summarise the whole "
            "specification are refused.",
            {"question": {"type": "string", "description": "What you want to know."}},
            required=["question"]),
        _fn("compile_plsql",
            "Compile a procedure to check that it is valid. It is compiled and then "
            "discarded, never executed, and nothing it defines survives the call -- to "
            "run a procedure of your own, create it with execute_scratch and CALL it "
            "there. The database's own error message is returned unedited.",
            {"code": {"type": "string", "description": "The full CREATE PROCEDURE source."}},
            required=["code"]),
        _fn("execute_scratch",
            "Run one SQL statement against your own private copy of the database: queries, "
            "test data, CREATE PROCEDURE, CALL -- anything. Your changes persist for the "
            "rest of this task and affect nothing outside it, and reset_scratch undoes "
            "them all. Nothing here compares your results against a correct answer.",
            {"sql": {"type": "string", "description": "One SQL statement."}},
            required=["sql"]),
        _fn("reset_scratch",
            "Discard everything you have done in your private copy and start from the "
            "original data.", {}),
        _fn("submit",
            f"Submit your final answer: {submission}. This ends the task.",
            {"answer": {"type": "string", "description": "Your answer."}},
            required=["answer"]),
    ]
    if not environment:
        tools = [item for item in tools if item["function"]["name"] == "submit"]
        return tools
    if not ask_user:
        tools = [item for item in tools if item["function"]["name"] != "ask_user"]
        return tools
    if selector:
        tools.insert(4, _fn(
            "ask_selector",
            "When you have narrowed a requirement down to a few possible readings, list "
            "them and be told which one is right. Give the readings as plain statements of "
            "what the program should do. An option saying none of them is correct is added "
            "for you as option 1, and the reply is a single option number.",
            {"question": {"type": "string",
                          "description": "What you are unsure about."},
             "options": {"type": "array", "items": {"type": "string"},
                         "description": "The readings you are choosing between."}},
            required=["question", "options"]))
    return tools


def _fn(name: str, description: str, properties: dict, required: list | None = None) -> dict:
    return {"type": "function",
            "function": {"name": name, "description": description,
                         "parameters": {"type": "object", "properties": properties,
                                        "required": required or []}}}


def arguments(raw: str) -> dict:
    try:
        payload = json.loads(raw or "{}")
    except json.JSONDecodeError as error:
        raise ToolError(f"the arguments were not valid JSON: {error}") from None
    if not isinstance(payload, dict):
        raise ToolError("the arguments must be a JSON object")
    return payload


def table_line(schema_text: str, table: str) -> str:
    """One table's line out of the shared rendering."""
    wanted = (table or "").strip().strip('"').lower()
    for line in schema_text.splitlines():
        stripped = line.strip()
        if not stripped.lower().startswith("table "):
            continue
        name = stripped[len("table "):].split(",", 1)[0].strip()
        if name.lower() == wanted:
            return stripped
    names = [line.strip()[len("table "):].split(",", 1)[0].strip()
             for line in schema_text.splitlines()
             if line.strip().lower().startswith("table ")]
    raise ToolError(f"no such table: {table!r}. Tables: {', '.join(names)}")


def render_rows(payload: dict) -> str:
    if not payload.get("ok"):
        return f"error: {payload.get('error', '')}"
    if "rowcount" in payload:
        return f"ok, {payload['rowcount']} row(s) affected"
    columns, rows = payload.get("columns") or [], payload.get("rows") or []
    if not rows:
        return f"({' | '.join(columns)})\n(no rows)"
    lines = [" | ".join(columns)]
    lines += [" | ".join(cell for cell in row) for row in rows]
    if payload.get("truncated"):
        lines.append("... (more rows not shown)")
    return "\n".join(lines)
