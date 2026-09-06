## Slots

All references below to the reference date, initial average cost, record count, maintenance-id counter, and final cost cutoff mean the values captured once at the top, before any data changes. The reference date is the latest maintenance date at that moment, or 2024-01-01 if none. The final cost cutoff is half the largest maintenance amount at that moment, or zero if none.

### {SLOT_1}
Kind: assignment.
The optimistic deletion threshold: the initial average cost, increased by one hundredth of itself for every maintenance record that existed at the start.

### {SLOT_2}
Kind: assignment.
The normalized cost used for the optimistic branch's preventive maintenance inserts: ninety percent of the initial average cost, rounded to two decimal places.

### {SLOT_3}
Kind: target.
The device's operating-status field.

### {SLOT_4}
Kind: value.
The exact text 'Maintenance'.

### {SLOT_5}
Kind: predicate.
Only device rows whose operating status is exactly 'Operational' and whose warranty expiry date is strictly before the reference date.

### {SLOT_6}
Kind: target.
The device's operating-status field.

### {SLOT_7}
Kind: value.
The exact text 'Maintenance'.

### {SLOT_8}
Kind: predicate.
Only device rows that are still exactly 'Operational', have at least one maintenance record for the device, and have no maintenance record for the device whose next maintenance date is on or after the reference date.

### {SLOT_9}
Kind: condition.
The scenario argument, uppercased, is exactly 'OPTIMISTIC'.

### {SLOT_10}
Kind: target.
The device's warranty-expiry field.

### {SLOT_11}
Kind: value.
The later of the device's current warranty expiry date and the date 36 calendar months after the reference date.

### {SLOT_12}
Kind: predicate.
Only device rows whose associated location's country is exactly 'USA'.

### {SLOT_13}
Kind: target.
The maintenance record's recorded amount field.

### {SLOT_14}
Kind: value.
Eighty percent of that record's current amount, rounded to two decimal places.

### {SLOT_15}
Kind: predicate.
Only maintenance records whose maintenance type is exactly 'Routine'.

### {SLOT_16}
Kind: target.
The device's operating-status field.

### {SLOT_17}
Kind: value.
The exact text 'Operational'.

### {SLOT_18}
Kind: predicate.
Only device rows whose warranty expiry date is strictly later than the reference date.

### {SLOT_19}
Kind: target.
The manufacturer's contact-person field.

### {SLOT_20}
Kind: value.
The exact text 'Reliability Engineer'.

### {SLOT_21}
Kind: target.
The manufacturer's contact-email field.

### {SLOT_22}
Kind: value.
The exact email address 'reliability@example.com'.

### {SLOT_23}
Kind: predicate.
Only manufacturers whose country is exactly 'USA'.

### {SLOT_24}
Kind: condition.
The current device row's warranty expiry date is strictly later than the reference date.

### {SLOT_25}
Kind: assignment.
The next maintenance id: the current maintenance-id counter, plus one.

### {SLOT_26}
Kind: target.
The location's contact-person field.

### {SLOT_27}
Kind: value.
The exact text 'Upgraded Support Contact'.

### {SLOT_28}
Kind: predicate.
The location row corresponding to the current device's location.

### {SLOT_29}
Kind: predicate.
Only maintenance records whose recorded amount is strictly greater than the optimistic deletion threshold.

### {SLOT_30}
Kind: condition.
The scenario argument, uppercased, is exactly 'PESSIMISTIC'.

### {SLOT_31}
Kind: target.
The maintenance record's recorded amount field.

### {SLOT_32}
Kind: value.
The record's current amount increased by fifteen percent of itself, not rounded.

### {SLOT_33}
Kind: predicate.
Only maintenance records whose maintenance type is exactly 'Emergency'.

### {SLOT_34}
Kind: target.
The manufacturer's contact-person field.

### {SLOT_35}
Kind: value.
The exact text 'Escalation Lead'.

### {SLOT_36}
Kind: target.
The manufacturer's support-email field.

### {SLOT_37}
Kind: value.
The exact email address 'escalation@example.com'.

### {SLOT_38}
Kind: predicate.
Only manufacturers whose country is exactly 'USA'.

### {SLOT_39}
Kind: condition.
The current device row's operating status is exactly 'Operational'.

### {SLOT_40}
Kind: assignment.
The next maintenance id: the current maintenance-id counter, plus one.

### {SLOT_41}
Kind: target.
The current device row's operating-status field.

### {SLOT_42}
Kind: value.
The exact text 'Maintenance'.

### {SLOT_43}
Kind: target.
The location's latitude field.

### {SLOT_44}
Kind: value.
The location's current latitude, minus 0.0005.

### {SLOT_45}
Kind: target.
The location's longitude field.

### {SLOT_46}
Kind: value.
The location's current longitude, plus 0.0005.

### {SLOT_47}
Kind: predicate.
The location row corresponding to the current device's location.

### {SLOT_48}
Kind: predicate.
Only maintenance records whose next maintenance date is strictly earlier than 90 days before the reference date.

### {SLOT_49}
Kind: target.
The maintenance record's recorded amount field.

### {SLOT_50}
Kind: value.
The record's current amount, increased by one percent of the initial average cost, rounded to two decimal places.

### {SLOT_51}
Kind: predicate.
Only maintenance records whose maintenance type is exactly 'Routine'.

### {SLOT_52}
Kind: target.
The manufacturer's contact-person field.

### {SLOT_53}
Kind: value.
The exact text 'Standard Support'.

### {SLOT_54}
Kind: target.
The manufacturer's website field.

### {SLOT_55}
Kind: value.
The exact URL 'www.baseline.example'.

### {SLOT_56}
Kind: predicate.
Only manufacturers whose country is exactly 'USA'.

### {SLOT_57}
Kind: assignment.
The next maintenance id: the current maintenance-id counter, plus one.

### {SLOT_58}
Kind: target.
The device's last-maintenance-date field.

### {SLOT_59}
Kind: value.
The reference date.

### {SLOT_60}
Kind: target.
The location's contact-person field.

### {SLOT_61}
Kind: value.
The exact text 'Baseline Contact'.

### {SLOT_62}
Kind: predicate.
The location row corresponding to the current device's location.

### {SLOT_63}
Kind: predicate.
Only maintenance records whose maintenance date is strictly earlier than 24 calendar months before the reference date.

### {SLOT_64}
Kind: target.
The maintenance record's recorded amount field.

### {SLOT_65}
Kind: value.
One hundred ten percent of the record's current amount, rounded to two decimal places.

### {SLOT_66}
Kind: predicate.
Only maintenance records whose recorded amount is strictly greater than the final cost cutoff, which is half the largest maintenance amount present at the start, or zero if there was none.

### {SLOT_67}
Kind: target.
The device's last-maintenance-date field.

### {SLOT_68}
Kind: value.
The latest maintenance date among all maintenance records that remain for the device at that final synchronization point.

### {SLOT_69}
Kind: predicate.
Only device rows that have at least one remaining maintenance record and whose current last-maintenance date is null or is earlier than the latest remaining maintenance date for the device.

### {SLOT_70}
Kind: condition.
The cursor over device rows is currently open.