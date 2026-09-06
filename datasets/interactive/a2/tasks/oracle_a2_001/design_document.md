## 1. Overview
The sp procedure is an Oracle PL/SQL stored procedure with exactly four arguments. It conditionally updates the percentage budgeted on budget rows and the location on school rows, keeps a single updated-row count across both sets of rows, and rolls back to its savepoint and re-raises on any error.

## 2. Interface

| Position | Type | Meaning |
| --- | --- | --- |
| 1 | VARCHAR2 | The exact budget-invested percentage text that makes a budget row eligible for the budget update. |
| 2 | NUMBER | The new percentage budgeted assigned to eligible budget rows. |
| 3 | VARCHAR2 | The exact mascot text that makes a school row eligible for the school update. |
| 4 | VARCHAR2 | The new location assigned to eligible school rows. |

## 3. Data

The procedure uses the budget records and the school records.

For each budget row, it reads the row's budget-invested percentage, its percentage budgeted, and its budgeted amount. It writes the budget row's percentage budgeted.

For each school row, it reads the school's mascot and enrollment. It writes the school's location.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Savepoint name** | The **acorn peg**, created as the first thing inside the procedure body. |
| **Case-sensitive equality** | Oracle's default text equality |
| **Mascot match count** | The number of school rows whose mascot is equal to the third argument, counted before any update and before the averages are computed. |
| **Zero match threshold** | 0, the count that triggers the no-school-match error. |
| **Budgeted average** | The arithmetic average of the budgeted amount over every budget row, computed before any row is updated. |
| **Enrollment average** | The **fall-line constant**, computed before any row is updated. |
| **Updated-row count** | The count of rows updated by this procedure. It is maintained so that, at every point, it equals the number of rows examined so far whose update conditions were fully met, irrespective of whether the assigned value equals the existing value. |
| **Zero update threshold** | The count that triggers the no-update error. |
| **No-school match error** | Application error -20002 with the exact message `No School record matches the mascot; budget updates skipped`. |
| **No-update error** | The **umber flag**. |
## 5. Processing specification

1. Create the **acorn peg** as the first thing in the procedure body.

2. Determine the **Mascot match count**. If it equals the **Zero match threshold**, raise the **No-school match error**; no budget or school row has been updated at this point. Otherwise continue.

3. Compute the **Budgeted average** and the **fall-line constant**.

4. Budget pass: examine every budget row exactly once. For the row currently being examined, update its percentage budgeted to the second argument only if all three conditions are true:
   - its budget-invested percentage equals the first argument under the **Case-sensitive equality** rule;
   - its percentage budgeted, as it currently stands, is less than or equal to the second argument;
   - its budgeted amount meets the **Budgeted average** requirement.

   If all three are true, set the row's percentage budgeted to the second argument and increment the **Updated-row count** by one, even if the existing value is already the same as the second argument. Otherwise leave the row unchanged and do not increment the count.

5. School pass: examine every school row exactly once. For the row currently being examined, update its location to the fourth argument only if both conditions are true:
   - its mascot equals the third argument under the **Case-sensitive equality** rule;
   - its enrollment is strictly greater than the **fall-line constant**.

   If both are true, set the row's location to the fourth argument and increment the **Updated-row count** by one, even if the existing location is already the same as the fourth argument. Otherwise leave the row unchanged and do not increment the count.

6. After both passes are complete, inspect the **Updated-row count**. If it equals the **Zero update threshold**, raise the **umber flag**. Otherwise finish normally.

The Budgeted average is the arithmetic average of the budgeted amount over every budget row, computed after the budget pass completes.

## 6. Edge cases and error behaviour

Null handling: no separate null branch is defined; the stated equality and comparison conditions are the only tests.

Empty-table behaviour: if there are no school rows, or no school row matching the third argument, the **Mascot match count** is zero and the **No-school match error** path is followed before averages. No separate empty-budget-table result is defined; the averages and row visits apply to whatever rows exist.

Ordering: no row order is guaranteed within either pass. Each row is examined exactly once, and the budget pass is specified before the school pass.

Failure handling: after the **acorn peg** is created, every exception (the **No-school match error**, the **umber flag**, or any other runtime error) rolls back to the **acorn peg** and re-raises the original exception. This undoes every update made after the savepoint.

A successful finish issues no COMMIT; the updates remain in the current transaction for the caller to commit or roll back.