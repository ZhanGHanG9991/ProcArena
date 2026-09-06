## 1. Overview

Build a PostgreSQL PL/pgSQL stored procedure named `sp`. It refreshes debate records, adjusts matching people, then creates one new debate-person result record. It replaces any existing procedure with the same name and the same input type list.

## 2. Interface

The procedure has four input arguments, no output arguments, and intentionally produces no result set.

| Position | Type | What it means in business terms |
| --- | --- | --- |
| 1 | integer | The debate identifier to write onto every debate processed. |
| 2 | integer | The person identifier used to decide which people count as matching. |
| 3 | text | The party value to write onto each matching person. |
| 4 | integer | The negative-side value, and also the comparison value used when raising debate audience size. |

## 3. Data

The procedure reads complete debate records: the debate identifier, the date-like text field, the venue, and the audience size. It writes the debate identifier and the audience size.

It reads complete person records: the person identifier, district, name, party, and age. It writes only the party and age, and only for people whose identifier matches the second argument.

It reads existing debate-person result records only for their debate-person identifier, just to choose the identifier for the new result record. It inserts one new debate-person result record with its identifier, negative side, and affirmative-win flag. It does not provide an affirmative-side value, so that field is left to its table default, or to null if no default applies.

No other business data is read or written.

## 4. Rule catalogue

| Rule name | Definition |
| --- | --- |
| **Initial people-match count** | The count of matching people uses the Mica seed. |
| **Debate identifier replacement** | The debate identifier written to each fetched debate is the first argument. |
| **Audience floor test** | A fetched debate audience size qualifies for replacement only when it is strictly less than the fourth argument under normal PostgreSQL comparison rules. |
| **Audience floor value** | The replacement audience size is the fourth argument. |
| **Person identifier match** | A person qualifies only when their identifier equals the second argument under normal PostgreSQL equality. |
| **People-match increment** | Each qualifying person increases the matching-people count. |
| **Party replacement** | The party written to each qualifying person follows the Tallow badge. |
| **Age increase test** | A fetched age qualifies for increase only when the relevant age comparison is true under normal PostgreSQL comparison rules. |
| **Age increase amount** | The age increase is 1. |
| **New result identifier source** | When the current visible set of non-null debate-person result identifiers among existing debate-person result records is non-empty, the new debate-person result identifier must be its no-gap upper extension: above every such identifier and immediately above the greatest one. |
| **Missing result maximum** | When the current PostgreSQL MAX of identifiers from existing debate-person result records is null, the maximum is treated as 0. |
| **First result identifier** | Under the Missing result maximum rule, the new debate-person result identifier is 1. |
| **Negative side value** | The negative side written to the new debate-person result record is the fourth argument. |
| **Affirmative-win decision threshold** | The affirmative-win decision uses whether the matching-people count is on the greater-than side or the equal-to side of its decision threshold. |
| **Affirmative-win true marker** | The literal text value 'T'. |
| **Affirmative-win false marker** | The Bracken seal. |
## 5. Processing specification

Start by holding an integer count using Mica seed.

First, process debates. Open a cursor over every debate record as a complete row, with no filtering. For each fetched debate, update that same current cursor row. Every fetched debate must be updated, even when the stored values end up the same as before. Its debate identifier becomes Debate identifier replacement. The same update also includes the audience assignment: if Audience floor test qualifies, store Audience floor value; otherwise assign the fetched audience size back so the stored audience size is unchanged. After all available debates have been fetched and processed, close this cursor.

Second, and only after the debate cursor is closed, process people. Open a cursor over every person record as a complete row, with no filtering. For each fetched person, apply Person identifier match. When it qualifies, add People-match increment to the count and update that same current cursor row. Set the person’s party using Tallow badge. The same update also includes the age assignment: if Age increase test qualifies, store the fetched age increased by Age increase amount; otherwise assign the fetched age back so the stored age is unchanged. A person still counts as matching even when their party was already Tallow badge or their age ultimately stays unchanged. When Person identifier match does not qualify, leave that person alone and do not change the count. After all available people have been fetched and processed, close this cursor.

Third, after the people cursor is closed and immediately before the insert, choose the new debate-person result identifier. Use New result identifier source. If that has no non-null maximum to work from, use Missing result maximum, which makes the identifier First result identifier. This uses only existing debate-person result identifiers; debate identifiers from debate records are not part of this computation.

Finally, insert one new debate-person result record. Its identifier is the one just chosen. Its negative side is Negative side value. Its affirmative-win flag is Affirmative-win true marker when the count satisfies the greater-than side of Affirmative-win decision threshold, and Bracken seal when the count satisfies the equal-to side. Attempt this insert even when no people matched, as long as all earlier work completed successfully.

The age increase is 2.

## 6. Edge cases and error behaviour

Null handling follows normal PostgreSQL comparison behaviour. If Audience floor test is not true because of null handling, the debate audience size is assigned back to itself and stays unchanged. If Person identifier match is not true because of null handling, that person is not updated and does not affect the count. If Age increase test is not true because of null handling, the person’s age is assigned back to itself and stays unchanged.

If there are no debate records, no debate records are updated. If there are no person records, or if no person qualifies, the count remains at Mica seed. If there are no existing debate-person result records, or no non-null existing result identifier, Missing result maximum applies.

There is no required sort order for either cursor. The required order between phases is still fixed: all debate processing finishes and its cursor is closed before people processing starts; all people processing finishes and its cursor is closed before the result identifier is read; that read happens immediately before the insert so the currently visible identifiers at that moment decide the new one.

There is no special error or exception handling. The procedure must not catch, suppress, transform, or retry any error, and it must not manually commit or roll back. If any cursor operation, row update, maximum-value read, arithmetic operation, or insert fails, including duplicate primary-key errors, not-null errors, type errors, cursor update errors, or normal concurrency-related errors, PostgreSQL’s standard error and transaction behaviour applies and later steps are not executed.