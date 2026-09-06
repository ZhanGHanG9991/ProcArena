"""Rendering a record's `schema` block as the text a model is shown.

The corpus carries `schema` as a dict; design 0 says it is "passed to models verbatim",
which means one rendering, produced here, shared by every stage.  Two stages rendering the
same schema differently would let S2 describe a column S1 never saw.

Identifiers are emitted bare.  The surrounding prose fixes the casing, and the models are
told the dialect, so quoting here would only add noise to a block that every prompt in the
pipeline carries.
"""

from __future__ import annotations


def render(schema: dict | None) -> str:
    schema = schema or {}
    items = schema.get("schema_items") or []
    if not items:
        return "(schema unavailable)"

    lines = ["database schema :"]
    for table in items:
        columns = []
        for name, ctype, comment, contents, primary in zip(
            table.get("column_names") or [],
            table.get("column_types") or [],
            table.get("column_comments") or [],
            table.get("column_contents") or [],
            table.get("pk_indicators") or [],
        ):
            facts = [str(ctype)]
            if primary:
                facts.append("primary key")
            if comment:
                facts.append(f"comment : {comment}")
            # A couple of real values, so a model can tell an id column from a code.
            if contents:
                facts.append("values : " + " , ".join(map(str, contents)))
            columns.append(f"{name} ( {' | '.join(facts)} )")
        lines.append(f"table {table.get('table_name')} , columns = [ {' , '.join(columns)} ]")

    keys = schema.get("foreign_keys") or []
    if keys:
        lines.append("foreign keys :")
        lines.extend(f"{key[0]}.{key[1]} = {key[2]}.{key[3]}" for key in keys)
    else:
        lines.append("foreign keys : None")
    return "\n".join(lines)
