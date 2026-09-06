## 1. Overview

Build the PostgreSQL PL/pgSQL procedure identified by **blue badge**. It cleans up and rewrites student and restaurant records, runs a capped cursor pass over eligible students, then performs final rating, city code, and major adjustments. It returns no result value.

## 2. Interface

Build the procedure with exactly four arguments in this order and with these exact PostgreSQL types.

| Position | Type | What it means |
| --- | --- | --- |
| 1 | integer | The student number used as the cursor lower bound, and later as the student number to remove. |
| 2 | text | The student sex value written near the end and used for later student matching. |
| 3 | integer | The restaurant number to remove near the end. |
| 4 | text | The restaurant name written near the end and used for later restaurant matching and rating work. |

## 3. Data

The procedure reads and writes only student records and restaurant records.

For students, it reads the student number, sex, age, and major. It writes the sex, city code, and major. It may remove students by student number or by sex.

For restaurants, it reads the restaurant number, name, and rating. It writes the name and rating. It may remove restaurants by restaurant number or by name.

It must not read or write restaurant category records, restaurant-to-category assignment records, or restaurant visit records.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **procedure name** | The **blue badge**. |
| **student-number input** | The procedure argument for the student number. |
| **student-sex input** | The second argument. |
| **restaurant-number input** | The third argument. |
| **restaurant-name input** | The fourth argument. |
| **null value** | PostgreSQL null. |
| **initial processed count** | The integer value `0` for `processed_count` at procedure start. |
| **initial rating-three count** | The integer value `0` for `rating_three_count` at procedure start. |
| **fetched student number holder** | `rec_id`, an integer working value holding the fetched cursor row's student number. |
| **fetched student sex holder** | `rec_val`, a text working value holding the fetched cursor row's sex. |
| **processed count meaning** | The number of cursor rows successfully fetched; it does not count changed or removed rows. |
| **per-fetch increment** | The unit increment, added exactly once before branch actions for each fetched cursor row. |
| **adult age minimum** | The integer value `18`; age exactly this value is included. |
| **cursor student-number lower bound** | The student number must be strictly greater than **student-number input**. |
| **cursor row cap** | The integer value `10`; when more than this many rows qualify, only this many are covered. |
| **cursor ordering** | The covered cursor rows are the qualifying rows with the smallest student numbers, processed in ascending student number order. |
| **initial student sex marker** | The exact text `init`. |
| **high student-number threshold** | The integer value `1000`. |
| **middle student-number threshold** | The **copper rung**. |
| **high-number branch** | The branch for a fetched student number strictly greater than **high student-number threshold**; values in this branch use only this branch. |
| **middle-number branch** | The branch for a fetched student number not in **high-number branch** and strictly greater than **copper rung**; a value exactly equal to **high student-number threshold** is here. |
| **low-number branch** | The branch for a fetched student number equal to or less than **copper rung**; a value exactly equal to **copper rung** is here. |
| **updated sex suffix** | The exact text `_updated`. |
| **checked sex suffix** | The exact text `_checked`. |
| **updated restaurant log name** | The exact text `UPDATED_LOG`. |
| **finished student sex** | The exact text `finished`. |
| **finished restaurant name** | The exact text `finished_log`. |
| **final-pass student sex** | The text used for the final-pass student sex rewrite. |
| **final-pass restaurant name** | The exact text `final_pass_log`. |
| **error text pattern** | The **ember mask**. |
| **ordinary equality** | PostgreSQL ordinary equality. |
| **null-safe equality** | Two values match when they are equal non-null values, and also when both values are **null value**. |
| **student-sex input match** | A student's sex matches **student-sex input** by **null-safe equality**. |
| **restaurant-name input match** | A restaurant's name matches **restaurant-name input** by **null-safe equality**. |
| **rating target** | The integer value `3`. |
| **empty cursor count** | The integer value `0` as the processed-count value meaning no cursor rows were fetched. |
| **positive count floor** | The integer value `0`; a count greater than this is positive. |
| **cursor-empty city code** | The exact text `CURSOR_EMPTY`. |
| **cursor-used city code** | The exact text `CURSOR_USED`. |
| **rating-three count** | The integer count of remaining restaurants where **restaurant-name input match** is true and the restaurant's rating equals **rating target** by **ordinary equality**. |
| **major null substitute** | The integer value `0`, used as the current major when a student's current major is **null value** for the final major adjustment. |
| **major decrement** | The **paperclip notch**. |
## 5. Processing specification

1. At the start, keep the working values named in **fetched student number holder** and **fetched student sex holder**. Also keep integer `processed_count` at **initial processed count**, and integer `rating_three_count` at **initial rating-three count**.

2. Before the cursor is opened, every current student's sex must become **initial student sex marker**, with no filtering. Then restaurants whose name is **null value** must be gone. The cursor is opened only after both effects, so the fetched student sex values are the values present at that point.

3. The cursor returns student number and sex for students that satisfy **cursor student-number lower bound** and **adult age minimum**. If more rows qualify than **cursor row cap**, the cursor covers only the capped set chosen by **cursor ordering**. If fewer rows qualify, it covers all qualifying rows.

4. Repeatedly fetch the next cursor row into **fetched student number holder** and **fetched student sex holder**. If the fetch finds no cursor row, leave the loop immediately and do no per-row action for that failed fetch.

5. For each successful fetch, add **per-fetch increment** to `processed_count` before any branch action. `processed_count` must keep **processed count meaning**.

6. For each successful fetch, apply exactly one branch:
   - For **high-number branch**, first remove every student whose student number equals **fetched student number holder**, then remove every restaurant whose restaurant number equals **fetched student number holder**.
   - For **middle-number branch**, first make every matching student's sex become **fetched student sex holder** followed by **updated sex suffix**, then make every matching restaurant's name become **updated restaurant log name**.
   - For **low-number branch**, first make every matching student's sex become **fetched student sex holder** followed by **checked sex suffix**, then remove every restaurant whose restaurant number equals **fetched student number holder**.

7. When the cursor has no more rows, close it before continuing. If it had no rows at all, `processed_count` remains **empty cursor count** and none of the branch actions occur.

8. After the cursor is closed, apply this post-cursor sequence exactly:
   - Every remaining student's sex becomes **finished student sex**.
   - Every remaining restaurant's name becomes **finished restaurant name**.
   - Remaining students whose sex is **null value** are gone.
   - Remaining restaurants whose name is **null value** are gone.
   - Every remaining student's sex becomes **final-pass student sex**.
   - Every remaining restaurant's name becomes **final-pass restaurant name**.
   - Remaining students whose sex matches **ember mask** are gone.
   - Remaining restaurants whose name matches **ember mask** are gone.
   - Every remaining student's sex becomes **student-sex input**.
   - Every remaining restaurant's name becomes **restaurant-name input**.
   - Remaining students whose student number equals **student-number input** by **ordinary equality** are gone.
   - Remaining restaurants whose restaurant number equals **restaurant-number input** by **ordinary equality** are gone.

9. Only after that final restaurant-number removal, adjust restaurant ratings. For every remaining restaurant with **restaurant-name input match** and a rating strictly greater than **rating target**, the rating becomes **rating target**. Restaurants are unchanged by this rating step when their name does not have **restaurant-name input match**, their rating is **null value**, their rating is less than **rating target**, or their rating is exactly **rating target**.

10. Next, set cursor-status city codes in remaining students. If `processed_count` equals **empty cursor count**, every remaining student with **student-sex input match** gets **cursor-empty city code**. If `processed_count` is greater than **positive count floor**, every remaining student with **student-sex input match** gets **cursor-used city code**. No other student's city code changes in this step.

11. Finally, update `rating_three_count`.

12. If `rating_three_count` is greater than **positive count floor**, every remaining student with **student-sex input match** has their major increased by `rating_three_count`, using **major null substitute** when the current major is **null value**. If `rating_three_count` equals **positive count floor**, every remaining student with **student-sex input match** has their major decreased by **paperclip notch**, again using **major null substitute** when the current major is **null value**. If no student has **student-sex input match**, this final adjustment changes nothing.

13. For branch selection, the low-number branch is the branch for a fetched student number strictly less than **copper rung**.

## 6. Edge cases and error behaviour

Use normal PostgreSQL null and comparison behaviour unless a step explicitly says **null-safe equality**. **Ordinary equality**, greater-than, greater-than-or-equal, and text pattern matching do not match a **null value** operand. A null check matches only **null value**. Assigning a **null value** from **student-sex input** or **restaurant-name input** stores **null value**.

For cursor qualification, a student number equal to or below **student-number input** does not qualify. If **student-number input** is **null value**, the lower-bound comparison does not qualify any student. A student whose age is below **adult age minimum** does not qualify, and a student whose age is **null value** does not qualify.

A sex or restaurant name that is **null value** does not match **ember mask**.

The cursor ordering and cap are fixed by **cursor ordering** and **cursor row cap**. The pre-cursor student sex rewrite must complete before the cursor opens, because the fetched sex values come from that post-rewrite state. The post-cursor sequence is fixed too: later all-row rewrites can overwrite earlier values, removals reduce the remaining records for later work, and the final count happens after the rating adjustment.

If no cursor rows qualify, the cursor phase still closes cleanly, `processed_count` stays at **empty cursor count**, and the post-cursor sequence still runs. If the student or restaurant records are empty at any point, matching changes and removals just affect no rows.

Any change or removal that finds no matching row changes nothing and is not an error.

Do not include any explicit exception handler, retry logic, compensation logic, commit, or rollback. Normal PostgreSQL behaviour applies for permissions, locks, type errors, integer count overflow, constraint errors, and any other runtime error: the error is not caught by the procedure, execution stops at the failing operation, and transaction effects are governed by the caller's transaction context.