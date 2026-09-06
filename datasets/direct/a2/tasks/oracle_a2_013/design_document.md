## 1. Overview

`sp` is an Oracle PL/SQL stored procedure with exactly four arguments. It updates the usual official-status marker on qualifying language-statistics rows, counts those changes, then does the country/city follow-up from that count. Use savepoint `sp_start`.

## 2. Interface

The procedure takes exactly four arguments, in this order:

| Position | Type | Meaning |
| --- | --- | --- |
| 1 | NUMBER | Minimum language-usage percentage. |
| 2 | VARCHAR2 | Official status to apply. |
| 3 | NUMBER | National-output value used for the country side. |
| 4 | VARCHAR2 | City name used when the city side is taken. |

## 3. Data

Use the language-statistics, country, and city entities. Schema names are used exactly as given, preserving case. Language rows are read as needed but only the usual marker is written; country rows decide eligibility and may get one sparse insert; the city path renames all cities.

## 4. Rule catalogue

The language rows to touch are the ones meeting the requested percentage, needing the flag we set, not being that country’s top language, and matching the European country/output/life-expectancy check. The counter starts at zero, and the later country or city values come from the third and fourth arguments.

## 5. Processing specification

Set `sp_start` before changing data, scan and lock the matching language rows, update each current row, and count it. After the scan, if the count is under the usual cutoff insert the country record with the previous-output value; otherwise set every city name to the fourth argument. Do not commit; leave the successful changes in the caller's transaction.

## 6. Edge cases and error behaviour

No fetch order is required. No matches means the insert side. On any error before normal completion, roll back to `sp_start` and re-raise the original error. That's it.