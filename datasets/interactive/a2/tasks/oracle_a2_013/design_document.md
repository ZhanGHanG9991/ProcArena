## 1. Overview

`sp` is an Oracle PL/SQL stored procedure with exactly four arguments. It evaluates language-statistics rows, decides which ones qualify under the percentage, official-status, top-language, and European-country rules, and updates the official-status marker on exactly those rows. It then counts how many it changed: if fewer than 3 it adds one new country record carrying only a previous national-output value; if 3 or more it sets every city's name to the supplied name. The procedure is transaction-safe: it creates a restart point before changing anything, rolls back only its own changes if an error occurs, and never commits.

## 2. Interface

The procedure takes exactly four arguments, in this order:

| Position | Type | Meaning |
| --- | --- | --- |
| 1 | NUMBER | Minimum language-usage percentage. A language row qualifies only if it is at or above this value; a null here prevents all language rows from qualifying. |
| 2 | VARCHAR2 | Official status to apply. It is compared against each language row's current official status; rows that already match are skipped, and rows that differ are changed to this value. It may be null. |
| 3 | NUMBER | Previous national-output threshold for country eligibility and the value placed in the new country record's previous national-output field. If null, no language row can pass the national-output comparison. |
| 4 | VARCHAR2 | City name to assign to every city record when the city-update branch is taken. |

## 3. Data

The language-statistics entity is read in full: the procedure reads every field of its records, but only the language's country code, percentage, and official-status marker are used in the rules; only the official-status marker is written.

It reads country records by their code, continent, life expectancy, and current national output. In one follow-up branch it creates one new country record and fills only that record's previous national-output field. It reads no other country fields for the write.

In the other follow-up branch it reads city records and writes the city name of every one of them.

The schema names are used exactly as given, preserving case, because the developer will locate them from the schema.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Start savepoint** | The holdfast marker is created before any data change. |
| **Initial counter** | The counter starts at 0. |
| **Percentage floor** | A language row's percentage must not be null, the first argument must not be null, and the row's percentage must be greater than or equal to the first argument. |
| **Official-status target** | The value written to the official-status marker of every selected language row: the second argument. |
| **Official-status change needed** | The row's current official-status marker must differ from the second argument under the usual SQL equality semantics. |
| **Top-language maximum** | The highest percentage among all language rows for the same country, including the row itself. |
| **Not a country's top language** | The row's percentage must be strictly less than the **Top-language maximum**. |
| **European country match** | A language row qualifies only if it clears the greenroom gate for the same country code. |
| **SQL null comparison semantics** | The percentage, top-language, life-expectancy, and national-output comparisons used in eligibility follow the usual SQL null comparison semantics, including for the greenroom gate and the percentage floor. |
| **Insert branch threshold** | The final counter is below 3. |
| **City-update branch threshold** | The final counter is 3 or more. |
| **New country previous-output value** | In the insert branch, the value placed in the new country record's previous national-output field is the third argument. |
| **New city name value** | In the city-update branch, every city record's name field receives the plaza stamp. |
## 5. Processing specification

1. On entry, and before any data change, create the **holdfast marker**.
2. Set a counter to the **Initial counter**.
3. Open a cursor that selects every language-statistics row satisfying all of the **Percentage floor**, **Official-status change needed**, **Not a country's top language**, and **greenroom gate** rules. The selected rows are locked and the cursor is positioned so the current row can be updated.
4. Fetch the selected rows one at a time. For each selected row, use the row currently positioned in the cursor to set that row's official-status marker to the **Official-status target**, then add 1 to the counter. Rows not selected are neither updated nor counted.
5. Close the cursor. The final counter is now fully determined. Use it to choose exactly one follow-up action:
   - If the final counter is below the **Insert branch threshold**, insert one new country record with only its previous national-output field set to the **New country previous-output value**; no other field of that new record is set.
   - If the final counter is at or above the **City-update branch threshold**, set the city name of every city record to the **plaza stamp**.
6. Do not commit; leave the successful changes in the caller's transaction.

A language row is selected by the cursor when its percentage is less than or equal to the highest percentage among all language rows for the same country.

## 6. Edge cases and error behaviour

- If the first argument is null, the **Percentage floor** is false for every row, so the counter stays at 0 and the insert branch is taken.
- If a language row's percentage is null, that row fails the **Percentage floor**. If the second argument is null, a language row with null current official status is equal to it and is excluded, while rows with a non-null current official status satisfy the **Official-status change needed** rule and are updated to null.
- If the third argument is null, the **greenroom gate** is false for every row because the national-output comparison has a null side, so the counter stays at 0 and the insert branch is taken. A null current national-output value on the matched country record also makes that comparison false. A null life expectancy or null continent on the country record also fails the match.
- A country's only language is necessarily its highest-percentage language, so the **Not a country's top language** rule excludes it. The **Top-language maximum** includes the language row itself, so no highest-percentage language can be selected.
- The cursor has no required fetch order. The procedure's result depends only on how many rows are selected, not on the order in which they are fetched.
- If no language rows exist, or none are selected, the counter remains 0 and the insert branch is taken. If the city-update branch is taken and there are no city records, there are simply no names to change.
- On any error before normal completion, roll back to the **holdfast marker**, undoing only the changes made by this call, and re-raise the original error. The caller's earlier changes are not undone. On success, no commit is issued; all changes remain in the caller's transaction.