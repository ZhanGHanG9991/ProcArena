# Reported behaviour

The procedure does not compile. After fixing the compile error, it still produces wrong data starting with this call on a fresh database:

```sql
CALL sp('female', 5, 5, 'Beltmolen', 123.4::real);
```

The affected tables are architect, bridge, and mill.