# How the procedure is called

It is invoked with `CALL`, never as a function, and takes its arguments by position:

```sql
CALL sp(<arg1>, <arg2>, <arg3>, <arg4>, <arg5>);
```

| argument | position | type |
| --- | --- | --- |
| arg1 | 1 | integer |
| arg2 | 2 | integer |
| arg3 | 3 | text |
| arg4 | 4 | integer |
| arg5 | 5 | text |

The names above are placeholders. Declare the parameters in this order with these types; what each one means is in the request.
