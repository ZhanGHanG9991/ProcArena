# How the procedure is called

Call it as a procedure, with arguments passed by position:

```sql
CALL sp(<arg1>, <arg2>, <arg3>, <arg4>, <arg5>);
```

Use this exact interface: sp(arg1 integer, arg2 integer, arg3 text, arg4 integer, arg5 text). Here arg1 is the years-worked value, arg2 is the journalist number / range selector, arg3 is the supplied person name, arg4 is the event number, and arg5 is the supplied venue.