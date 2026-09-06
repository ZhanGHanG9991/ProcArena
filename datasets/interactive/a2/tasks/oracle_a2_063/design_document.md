## 1. Overview

The procedure `sp` maintains a small slice of the basketball match data for a caller-chosen school and team. It decides whether to delete low-numbered teams, whether to insert a placeholder row for that team, whether to delete high-numbered teams whose school falls outside a school range, and then applies a win-percentage deletion and two home-record updates. It returns no value and leaves transaction control to the caller.

## 2. Interface

| Position | Type | Meaning |
| --- | --- | --- |
| 1 | NUMBER | The school identifier used as the comparison base, as the lower end of the school range, and as the source of the inserted row's school identifier. |
| 2 | NUMBER | The team identifier used as the deletion cut-off and as the inserted row's team identifier. |
| 3 | VARCHAR2 | The neutral-site record text written to the inserted row. |
| 4 | VARCHAR2 | The conference home record text written by both home-record updates; it may be null. |

## 3. Data

The procedure reads and writes only basketball match rows. From those rows it uses the school identifier, the team identifier, the neutral-site record, the overall win percentage, the conference home record, and the overall home record. It does not consult or change any other business data.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Harrow gate** | The first argument. |
| **Team threshold** | The second argument: the caller-supplied team identifier used in the deletion logic and as the team identifier on the inserted row. |
| **Neutral record value** | The third argument: the caller-supplied neutral-site record text used on the inserted row. |
| **Home record value** | The fourth argument: the caller-supplied conference home record text used by both home-record updates; it may be null. |
| **Initial school total** | The SQL SUM of all school identifiers in the basketball match table at the start of the procedure, with standard SQL SUM empty-set semantics. |
| **Two-times school threshold** | Twice the school threshold; the school identifier assigned to the inserted row. |
| **Three-times school threshold** | Three times the school threshold; the upper bound of the school range. |
| **Stroud corridor** | The set referenced by the processing rules. |
| **Outside school range** | Less than the school threshold or greater than three-times school threshold. |
| **Overall win percentage cutoff** | The literal numeric value 0.75. |
| **Remaining row count** | The number of basketball match rows present immediately after the below-team deletion in the greater-than branch. |
| **Matching-team count** | The number of basketball match rows whose team identifier equals the team threshold, counted at the moment stated in section 5. |
| **Current school sum** | The sum of all school identifiers in the basketball match table immediately before the greater-than branch's high-team deletion decision, with an empty table counted as the zero count. |
| **Zero count** | The value meaning no rows in a count or no rows present for a sum. |
| **Kenning marker** | The value referenced by the processing rules. |
## 5. Processing specification

Run these steps in the order shown. Counts and sums are read at the moment they are used.

1. Compute the initial school total.
2. If the initial school total is greater than the school threshold:
   1. Delete every row whose team identifier is strictly less than the team threshold.
   2. Count the remaining rows; that is the remaining row count. Separately count the remaining rows whose team identifier equals the team threshold; that is the matching-team count.
   3. If the remaining row count is the zero count or the matching-team count is the zero count, insert one row with its school identifier set to two-times school threshold, its team identifier set to team threshold, and its neutral-site record set to neutral record value. Assign no other column to the inserted row.
   4. If neither count is the zero count, insert nothing.
   5. Compute the current school sum. If there are no rows at this moment, use the zero count for the sum.
   6. If the current school sum is greater than the school threshold, delete every row whose team identifier is strictly greater than the team threshold and whose school identifier is outside the school range.
3. If the initial school total is not greater than the school threshold (including when the initial school total is the null value because there are no rows):
   1. Count the rows whose team identifier equals the team threshold; that is the matching-team count.
   2. If that count is the zero count, insert one row with its school identifier set to two-times school threshold, its team identifier set to team threshold, and its neutral-site record set to neutral record value. Assign no other column to the inserted row. If that count is greater than the zero count, insert nothing.
4. After either branch, on the current contents of the table, run these in this order:
   1. Delete every row whose overall win percentage is less than the overall win percentage cutoff and whose school identifier is outside the school range.
   2. Set each row's conference home record to the home record value for the applicable rows in the school range.
   3. Set each row's overall home record to the home record value for the applicable rows in the school range.

Stroud corridor is the set referenced by section 6.

## 6. Edge cases and error behaviour

- An empty starting table makes the initial school total the null value, so the alternate branch in section 5 is taken. With no rows, the matching-team count is the zero count, so the inserted row is added before the final pass.
- A row whose overall win percentage is the null value is never removed by the overall-win-percentage deletion: the null value is not less than the overall win percentage cutoff.
- When the home record value is the null value, the update conditions in section 5 are true for every row in the school range, so each of those rows has its conference home record and overall home record set to the null value.
- The counts and sums in section 5 are the values in the table at that exact moment. A newly inserted row therefore affects later counts and sums, and it can be affected by the later deletions and updates.
- The procedure has no explicit exception handler. If a statement fails, the error is not caught by the procedure.
- The procedure does not explicitly commit or roll back; the caller's transaction controls whether changes persist.