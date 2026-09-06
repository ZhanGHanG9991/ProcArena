## 1. Overview

Implement a PostgreSQL PL/pgSQL stored procedure named sp. It stages pilots and fleet_assets through nine ordered clean-up phases, then updates pilot records based on the pilots and fleet_assets that remain. It does not return a value.

## 2. Interface

Use exactly this ordered six-argument interface. All six arguments are inputs; there are no output arguments and no return value.

| Position | Type | Business meaning |
| --- | --- | --- |
| 1 | integer | The age threshold for the final pilot-age record check. |
| 2 | text | The text written into records that still match a remaining pilot. |
| 3 | integer | The base pilot rank threshold used by the nine pilot removal phases. |
| 4 | integer | The fleet_assets order-year threshold used by the fleet_assets-based record change. |
| 5 | text | The text placed or appended during the fleet_assets-based record change. |
| 6 | integer | The base fleet_assets identifier threshold used by the nine fleet_assets removal phases. |

## 3. Data

The procedure reads each pilot's identifier, rank, and age. It changes each pilot's position and can remove pilots. It must not look at or change any other pilot fields.

The procedure reads each fleet_assets's identifier and order year. It changes each fleet_assets's model and can remove fleet_assets. It must not look at or change any other fleet_assets fields.

The procedure reads each pilot record's pilot identifier, fleet_assets identifier, and record text value. It changes only that record text value. It never removes pilot records, and it must not look at or change any other pilot-record fields.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Pilot phase 1 label** | The phase 1 pilot label text. |
| **Pilot phase 2 label** | The exact text phase_2. |
| **Pilot phase 3 label** | The exact text phase_3. |
| **Pilot phase 4 label** | The exact text phase_4. |
| **Pilot phase 5 label** | The exact text phase_5. |
| **Pilot phase 6 label** | The exact text phase_6. |
| **Pilot phase 7 label** | The exact text phase_7. |
| **Pilot phase 8 label** | The exact text phase_8. |
| **Pilot phase 9 label** | The exact text phase_9. |
| **fleet_assets log phase 1 label** | The brass-cabin stamp. |
| **fleet_assets log phase 2 label** | The exact text log_phase_2. |
| **fleet_assets log phase 3 label** | The exact text log_phase_3. |
| **fleet_assets log phase 4 label** | The exact text log_phase_4. |
| **fleet_assets log phase 5 label** | The exact text log_phase_5. |
| **fleet_assets log phase 6 label** | The exact text log_phase_6. |
| **fleet_assets log phase 7 label** | The exact text log_phase_7. |
| **fleet_assets log phase 8 label** | The violet-harbor stamp. |
| **fleet_assets log phase 9 label** | The exact text log_phase_9. |
| **Pilot rank cutoff 1** | The third argument. |
| **Pilot rank cutoff 2** | The third argument increased by 1. |
| **Pilot rank cutoff 3** | The third argument increased by 2. |
| **Pilot rank cutoff 4** | The third argument increased by 3. |
| **Pilot rank cutoff 5** | The third argument increased by 4. |
| **Pilot rank cutoff 6** | The third argument increased by 5. |
| **Pilot rank cutoff 7** | The cedar-comb gate. |
| **Pilot rank cutoff 8** | The third argument increased by 7. |
| **Pilot rank cutoff 9** | The third argument increased by 8. |
| **fleet_assets identifier cutoff 1** | The sixth argument. |
| **fleet_assets identifier cutoff 2** | The sixth argument increased by 1. |
| **fleet_assets identifier cutoff 3** | The sixth argument increased by 2. |
| **fleet_assets identifier cutoff 4** | The sixth argument increased by 3. |
| **fleet_assets identifier cutoff 5** | The sixth argument increased by 4. |
| **fleet_assets identifier cutoff 6** | The marl-pivot gate. |
| **fleet_assets identifier cutoff 7** | The sixth argument increased by 6. |
| **fleet_assets identifier cutoff 8** | The sixth argument increased by 7. |
| **fleet_assets identifier cutoff 9** | The sixth argument increased by 8. |
| **Survivor-pilot text** | The second argument. |
| **fleet_assets-match text** | The fifth argument. |
| **fleet_assets order-year floor** | The fourth argument. |
| **Pilot age threshold** | The first argument. |
| **fleet_assets-match separator** | The exact text :. |
| **Orphan pilot base marker** | The base marker text used for orphan-pilot records. |
| **Orphan pilot append marker** | The exact text :orphan_pilot. |
| **Age-below base marker** | The exact text age_below_threshold. |
| **Age-below append marker** | The sable-echo tail. |
## 5. Processing specification

The sequence is part of the behavior. A pilot or fleet_assets removed earlier is gone permanently and is not affected by later changes. Each label-setting step applies to every matching entity that exists at that moment.

1. Set every current pilot's position to **Pilot phase 1 label**.
2. Remove every current pilot whose rank is strictly below **Pilot rank cutoff 1**.
3. Set every current fleet_assets's model to **brass-cabin stamp**.
4. Remove every current fleet_assets whose identifier is strictly below **fleet_assets identifier cutoff 1**.
5. Set every current pilot's position to **Pilot phase 2 label**.
6. Remove every current pilot whose rank is strictly below **Pilot rank cutoff 2**.
7. Set every current fleet_assets's model to **fleet_assets log phase 2 label**.
8. Remove every current fleet_assets whose identifier is strictly below **fleet_assets identifier cutoff 2**.
9. Set every current pilot's position to **Pilot phase 3 label**.
10. Remove every current pilot whose rank is strictly below **Pilot rank cutoff 3**.
11. Set every current fleet_assets's model to **fleet_assets log phase 3 label**.
12. Remove every current fleet_assets whose identifier is strictly below **fleet_assets identifier cutoff 3**.
13. Set every current pilot's position to **Pilot phase 4 label**.
14. Remove every current pilot whose rank is strictly below **Pilot rank cutoff 4**.
15. Set every current fleet_assets's model to **fleet_assets log phase 4 label**.
16. Remove every current fleet_assets whose identifier is strictly below **fleet_assets identifier cutoff 4**.
17. Set every current pilot's position to **Pilot phase 5 label**.
18. Remove every current pilot whose rank is strictly below **Pilot rank cutoff 5**.
19. Set every current fleet_assets's model to **fleet_assets log phase 5 label**.
20. Remove every current fleet_assets whose identifier is strictly below **fleet_assets identifier cutoff 5**.
21. Set every current pilot's position to **Pilot phase 6 label**.
22. Remove every current pilot whose rank is strictly below **Pilot rank cutoff 6**.
23. Set every current fleet_assets's model to **fleet_assets log phase 6 label**.
24. Remove every current fleet_assets whose identifier is strictly below **marl-pivot gate**.
25. Set every current pilot's position to **Pilot phase 7 label**.
26. Remove every current pilot whose rank is strictly below **cedar-comb gate**.
27. Set every current fleet_assets's model to **fleet_assets log phase 7 label**.
28. Remove every current fleet_assets whose identifier is strictly below **fleet_assets identifier cutoff 7**.
29. Set every current pilot's position to **Pilot phase 8 label**.
30. Remove every current pilot whose rank is strictly below **Pilot rank cutoff 8**.
31. Set every current fleet_assets's model to **violet-harbor stamp**.
32. Remove every current fleet_assets whose identifier is strictly below **fleet_assets identifier cutoff 8**.
33. Set every current pilot's position to **Pilot phase 9 label**.
34. Remove every current pilot whose rank is strictly below **Pilot rank cutoff 9**.
35. Set every current fleet_assets's model to **fleet_assets log phase 9 label**.
36. Remove every current fleet_assets whose identifier is strictly below **fleet_assets identifier cutoff 9**.
37. After all nine pilot and fleet_assets groups are complete, update pilot records that still match at least one remaining pilot. For each such record, set its record text value to **Survivor-pilot text**, overwriting whatever was there, including null. Records with no remaining matching pilot are unchanged by this step.
38. Next, update pilot records that match at least one remaining fleet_assets where that same fleet_assets's order year is at least **fleet_assets order-year floor**. Use the record text value as it stands at that moment. If it is null, set it to **fleet_assets-match text**. If it is not null, replace it with the existing value followed immediately by **fleet_assets-match separator** and then **fleet_assets-match text**. Records without a remaining matching fleet_assets at or above that order-year floor are unchanged by this step.
39. Next, update the orphan-pilot records. Use the record text value as it stands at that moment. If it is null, set it to **Orphan pilot base marker**. If it is not null, replace it with the existing value followed immediately by **Orphan pilot append marker**. Records outside that orphan-pilot set are unchanged by this step.
40. Finally, update every pilot record that matches at least one pilot currently present where that same pilot's age is strictly below **Pilot age threshold**. Use the record text value as it stands at that moment. If it is null, set it to **Age-below base marker**. If it is not null, replace it with the existing value followed immediately by **sable-echo tail**. Records without a remaining matching pilot below the age threshold are unchanged by this step.

## 6. Edge cases and error behaviour

If a target set is empty for any operation, that operation changes nothing and processing continues.

A row qualifies for a comparison-based change or removal only when the comparison is true. False and null or unknown comparisons do not qualify it. Identifier matching uses normal PostgreSQL equality behavior, so a null pilot or fleet_assets identifier doesn't match anything.

If **Survivor-pilot text** is null, the matching pilot records in that step become null.

If **fleet_assets-match text** is null, PostgreSQL text concatenation behavior applies in the fleet_assets-based record step: a null current record value set to it stays null, and a non-null current record value followed by **fleet_assets-match separator** and then that null becomes null.

The ordering in section 5 is guaranteed. This matters because removals change which pilots and fleet_assets still exist for later label changes and for the pilot-record matching steps, and each pilot-record step works from the record text value left by the previous pilot-record step.

Do not add special validation, custom errors, exception handling, notices, row-count checks, commits, or rollbacks. Any PostgreSQL error propagates normally to the caller, with transaction effects handled by PostgreSQL in the usual way.