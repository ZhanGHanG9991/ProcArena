## 1. Overview
The required database object is a PostgreSQL PL/pgSQL procedure called `sp`. It resets school-bus full-time values, processes a capped set of buses above a supplied school number, keeps driver home-city log values in step with that pass, and finishes with argument-driven cleanup.

## 2. Interface
Use this exact positional interface.

| Position | Type | Business meaning |
| --- | --- | --- |
| 1 | integer | The school number used to pick the row-by-row bus pass, to decide the later above-argument bus update, and to remove the matching bus at the end. |
| 2 | text | The full-time value applied to remaining buses near the end, and the value used to build the above-argument bus value when it is present. |
| 3 | integer | The driver age removed at the end. |
| 4 | text | The home city applied to remaining drivers near the end, and the value that decides whether the immediate driver missing-value cleanup runs. |

## 3. Data
The procedure reads and writes school-bus records, but only each bus record's school number and full-time value. It reads and writes driver records, but only each driver's age and home city.

It must not read, write, or otherwise use the separate school records. It must not read, write, or otherwise use any other school-bus or driver details.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Cursor row cap** | The **lantern quota**. |
| **Initial bus marker** | The initial text marker applied to school-bus full-time values. |
| **High fetched-number threshold** | The exact integer `1000`. |
| **Middle fetched-number threshold** | The exact integer `100`. |
| **Updated suffix** | The exact text `_updated`. |
| **Updated bus value** | The fetched full-time value with **Updated suffix**, using string suffixing. |
| **Updated driver home-city value** | The **blue docket stamp**. |
| **Checked suffix** | The exact text `_checked`. |
| **Checked bus value** | The fetched full-time value followed immediately by **Checked suffix**. |
| **Finished bus value** | The exact text `finished`. |
| **Finished driver home-city value** | The **copper quay stamp**. |
| **Final pass bus value** | The exact text `final_pass`. |
| **Final pass driver home-city value** | The exact text `final_pass_log`. |
| **Error pattern** | The PostgreSQL text pattern `%error%`, which matches text containing the lowercase substring `error` anywhere under PostgreSQL pattern matching. |
| **Above-argument suffix** | The suffix text used for the above-argument construction. |
| **Above-argument bus value** | The **rook braid**. |
| **Missing value** | The SQL null value. |

## 5. Processing specification
Carry this out in the order below.

1. The procedure has local state: `rec_id` as an integer, `rec_val` as text, `cursor_limit` as an integer initialized to **lantern quota**, and a cursor named `cur`. The cursor's row source and ordering are defined in section 6.
2. Set every school-bus full-time value to **Initial bus marker**.
3. Remove every driver whose home city is **Missing value**.
4. Open `cur`.
5. Repeatedly fetch the next cursor row into `rec_id` and `rec_val`. If a fetch does not produce a row, leave the loop immediately. For each fetched row, apply exactly one branch:
   - If `rec_id` is strictly greater than **High fetched-number threshold**, remove every school bus whose school number equals `rec_id`, then remove every driver whose age equals `rec_id`.
   - Otherwise, if `rec_id` is strictly greater than **Middle fetched-number threshold**, every school bus whose school number equals `rec_id` gets **Updated bus value**, then every driver whose age equals `rec_id` gets **blue docket stamp**.
   - Otherwise, meaning `rec_id` is less than or equal to **Middle fetched-number threshold**, every school bus whose school number equals `rec_id` gets **Checked bus value**, then remove every driver whose age equals `rec_id`.
6. After the loop ends, close `cur`.
7. Set every school-bus full-time value to **Finished bus value**. Then set every driver home city to **copper quay stamp**. Then remove every school bus whose full-time value is **Missing value**. Then remove every driver whose home city is **Missing value**.
8. Set every school-bus full-time value to **Final pass bus value**. Then set every driver home city to **Final pass driver home-city value**. Then remove every school bus whose full-time value matches **Error pattern**. Then remove every driver whose home city matches **Error pattern**.
9. Set every remaining school-bus full-time value to the second argument. Then set every remaining driver home city to the fourth argument.
10. Immediately after setting driver home cities from the fourth argument, if the fourth argument is **Missing value**, remove every driver whose home city is **Missing value**. If the fourth argument is not **Missing value**, this conditional step does nothing.
11. After that, if the second argument is **Missing value**, remove every school bus whose full-time value is **Missing value**. If the second argument is not **Missing value**, this conditional cleanup step does nothing.
12. Then, only when the second argument is not **Missing value**, every remaining school bus whose school number is strictly greater than the first argument gets **rook braid**. When the second argument is **Missing value**, this update must not run, so it cannot re-create missing full-time values after the preceding cleanup.
13. Finally, remove every school bus whose school number equals the first argument and every driver whose age equals the third argument.

In this processing specification, **Finished bus value** is the exact text `complete`.

## 6. Edge cases and error behaviour
Cursor and ordering guarantees:

- `cur` reads school number and full-time value from school-bus records whose school number is strictly greater than the first argument.
- `cur` orders those records by school number ascending and includes no more than `cursor_limit` records.
- Because `cursor_limit` is initialized to **lantern quota**, when more than **lantern quota** records qualify, the records fetched are the **lantern quota** lowest school numbers greater than the first argument.
- The loop processes one fetched record at a time in that cursor order.

Empty and no-match behaviour:

- If `cur` has no records at all, the loop body has no per-row updates or deletes.
- If any row-matching update or removal finds no matching records, that operation has no additional effect.
- If an all-record update or removal runs when there are no records of that kind, it affects no records.

Missing values and text behaviour:

- A missing fetched full-time value is not converted before suffixing.
- PostgreSQL text concatenation applies, so if `rec_val` is **Missing value**, **Updated bus value** and **Checked bus value** are **Missing value** for that fetched row.

Failure behaviour:

- Do not add special exception handling.
- Database errors, type errors, cursor errors, and any other runtime errors propagate using normal PostgreSQL PL/pgSQL behaviour.
- No custom recovery, retry, logging, or suppression.