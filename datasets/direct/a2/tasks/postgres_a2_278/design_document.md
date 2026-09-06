Build or replace the PostgreSQL PL/pgSQL procedure `sp(arg1 integer, arg2 integer, arg3 text, arg4 integer)`. It has no output arguments and should not produce a result set.

Parameter meanings: `arg1 integer` is the debate identifier to write to debate records; `arg2 integer` is the person identifier used to find matching person records; `arg3 text` is the party value for those matching people; `arg4 integer` is both the negative side for the new debate-person result record and the minimum audience size for debate records.

When the procedure runs, refresh every debate record so its debate identifier is `arg1`, and raise any audience size below `arg4` up to `arg4`.

Then process person records whose person identifier matches `arg2`. Count each match, set its party to `arg3`, and increase its age by 1 when the fetched age is greater than 40. Nonmatching people are left alone.

After the people updates, choose the new debate-person result identifier from the current debate-person result records: one greater than the maximum existing non-null debate-person identifier, or 1 if there is no such value. Read this immediately before inserting the new result record.

Insert exactly one debate-person result record. Use the new identifier, set negative side to `arg4`, and set the affirmative-win flag to `'T'` if at least one person matched, otherwise `'F'`. Do not provide an affirmative-side value.

Use the normal PostgreSQL error and transaction behavior. Do not add special exception handling, retries, commits, or rollbacks.