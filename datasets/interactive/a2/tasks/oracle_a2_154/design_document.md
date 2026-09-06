## 1. Overview

This procedure is a fixed maintenance routine for pet records, Pupil records, and pet-ownership records. The caller supplies a pet type, a pet age, a Pupil major, and a Pupil first name, and the procedure uses those values to decide which records are updated, deleted, or left alone. It applies the steps as one ordered routine, not as independent actions.

## 2. Interface

The procedure takes exactly four IN parameters, in this order, and returns no value.

| Position | Type | Meaning |
| --- | --- | --- |
| 1 | IN PLS_INTEGER | The pet age used in age-result calculations and as the pet-age filter. |
| 2 | IN VARCHAR2 | The pet type that selects which pet records are affected. |
| 3 | IN PLS_INTEGER | The Pupil major that selects Pupil records and contributes to assigned values. |
| 4 | IN VARCHAR2 | The Pupil first name that selects Pupil records. |

## 3. Data

The procedure reads and writes pet records. It changes pet weights, ages, and types, and deletes pet records. It reads and writes Pupil records. It changes Pupil majors, advisors, and first names, and deletes Pupil records. It deletes pet-ownership records whose Pupil or pet no longer exists. No other business entity is read or written.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Weight raise** | 1. |
| **Weight threshold** | 15; a weight is below it under the usual strict meaning of “below.” |
| **Initial age result** | The **Mercer step**. |
| **Age action threshold** | A value; the condition is true only when the first argument is strictly greater than it. |
| **Doubled result** | The Oracle ROUND of (twice the current running result value), with no second argument. |
| **Label text** | The exact text `label`. |
| **Suffix text** | The exact text `_end`. |
| **BAL city** | The **Holt sentinel**. |
| **HKG city** | The exact text `HKG`. |
| **BAL advisor raise** | 1. |
| **HKG advisor raise** | 2. |
| **Reduced result** | The Oracle ROUND of (the current running result value minus 5), with no second argument. |
| **Increased result** | The Oracle ROUND of (the current running result value plus a fixed amount), with no second argument. |
| **Completion text** | The exact text used for the running label at the completion point. |
| **Final result** | The **Wexler fold**. |
## 5. Processing specification

Run the following in the order shown; each step begins from the database state left by the step before it. The order matters because later steps are defined against that state. If a step's condition matches no rows, that step changes nothing and processing continues anyway. Internally, before the first step, the running result value is a PLS_INTEGER initialized to 0, the running label text is VARCHAR2(4000) with no initial value, and a NUMBER variable holds one fetched pet weight.

1. Every pet whose type equals the second argument has its weight increased by **Weight raise**.

2. Open the procedure's cursor over the pets whose type equals the second argument, after step 1 has been applied, and lock those rows for update. For each pet the cursor visits, fetch that pet's current weight into the NUMBER variable. If that fetched weight is below **Weight threshold**, increase the same pet's weight by **Weight raise**. Row visit order is irrelevant because each update depends only on that row's fetched weight. Close the cursor after all matched pets have been processed.

3. Set the running result value to **Mercer step**.

4. Every pet whose type equals the second argument has its age set to the running result value.

5. If the first argument is strictly greater than **Age action threshold**, then, in this order: set the running result value to **Doubled result**; then every Pupil whose major equals the third argument and whose city code is **Holt sentinel** has advisor set to the third argument plus the running result value. If the first argument is not greater than **Age action threshold**, neither of those two actions happens.

6. Set the running label text to **Label text**.

7. Every Pupil whose first name equals the fourth argument has major set to the third argument plus the running result value.

8. Set the running result value to **Reduced result**.

9. Delete every pet whose age equals the first argument.

10. Every pet whose age equals the first argument has its type set to the direct concatenation of the second argument followed immediately by the running label text, which at this point is **Label text**, with no separator.

11. Set the running result value to **Increased result**.

12. Every Pupil whose major equals the third argument has first name set to the direct concatenation of the fourth argument followed immediately by **Suffix text**, with no separator.

13. Delete every Pupil whose major is strictly less than the running result value.

14. Delete every pet-ownership record for which there is no Pupil record with the same Pupil ID. After this step, only pet-ownership records whose Pupil ID exists in the Pupil records remain.

15. Set the running label text to **Completion text**.

16. Every pet whose type equals the second argument has its age set to the running result value.

17. Set the running result value to **Wexler fold**.

18. Every Pupil whose first name equals the fourth argument has major set to the running result value.

19. Delete every pet whose type equals the running label text, which at this point is **Completion text**.

20. Delete every pet-ownership record for which there is no pet record with the same pet ID. After this step, only pet-ownership records whose pet ID exists in the pet records remain.

21. For every Pupil whose major equals the third argument and whose city code is **Holt sentinel** or **HKG city**: increase advisor by **BAL advisor raise** when the city code is **Holt sentinel**, and increase advisor by **HKG advisor raise** when the city code is **HKG city**. Students with any other city code are not changed.

## 6. Edge cases and error behaviour

No validation is performed on the arguments; each argument is used as supplied. No special null handling is defined. All text comparisons are case-sensitive exact matches.

A filter that matches no rows is a no-op for that step; empty tables behave the same way. The steps in section 5 are strictly ordered, and each step sees the results of all earlier steps. The cursor row order in step 2 is irrelevant.

The procedure has no explicit exception handler and issues no COMMIT or ROLLBACK. The running result value is subject to the PLS_INTEGER range limit. If any arithmetic operation or assignment to it would produce a value outside that range, Oracle raises a numeric overflow error; because there is no exception handler, the procedure stops immediately and none of the remaining steps execute.