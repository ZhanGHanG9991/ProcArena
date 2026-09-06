# Design document

Create `sp(arg1 integer, arg2 text, arg3 integer, arg4 text)`, a PostgreSQL PL/pgSQL procedure with no result value. `arg1` is the student number used as the cursor lower bound and later removed; `arg2` is the student sex written near the end and used for later student matching; `arg3` is the restaurant number removed near the end; `arg4` is the restaurant name written near the end and used for later restaurant matching and rating work.

Only touch student records and restaurant records. The student fields involved are student number, sex, age, city code, and major; the restaurant fields involved are restaurant number, name, and rating. Do not read or write restaurant category records, restaurant-to-category assignment records, or restaurant visit records.

Use normal PostgreSQL behavior except where a match against `arg2` or `arg4` is described as input matching; those matches are null-safe, so equal non-null values match and two null values also match.

Track a cursor fetch count starting at 0. Before opening the cursor, set every current student's sex to `init` and delete restaurants whose name is null. Open the cursor only after that, over student number and sex for students with student number greater than `arg1` and age at least 18, ordered by ascending student number and capped at 10 rows. The count is the number of rows successfully fetched, not the number of rows changed or deleted.

For each fetched row, apply one student-number branch. If the fetched student number is greater than 1000, delete students with that student number, then delete restaurants whose restaurant number is that same value. If it is greater than 100 but not greater than 1000, set those students' sex to the fetched sex plus `_updated`, then set those restaurants' name to `UPDATED_LOG`. Otherwise, set those students' sex to the fetched sex plus `_checked`, then delete those restaurants. When the cursor is exhausted, close it; if it fetched no rows, the count stays 0 and the post-cursor work still runs.

After the cursor, run this cleanup sequence in order: set every remaining student's sex to `finished`; set every remaining restaurant's name to `finished_log`; delete remaining students whose sex is null; delete remaining restaurants whose name is null; set every remaining student's sex to `final_pass`; set every remaining restaurant's name to `final_pass_log`; delete remaining students whose sex matches `%error%`; delete remaining restaurants whose name matches `%error%`; set every remaining student's sex to `arg2`; set every remaining restaurant's name to `arg4`; delete remaining students whose student number equals `arg1`; delete remaining restaurants whose restaurant number equals `arg3`.

Only after that restaurant-number deletion, cap ratings for remaining restaurants whose name matches `arg4`: any rating above 3 becomes 3. Then set city code for remaining students whose sex matches `arg2`: use `CURSOR_EMPTY` if the cursor count is 0, otherwise `CURSOR_USED`.

Finally, count remaining restaurants whose name matches `arg4` and whose rating is 3. For remaining students whose sex matches `arg2`, adjust major using 0 in place of a null major: add that count when it is positive, or subtract 1 when the count is 0.

Do not add explicit exception handling, retry or compensation logic, commits, or rollbacks. Let normal PostgreSQL runtime behavior and the caller's transaction context apply.