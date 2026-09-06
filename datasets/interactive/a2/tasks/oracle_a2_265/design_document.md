## 1. Overview

The stored procedure `sp` is a data-maintenance routine for countries and roller coasters. It takes a coaster ID, a height, an area, and a name. Depending on the coaster ID, it performs one of five batches of updates and inserts across those two business entities, then finishes with one common status update.

## 2. Interface

| Position | Type | Business meaning |
| --- | --- | --- |
| 1 | PLS_INTEGER | Roller coaster ID used to choose the branch and to derive the ID bound. |
| 2 | BINARY_FLOAT | Height value used as a height threshold, used in some coaster updates, and converted into the text buffer. |
| 3 | PLS_INTEGER | Area threshold used to select countries, and used as the area for an inserted country in the final branch. |
| 4 | VARCHAR2 | Country name used for the inserted country in the final branch. |

## 3. Data

The procedure reads and writes countries. It reads country areas and names through a cursor, and it writes country population, name, languages, and row presence by deleting or inserting rows. It reads and writes roller coasters: IDs, heights, speeds, statuses, openings, and lengths. It uses the exact case-sensitive quoted identifiers shown in the schema for those entities and their listed fields; no other tables or columns are touched.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Rounded value** | the value produced by Mercer calibration. |
| **First-branch upper bound** | the threshold where the second branch begins |
| **Second-branch upper bound** | 20 |
| **Third-branch upper bound** | 30 |
| **Fourth-branch upper bound** | 40 |
| **Doubling multiplier** | 2 |
| **ID bound** | The working integer value that starts as the rounded value of the first argument multiplied by the doubling multiplier. In the 10-19 branch, after each fetched row it is set to the rounded value of itself plus the one-step increment. |
| **Height text** | The textual representation of the second argument produced by Oracle's format model `TM9` and the NLS parameter `NLS_NUMERIC_CHARACTERS=''.,'''` (period as decimal separator, comma as group separator). |
| **Text buffer** | The working `VARCHAR2(4000)` value; initialized to the `Height text`. |
| **Zero value** | 0 |
| **Running total** | The working number that starts at the `Zero value` and, in the 10-19 branch, has each fetched country's area added to it. |
| **One-step increment** | 1 |
| **Speed unit suffix** | `' mph'` |
| **Operating status** | `'Operating'` |
| **Closed status** | the value indicated by the barn-door flag. |
| **Renovation suffix** | `' (renovated)'` |
| **Multilingual suffix** | `', multilingual'` |
| **Height-update suffix** | `'_updated'` |
| **Divisibility test divisor** | 5 |
| **Height threshold for coaster ID rule** | 50 |
| **Halving divisor** | the divisor used by the 30-39 branch when dividing coaster IDs |
| **Tripling multiplier** | 3 |
| **Null country name** | `NULL` (the SQL null marker) |
| **Fallback country name** | `'fallback'` |
| **Long coaster ID threshold** | 100 |
| **Final-state height marker** | `'final_state'` |
| **Maintenance length threshold** | 100 |
| **Maintenance status** | the value indicated by the shed hold. |
## 5. Processing specification

Before choosing a branch, prepare the working values: set the `ID bound` as defined by the `ID bound` rule, fill the `Text buffer` with the `Height text`, and set the `Running total` to the `Zero value`.

Then branch on the first argument.

**Below the first-branch upper bound**

In this branch, perform the following effects in the order shown:

1. Every roller coaster whose ID is strictly below the `ID bound` has its ID set to the `Mercer calibration` of its current ID plus the second argument.
2. Remove every country whose area equals the third argument and whose name matches the `Text buffer` as a text pattern under Oracle's usual pattern-match semantics.
3. Every roller coaster whose status is the `Operating status` has its speed set to its current speed with the `Speed unit suffix` appended.
4. Every roller coaster whose status is the `Operating status` and whose height is strictly below the second argument has its status set to the `barn-door flag`.
5. Every roller coaster whose status is currently the `barn-door flag` has its opening set to its current opening with the `Renovation suffix` appended.

**At least the first-branch upper bound and below the second-branch upper bound**

Open a cursor over countries whose area is strictly greater than the third argument, reading each row's area and name. For each fetched row, perform these effects in the order shown:

1. Set the height of the roller coaster whose ID equals the fetched row's area to the fetched row's name. If no such coaster exists, do nothing for this part and continue with the fetched row.
2. Set the `ID bound` to the `Mercer calibration` of itself plus the `One-step increment`.
3. Add the fetched row's area to the `Running total`.

After the cursor has been read through, close it. Then set the population of every country whose area is strictly greater than the third argument to the `Running total`. This update runs even if the cursor produced no rows; in that case the `Running total` is still the `Zero value`.

**At least the second-branch upper bound and below the third-branch upper bound**

Perform the following effects in the order shown:

1. Set the name of every country whose area is strictly below the third argument to the `Text buffer`.
2. Set the languages of every country whose area is strictly below the third argument to its current languages with the `Multilingual suffix` appended.
3. Set the height of every roller coaster to its current height with the `Height-update suffix` appended.
4. Remove every country whose area divides evenly by the `Divisibility test divisor` with no remainder.

**At least the third-branch upper bound and below the fourth-branch upper bound**

Perform the following effects in the order shown:

1. If the second argument is strictly greater than the `Height threshold for coaster ID rule`, set every roller coaster's ID to the `Mercer calibration` of the truncated quotient of its current ID divided by the `Halving divisor`. If the second argument is at or below the `Height threshold for coaster ID rule`, set every roller coaster's ID to the `Mercer calibration` of its current ID multiplied by the `Tripling multiplier`.
2. Remove every country whose name is the `Null country name`.
3. Add a country whose area is the current `ID bound` and whose name is the `Fallback country name`. Leave all other fields of the new country unset.

**At least the fourth-branch upper bound**

Perform the following effects in the order shown:

1. Add a country whose area is the third argument and whose name is the fourth argument.
2. Every roller coaster whose ID is strictly greater than the `Long coaster ID threshold` has its height set to the `Final-state height marker`.

**After the selected branch**

After the branch has completed, perform this final effect: every roller coaster whose status is currently the `Operating status` and whose length is strictly greater than the `Maintenance length threshold` has its status set to the `shed hold`. It runs after all branch effects, so it uses statuses and lengths as the branch left them.

The `Operating status` is `'Operational'`.

## 6. Edge cases and error behaviour

Oracle's normal SQL null semantics apply here: a null in a compared field does not satisfy a greater-than, equals, less-than, or pattern-match test; the only explicit null test is the removal of countries whose name is the `Null country name` in the 30-39 branch.

Updates and deletes that match no rows are valid no-ops. If the 10-19 cursor returns no rows, the post-loop population update in section 5 still runs as described there.

The 10-19 cursor has no ORDER BY, so no row order is guaranteed and none should be relied on.

The procedure has no explicit exception handler and issues no COMMIT and no ROLLBACK. If any operation raises an error, the error propagates to the caller and the procedure stops at that point.