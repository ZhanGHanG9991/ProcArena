# How the procedure is called

It is invoked with `CALL`, never as a function, and takes its arguments by position:

```sql
CALL sp(<arg1>, <arg2>, <arg3>, <arg4>);
```

| argument | position | type |
| --- | --- | --- |
| arg1 | 1 | VARCHAR2 |
| arg2 | 2 | VARCHAR2 |
| arg3 | 3 | NUMBER |
| arg4 | 4 | NUMBER |

The names above are placeholders. Declare the parameters in this order with these types; what each one means is in the request.
