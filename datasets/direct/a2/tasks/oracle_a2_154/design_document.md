## 1. Overview

This procedure is a fixed maintenance routine for pet records, student records, and pet-ownership records. The caller supplies a pet type, a pet age, a student major, and a student first name, and the procedure runs the updates and deletes below in order.

## 2. Interface

The procedure takes exactly four IN parameters, in this order, and returns no value.

| Position | Type | Meaning |
| --- | --- | --- |
| 1 | IN PLS_INTEGER | The pet age used in age-result calculations and as the pet-age filter. |
| 2 | IN VARCHAR2 | The pet type that selects which pet records are affected. |
| 3 | IN PLS_INTEGER | The student major that selects student records and contributes to assigned values. |
| 4 | IN VARCHAR2 | The student first name that selects student records. |

## 3. Data

Reads and writes pets: weights, ages, types, and deletes. Reads and writes students: majors, advisors, first names, and deletes. Deletes pet-ownership records when the matching student or pet is gone. No other business entity is touched.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Weight raise** | 1. |
| **Weight threshold** | 15; below means strictly less than 15. |
| **Initial age result** | Oracle ROUND of first argument plus 3. |
| **Age action threshold** | 10; condition is first argument strictly greater than 10. |
| **Doubled result** | Oracle ROUND of twice the current running result value. |
| **Label text** | The exact text `label`. |
| **Suffix text** | The exact text `_end`. |
| **BAL city** | The exact text `BAL`. |
| **HKG city** | The exact text `HKG`. |
| **BAL advisor raise** | 1. |
| **HKG advisor raise** | 2. |
| **Reduced result** | Oracle ROUND of current running result value minus 5. |
| **Increased result** | Oracle ROUND of current running result value plus 12. |
| **Completion text** | The exact text `complete`. |
| **Final result** | Oracle ROUND of Oracle TRUNC of the current running result value divided by 3. |

## 5. Processing specification

Run the following in the order shown. Before the first step, the running result value is a PLS_INTEGER initialized to 0, the running label text is VARCHAR2(4000), and a NUMBER variable holds one fetched pet weight.

1. Increase weight by **Weight raise** for every pet whose type equals the second argument.

2. Open the cursor over pets whose type equals the second argument, after step 1, and lock those rows for update. For each row, fetch current weight into the NUMBER variable; if it is below **Weight threshold**, increase that pet's weight by **Weight raise**. Close the cursor.

3. Set the running result value to **Initial age result**.

4. Set age to the running result value for every pet whose type equals the second argument.

5. If the first argument is strictly greater than **Age action threshold**, set the running result value to **Doubled result**, then set advisor to the third argument plus the running result value for every student whose major equals the third argument and whose city code is **BAL city**.

6. Set the running label text to **Label text**.

7. Set major to the third argument plus the running result value for every student whose first name equals the fourth argument.

8. Set the running result value to **Reduced result**.

9. Delete every pet whose age equals the first argument.

10. Set type to the second argument concatenated with the running label text for every pet whose age equals the first argument.

11. Set the running result value to **Increased result**.

12. Set first name to the fourth argument concatenated with **Suffix text** for every student whose major equals the third argument.

13. Delete every student whose major is strictly less than the running result value.

14. Delete every pet-ownership record with no student record having the same student ID.

15. Set the running label text to **Completion text**.

16. Set age to the running result value for every pet whose type equals the second argument.

17. Set the running result value to **Final result**.

18. Set major to the running result value for every student whose first name equals the fourth argument.

19. Delete every pet whose type equals the running label text.

20. Delete every pet-ownership record with no pet record having the same pet ID.

21. For every student whose major equals the third argument and whose city code is **BAL city** or **HKG city**, increase advisor by **BAL advisor raise** for **BAL city** and by **HKG advisor raise** for **HKG city**.

## 6. Edge cases and error behaviour

No validation is performed on the arguments; each argument is used as supplied. Text comparisons are case-sensitive exact matches.

The procedure has no explicit exception handler and issues no COMMIT or ROLLBACK. The running result value is subject to the PLS_INTEGER range limit; overflow raises Oracle's numeric overflow error and the procedure stops immediately. that's it.