# Reported behaviour

The procedure does not compile. Once the compilation errors are fixed, it still behaves incorrectly, as follows.

Running the calls below in order against a fresh database, the data is wrong from call 1 onwards:

```sql
CALL sp(90, 2, 2008, 15, 'Fiddletown')
```

After that call the following table(s) do not hold what they should:

- appellations
- wine

