## Slots

### {SLOT_1}
Kind: assignment.

Apply the Fallowmark protocol to initialize the internal energy target.

### {SLOT_3}
Kind: assignment.

Set the internal emission ceiling from the third argument. If that argument is missing, use 1000.0 instead.

### {SLOT_4}
Kind: condition.

True when the internal energy target is not positive. Exactly 0 is invalid.

### {SLOT_5}
Kind: assignment.

Reset the internal energy target to 50.0.

### {SLOT_6}
Kind: condition.

True when the internal low-toner threshold is not positive or is over 100. Exactly 0 is invalid; exactly 100 is valid.

### {SLOT_7}
Kind: assignment.

Reset the internal low-toner threshold to 20.0.

### {SLOT_8}
Kind: condition.

True when the internal emission ceiling is not positive. Exactly 0 is invalid.

### {SLOT_9}
Kind: assignment.

Apply the Fallowmark protocol to restore the internal emission ceiling.

### {SLOT_10}
Kind: predicate.

Only the fuzzy membership rule for toner level being low: the variable text is exactly 'toner_level' and the membership level is exactly 'low'.

### {SLOT_11}
Kind: condition.

True when the fuzzy-rule-adjusted low-toner threshold is not positive or is over 100. Exactly 0 is invalid; exactly 100 is valid.

### {SLOT_12}
Kind: assignment.

Reset the internal low-toner threshold to 20.0.

### {SLOT_13}
Kind: predicate.

Only stale, low-saving energy readings: the reading time is strictly before the start of the day that is 180 days before the fleet as-of date, and the energy saved is strictly below the internal energy target. A reading exactly on the cutoff stays, and a reading exactly at the target stays.

### {SLOT_14}
Kind: predicate.

Only current fleet_devices that do not already have a matching carbon emission record.

### {SLOT_15}
Kind: predicate.

Only carbon emission records whose factor is strictly above the internal emission ceiling and whose matching printer no longer exists. Existing fleet_devices keep their carbon records even when the factor is high.

### {SLOT_17}
Kind: condition.

True when the Fallowmark protocol has tripped.