## Slots

### {SLOT_1}
- Kind: assignment
- Goes there: twice the first argument.

### {SLOT_2}
- Kind: assignment
- Goes there: the second argument, treated as text.

### {SLOT_3}
- Kind: target
- Goes there: the attendance entry's piece count.

### {SLOT_4}
- Kind: value
- Goes there: that same attendance entry's piece count, one higher than it is now.

### {SLOT_5}
- Kind: predicate
- Goes there: the fourth argument is exactly 'boost', and the attendance entry is for the performance named by the second argument.

### {SLOT_6}
- Kind: target
- Goes there: the attendance entry's piece count.

### {SLOT_7}
- Kind: value
- Goes there: the current integer scratch value, the one initialized from twice the first argument.

### {SLOT_8}
- Kind: predicate
- Goes there: the fourth argument is exactly 'cap', the attendance entry is for the performance named by the second argument, and its piece count is above the current integer scratch value.

### {SLOT_9}
- Kind: condition
- Goes there: the fourth argument is exactly 'threshold_adjust'.

### {SLOT_10}
- Kind: target
- Goes there: the attendance entry's piece count.

### {SLOT_11}
- Kind: value
- Goes there: the attendance entry's current piece count with the third argument's attendance amount added.

### {SLOT_12}
- Kind: predicate
- Goes there: the attendance entry is for the performance named by the second argument, and its piece count has reached or passed the current integer scratch value.

### {SLOT_13}
- Kind: condition
- Goes there: the fourth argument is exactly 'normalize_attendance'.

### {SLOT_14}
- Kind: target
- Goes there: the performance's attendance count.

### {SLOT_15}
- Kind: value
- Goes there: the third argument's attendance amount.

### {SLOT_16}
- Kind: predicate
- Goes there: performances whose current attendance count is below the third argument's attendance amount.

### {SLOT_17}
- Kind: condition
- Goes there: the fourth argument is exactly 'mark_low_attendance'.

### {SLOT_18}
- Kind: target
- Goes there: the performance's host text.

### {SLOT_19}
- Kind: value
- Goes there: the performance's current host text with '_low_attendance' added to the end, using the database's normal concat behavior where missing text counts as empty.

### {SLOT_20}
- Kind: predicate
- Goes there: performances whose attendance count is below the third argument's attendance amount and whose integer text value is present.

### {SLOT_21}
- Kind: target
- Goes there: the member's role text.

### {SLOT_22}
- Kind: value
- Goes there: the member's current role text with '_synced' added to the end, using the database's normal concat behavior where missing text counts as empty.

### {SLOT_23}
- Kind: predicate
- Goes there: the fourth argument is exactly 'sync_member_roles', and this member has at least one attendance entry for the performance named by the second argument, with the attendance entry's member number matching this member's identifier after the attendance entry's member number is treated as text, and with a piece count that has reached or passed the first argument.

### {SLOT_24}
- Kind: condition
- Goes there: the first argument is below 10.

### {SLOT_25}
- Kind: target
- Goes there: the attendance entry's piece count.

### {SLOT_26}
- Kind: value
- Goes there: the attendance entry's current piece count with the second argument's performance number added.

### {SLOT_27}
- Kind: predicate
- Goes there: attendance entries whose current piece count is below the current integer scratch value.

### {SLOT_28}
- Kind: predicate
- Goes there: performances whose attendance count is the third argument's attendance amount, and whose integer text value matches the text scratch value as a PostgreSQL LIKE pattern.

### {SLOT_29}
- Kind: condition
- Goes there: the first argument is below 20.

### {SLOT_30}
- Kind: target
- Goes there: the attendance entry's performance identifier.

### {SLOT_31}
- Kind: value
- Goes there: the integer text value from the current fetched performance row.

### {SLOT_32}
- Kind: predicate
- Goes there: attendance entries whose piece count is the attendance count from the current fetched performance row.

### {SLOT_33}
- Kind: assignment
- Goes there: the current integer scratch value, increased by 1.

### {SLOT_34}
- Kind: condition
- Goes there: the first argument is below 30.

### {SLOT_35}
- Kind: target
- Goes there: the performance's integer text value.

### {SLOT_36}
- Kind: value
- Goes there: the current text scratch value, the one initialized from the second argument as text.

### {SLOT_37}
- Kind: predicate
- Goes there: performances whose attendance count is below the third argument's attendance amount.

### {SLOT_38}
- Kind: target
- Goes there: the attendance entry's performance identifier.

### {SLOT_39}
- Kind: value
- Goes there: the attendance entry's current performance identifier with '_updated' added to the end, using the database's normal concat behavior where missing text counts as empty.

### {SLOT_40}
- Kind: predicate
- Goes there: performances whose attendance count leaves remainder 0 when divided by 5.

### {SLOT_41}
- Kind: condition
- Goes there: the first argument is below 40.

### {SLOT_42}
- Kind: condition
- Goes there: the second argument's performance number is above 50.

### {SLOT_43}
- Kind: target
- Goes there: the attendance entry's piece count.

### {SLOT_44}
- Kind: value
- Goes there: the attendance entry's current piece count cut in half, using whole-number division.

### {SLOT_45}
- Kind: target
- Goes there: the attendance entry's piece count.

### {SLOT_46}
- Kind: value
- Goes there: the attendance entry's current piece count tripled.

### {SLOT_47}
- Kind: predicate
- Goes there: performances whose integer text value is missing.

### {SLOT_48}
- Kind: target
- Goes there: the attendance entry's performance identifier.

### {SLOT_49}
- Kind: value
- Goes there: the literal text 'final_state'.

### {SLOT_50}
- Kind: predicate
- Goes there: attendance entries whose piece count is above 100.