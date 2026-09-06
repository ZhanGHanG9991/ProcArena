## Slots

### {SLOT_1}
- Kind: condition
- What must go there: The supplied sales figure satisfies the meridian rule. Null does not satisfy the meridian rule.

### {SLOT_3}
- Kind: condition
- What must go there: The fetched song's sales figure is above the supplied sales figure, compared using SQL's three-valued logic; only when that comparison is true is the song's sales changed.

### {SLOT_4}
- Kind: target
- What must go there: The thing being written to in the sales-capping update is the current song's sales figure. It is the song field, not the supplied sales value or anything on the singer side.

### {SLOT_5}
- Kind: value
- What must go there: The value written into the current song's sales figure is the supplied sales figure. It is the same number used in the SLOT_3 comparison.

### {SLOT_6}
- Kind: condition
- What must go there: The processed-row counter satisfies the meridian rule. If it does, the error for no processed song rows fires, and the later chart-position and net-worth updates are skipped.

### {SLOT_7}
- Kind: target
- What must go there: The thing being written to in the chart-position update is each updated song's highest chart position. It is a per-song field, not a singer field.

### {SLOT_8}
- Kind: value
- What must go there: The value assigned to each updated song's highest chart position is that song's rank among the rows affected by the chart-position update, ordered by ascending id.

### {SLOT_9}
- Kind: predicate
- What must go there: The rows affected by the chart-position update are exactly those song rows whose id is above the supplied song id. Rows at or below that id are not touched by this update.

### {SLOT_10}
- Kind: target
- What must go there: The thing being written to in the net-worth update is each updated singer's net worth in millions. It is the singer's own net-worth figure, not a song field.

### {SLOT_12}
- Kind: predicate
- What must go there: Only singers who satisfy the meridian rule are updated. Singers who do not are left unchanged; this predicate selects the singer rows to update, not the song rows.

### Note

For {SLOT_7}, the thing being written to in the chart-position update is each updated song's lowest chart position, and it is a per-song field, not a singer field.