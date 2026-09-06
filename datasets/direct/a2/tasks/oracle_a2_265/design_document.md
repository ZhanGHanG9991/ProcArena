## 1. Overview

The stored procedure `sp` maintains countries and roller coasters. It takes a coaster ID, a height, an area, and a name, picks one of five branches from the coaster ID, then runs one common status update.

## 2. Interface

| Position | Type | Business meaning |
| --- | --- | --- |
| 1 | PLS_INTEGER | Roller coaster ID used to choose the branch and to derive the ID bound. |
| 2 | BINARY_FLOAT | Height value used as a height threshold, used in some coaster updates, and converted into the text buffer. |
| 3 | PLS_INTEGER | Area threshold used to select countries, and used as the area for an inserted country in the final branch. |
| 4 | VARCHAR2 | Country name used for the inserted country in the final branch. |

## 3. Data

The procedure reads and writes countries: area, name, population, languages, plus deletes and inserts rows. It reads and writes roller coasters: IDs, heights, speeds, statuses, openings, and lengths. Use the exact case-sensitive quoted identifiers from the schema for those entities and fields; don't touch anything else.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Rounded value** | Oracle's normal rounding of a numeric value to the target numeric type. |
| **First-branch upper bound** | 10 |
| **Second-branch upper bound** | 20 |
| **Third-branch upper bound** | 30 |
| **Fourth-branch upper bound** | 40 |
| **Doubling multiplier** | 2 |
| **ID bound** | Working integer: rounded first argument times the `Doubling multiplier`; in the 10-19 branch, after each fetch it becomes the rounded value of itself plus the `One-step increment`. |
| **Height text** | Text for the second argument using Oracle format model `TM9` and `NLS_NUMERIC_CHARACTERS=''.,'''`. |
| **Text buffer** | Working `VARCHAR2(4000)`, initialized to the `Height text`. |
| **Zero value** | 0 |
| **Running total** | Working number starting at the `Zero value`; in the 10-19 branch, add each fetched country area. |
| **One-step increment** | 1 |
| **Speed unit suffix** | `' mph'` |
| **Operating status** | `'Operating'` |
| **Closed status** | `'Closed'` |
| **Renovation suffix** | `' (renovated)'` |
| **Multilingual suffix** | `', multilingual'` |
| **Height-update suffix** | `'_updated'` |
| **Divisibility test divisor** | 5 |
| **Height threshold for coaster ID rule** | 50 |
| **Halving divisor** | 2 |
| **Tripling multiplier** | 3 |
| **Null country name** | `NULL` |
| **Fallback country name** | `'fallback'` |
| **Long coaster ID threshold** | 100 |
| **Final-state height marker** | `'final_state'` |
| **Maintenance length threshold** | 100 |
| **Maintenance status** | `'Under maintenance'` |

## 5. Processing specification

Before branching, set up the `ID bound`, `Text buffer`, and `Running total` from the rules above. Then branch on the first argument.

**Below the first-branch upper bound**

For first argument below 10, do this in order: update every roller coaster with ID below the `ID bound` so its ID becomes the `Rounded value` of current ID plus the second argument; delete every country with area equal to the third argument and name matching the `Text buffer` as an Oracle text pattern; append the `Speed unit suffix` to speed for every roller coaster with `Operating status`; set status to `Closed status` for every operating coaster with height below the second argument; append the `Renovation suffix` to opening for every coaster currently `Closed status`.

**At least the first-branch upper bound and below the second-branch upper bound**

For 10 through 19, open a cursor over countries with area greater than the third argument, fetching area and name. For each row, in order, set height on the roller coaster whose ID equals the fetched area to the fetched name, advance the `ID bound`, and add the fetched area to the `Running total`. Close the cursor, then set population to the `Running total` for every country with area greater than the third argument.

**At least the second-branch upper bound and below the third-branch upper bound**

For 20 through 29, in order: set name to the `Text buffer` for every country with area below the third argument; append the `Multilingual suffix` to languages for those countries; append the `Height-update suffix` to every roller coaster height; delete every country whose area divides evenly by the `Divisibility test divisor`.

**At least the third-branch upper bound and below the fourth-branch upper bound**

For 30 through 39, first update all roller coaster IDs: if the second argument is greater than 50, set each ID to the `Rounded value` of the truncated quotient of current ID divided by the `Halving divisor`; otherwise set each ID to the `Rounded value` of current ID times the `Tripling multiplier`. Then delete countries whose name is the `Null country name`, and insert a country with area equal to the current `ID bound` and name equal to the `Fallback country name`. Leave all other fields of the new country unset.

**At least the fourth-branch upper bound**

For 40 and up, insert a country with area equal to the third argument and name equal to the fourth argument, leaving all other fields unset. Then set height to the `Final-state height marker` for every roller coaster with ID greater than the `Long coaster ID threshold`.

**After the selected branch**

After the branch, set status to the `Maintenance status` for every roller coaster currently at the `Operating status` with length greater than the `Maintenance length threshold`.

## 6. Edge cases and error behaviour

The 10-19 cursor has no ORDER BY.

The procedure has no explicit exception handler and issues no COMMIT and no ROLLBACK. Errors propagate to the caller; that's it.