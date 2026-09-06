## Slots

### {SLOT_1}
Kind: predicate
What goes there: Only historical analysis rows for the requested gauge.

### {SLOT_2}
Kind: assignment
What goes there: The average total rainfall over those historical analysis rows: the total rainfall sum from the aggregation above divided by the number of rows in it; if there are no such rows, this average must be NULL, not 0.

### {SLOT_3}
Kind: predicate
What goes there: Only live rainfall rows for the requested gauge.

### {SLOT_4}
Kind: predicate
What goes there: Only the gauge row for the requested gauge id.

### {SLOT_5}
Kind: assignment
What goes there: The gauge's elevation: 0 (used only because no gauge row was found).

### {SLOT_6}
Kind: assignment
What goes there: The gauge's status: `UNKNOWN`.

### {SLOT_7}
Kind: assignment
What goes there: The gauge's installation location: `UNKNOWN`.

### {SLOT_8}
Kind: predicate
What goes there: Only warning rules whose active flag is 1 (the active rules).

### {SLOT_9}
Kind: assignment
What goes there: The warning threshold used for the risk branches: the average threshold of the active rules just computed, falling back to 50 if that average is NULL. With no active rules the query already supplies 1 as the average threshold.

### {SLOT_10}
Kind: assignment
What goes there: The current total rainfall as a percentage of the historical average total rainfall, using the NULL-aware quotient rule: if the numerator is missing, or the denominator is missing or zero, the percentage is 0.

### {SLOT_11}
Kind: assignment
What goes there: The current intensity ratio. It blends the supplied current intensity relative to the historical average intensity, weighted 0.7, with the supplied current intensity relative to the live average intensity, weighted 0.3. Each of the two relative intensities uses the NULL-aware quotient rule.

### {SLOT_12}
Kind: assignment
What goes there: The elevation penalty: the amount by which the gauge's elevation exceeds the 500-metre baseline, counted in 100-metre units; if it is at or below that baseline, it is 0.

### {SLOT_13}
Kind: assignment
What goes there: The energy factor: 1 minus the average energy saved divided by 5000, but never below 0.7. If the calculation would go below 0.7, use 0.7.

### {SLOT_14}
Kind: assignment
What goes there: The emission factor: 1 plus the average annual emissions divided by 1000.

### {SLOT_15}
Kind: assignment
What goes there: The risk score: the current rain ratio weighted 0.55, the current intensity ratio weighted 0.35, and the elevation penalty weighted 0.10. That combination is multiplied by the energy factor, and then the emission factor is added.

### {SLOT_16}
Kind: condition
What goes there: The gauge's status is exactly `Maintenance`.

### {SLOT_17}
Kind: assignment
What goes there: Multiply the risk score by 1.10.

### {SLOT_18}
Kind: condition
What goes there: All three are true: there is at least one historical analysis row for this gauge; the gauge's installation location contains the exact substring `Coastal`; and the supplied current intensity is strictly greater than the historical maximum intensity. If the supplied current intensity is NULL, it is not true.

### {SLOT_19}
Kind: assignment
What goes there: Multiply the risk score by 1.25.

### {SLOT_20}
Kind: condition
What goes there: The latest parsed historical analysis time exists (is not NULL).

### {SLOT_21}
Kind: assignment
What goes there: The retention cutoff: the latest parsed historical analysis time made earlier by the retention-days argument.

### {SLOT_22}
Kind: condition
What goes there: The risk score is at least the warning threshold.

### {SLOT_23}
Kind: assignment
What goes there: The flood-risk label: `HIGH_FLOOD_RISK`.

### {SLOT_24}
Kind: assignment
What goes there: The membership level: `HIGH`.

### {SLOT_25}
Kind: assignment
What goes there: The scale factor: 1 plus the risk score divided by 1000.

### {SLOT_26}
Kind: assignment
What goes there: The offset: the risk score times 0.02.

### {SLOT_27}
Kind: target
What goes there: The threshold value of the active warning rule being updated.

### {SLOT_28}
Kind: value
What goes there: The rule's existing threshold scaled by the scale factor and then increased by the offset.

### {SLOT_29}
Kind: target
What goes there: The description of that same warning rule.

### {SLOT_30}
Kind: value
What goes there: The rule's existing description with this appended: a space, `[risk score `, the risk score formatted with Oracle format `999.9`, and `]`.

### {SLOT_31}
Kind: predicate
What goes there: Only active warning rules whose severity level is at least the average severity of the active rules.

### {SLOT_32}
Kind: target
What goes there: The description of an active warning rule whose severity level is below the average severity. The threshold of that rule is left unchanged in this update.

### {SLOT_33}
Kind: value
What goes there: The rule's existing description with this appended: a space, `[monitor risk score `, the risk score formatted with Oracle format `999.9`, and `]`.

### {SLOT_34}
Kind: predicate
What goes there: Only active warning rules whose severity level is below the average severity of the active rules.

### {SLOT_35}
Kind: target
What goes there: The gauge's status.

### {SLOT_36}
Kind: value
What goes there: `Maintenance`.

### {SLOT_37}
Kind: predicate
What goes there: The gauge row for the requested gauge id.

### {SLOT_38}
Kind: condition
What goes there: The risk score is at least 0.5 times the warning threshold.

### {SLOT_39}
Kind: assignment
What goes there: The flood-risk label: `MEDIUM_FLOOD_RISK`.

### {SLOT_40}
Kind: assignment
What goes there: The membership level: `MEDIUM`.

### {SLOT_41}
Kind: assignment
What goes there: The scale factor: 1 minus the risk score divided by 2000.

### {SLOT_42}
Kind: assignment
What goes there: The offset: the risk score times 0.01.

### {SLOT_43}
Kind: target
What goes there: The gauge's status.

### {SLOT_44}
Kind: value
What goes there: `Running`.

### {SLOT_45}
Kind: target
What goes there: The gauge's notes, not the rainfall rows' notes.

### {SLOT_46}
Kind: value
What goes there: The gauge's existing notes with this appended: a space, a vertical bar, a space, `medium risk score `, the risk score formatted with Oracle format `999.9`, then `; monitoring cadence adjusted by factor `, then the scale factor formatted with Oracle format `0.999`.

### {SLOT_47}
Kind: predicate
What goes there: The gauge row for the requested gauge id.

### {SLOT_48}
Kind: assignment
What goes there: The flood-risk label: `LOW_FLOOD_RISK`.

### {SLOT_49}
Kind: assignment
What goes there: The membership level: `LOW`.

### {SLOT_50}
Kind: assignment
What goes there: The scale factor: 0.99.

### {SLOT_51}
Kind: assignment
What goes there: The offset: 0.

### {SLOT_52}
Kind: predicate
What goes there: Only live rainfall rows for the requested gauge whose rainfall amount is below the drought-threshold argument.

### {SLOT_53}
Kind: predicate
What goes there: Historical analysis rows for the requested gauge where the total rainfall amount minus the minimum rainfall intensity is below the historical average total rainfall, and whose parsed analysis time is earlier than the retention cutoff. Normal NULL semantics apply, so a NULL average or NULL cutoff makes the corresponding condition false.

### {SLOT_54}
Kind: assignment
What goes there: The current rainfall row's rainfall amount as a percentage of the historical average total rainfall, using the NULL-aware quotient rule.

### {SLOT_55}
Kind: assignment
What goes there: The current rainfall row's intensity as a percentage of the historical average intensity, using the NULL-aware quotient rule.

### {SLOT_56}
Kind: assignment
What goes there: The row risk: the row rain ratio weighted 0.6 and the row intensity ratio weighted 0.4.

### {SLOT_57}
Kind: condition
What goes there: The row's temperature is below 20 and its humidity is above 70.

### {SLOT_58}
Kind: assignment
What goes there: Multiply the row risk by 0.9.

### {SLOT_59}
Kind: condition
What goes there: The row's rainfall amount is below the drought-threshold argument. If the row's rainfall amount is NULL, this is not true.

### {SLOT_60}
Kind: assignment
What goes there: The wind note: empty.

### {SLOT_61}
Kind: assignment
What goes there: The pressure note: empty.

### {SLOT_62}
Kind: condition
What goes there: The row's wind speed, treating a missing wind speed as 0, is greater than 4.

### {SLOT_63}
Kind: assignment
What goes there: Multiply the row risk by 1.1.

### {SLOT_64}
Kind: assignment
What goes there: The wind note becomes the exact text `; high-wind adjustment`.

### {SLOT_65}
Kind: condition
What goes there: The row's atmospheric pressure, treating a missing pressure as 1013, is below 1005.

### {SLOT_66}
Kind: assignment
What goes there: Multiply the row risk by 1.15.

### {SLOT_67}
Kind: assignment
What goes there: The pressure note becomes the exact text `; low-pressure adjustment`.

### {SLOT_68}
Kind: target
What goes there: The notes of the current rainfall row, not the gauge's notes.

### {SLOT_69}
Kind: value
What goes there: Replace those notes with the selected flood-risk label, then a space, `row-risk`, a space, the row risk formatted with Oracle format `999.9`, then `; humidity `, the row's humidity value, `%`, then the wind note, then the pressure note. The row risk in this text is the value after all applicable multiplications.