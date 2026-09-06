## 1. Overview

The procedure `sp` maintains the basketball match rows for the supplied school/team. Basically it does the early team cleanup and possible placeholder insert, then the range cleanup, the win-percentage delete, and the two home-record updates. It returns no value and leaves transaction control to the caller.

## 2. Interface

| Position | Type | Meaning |
| --- | --- | --- |
| 1 | NUMBER | The school identifier used as the comparison base, as the lower end of the school range, and as the source of the inserted row's school identifier. |
| 2 | NUMBER | The team identifier used as the deletion cut-off and as the inserted row's team identifier. |
| 3 | VARCHAR2 | The neutral-site record text written to the inserted row. |
| 4 | VARCHAR2 | The conference home record text written by both home-record updates; it may be null. |

## 3. Data

Reads and writes only basketball match rows, using the school identifier, team identifier, neutral-site record, overall win percentage, conference home record, and overall home record.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **School threshold** | The first argument. |
| **Team threshold** | The second argument. |
| **Neutral record value** | The third argument. |
| **Home record value** | The fourth argument. |
| **Initial school total** | The sum of all school identifiers in the basketball match table at the start of the procedure. |
| **Two-times school threshold** | Twice the school threshold; used as the inserted row's school identifier. |
| **Three-times school threshold** | Three times the school threshold. |
| **School range** | The inclusive range from the school threshold through three-times school threshold. |
| **Outside school range** | Less than the school threshold or greater than three-times school threshold. |
| **Overall win percentage cutoff** | The literal numeric value 0.75. |
| **Remaining row count** | The row count after the below-team deletion in the greater-than branch. |
| **Matching-team count** | The count of rows whose team identifier equals the team threshold, taken where used. |
| **Current school sum** | The sum of all school identifiers after the greater-than branch's conditional insert. |
| **Zero count** | The numeric value 0. |

## 5. Processing specification

Run these steps in order.

1. Compute the initial school total.
2. If the initial school total is greater than the school threshold, delete rows whose team identifier is strictly less than the team threshold. Count the remaining rows and the rows whose team identifier equals the team threshold. If either count is the zero count, insert one row with school identifier set to two-times school threshold, team identifier set to team threshold, and neutral-site record set to neutral record value. Assign no other column to the inserted row. Then compute the current school sum; if it is greater than the school threshold, delete rows whose team identifier is strictly greater than the team threshold and whose school identifier is outside the school range.
3. Otherwise, count rows whose team identifier equals the team threshold. If the count is the zero count, insert the same placeholder row: school identifier two-times school threshold, team identifier team threshold, neutral-site record neutral record value, and no other assigned columns.
4. After either branch, delete rows whose overall win percentage is less than 0.75 and whose school identifier is outside the school range. Then set conference home record to the home record value for in-range rows that need it, and then set overall home record to the home record value for in-range rows that need it.

## 6. Edge cases and error behaviour

- Counts and sums are taken from the table as it is at that point.
- The procedure has no explicit exception handler. If a statement fails, the error is not caught by the procedure.
- The procedure does not explicitly commit or roll back; the caller's transaction controls whether changes persist.

That's it.