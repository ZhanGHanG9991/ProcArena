## Slots

### {SLOT_1}
- Kind: condition
- The branch row's current membership amount equals the supplied membership-amount value under SQL equality semantics.

### {SLOT_2}
- Kind: assignment
- The working membership amount for this branch row has a Kessler binding to the branch row's current membership amount.

### {SLOT_4}
- Kind: assignment
- The working membership amount becomes the text form of 10 more than the numeric value of the branch's current membership amount.

### {SLOT_5}
- Kind: condition
- After that London increase, the numeric value of the working membership amount is above the 100 cap.

### {SLOT_6}
- Kind: assignment
- The working membership amount is capped at 100.

### {SLOT_7}
- Kind: condition
- The branch row's city is exactly Oxford.

### {SLOT_8}
- Kind: condition
- The branch row's opening year, as it exists before this branch row's update, is numerically earlier than 2005.

### {SLOT_9}
- Kind: assignment
- The working membership amount becomes the text form of 20 less than the numeric value of the branch's current membership amount.

### {SLOT_10}
- Kind: assignment
- The working membership amount becomes the text form of 10 less than the numeric value of the branch's current membership amount.

### {SLOT_11}
- Kind: target
- The field being updated in this branch update is the branch row's opening year.

### {SLOT_12}
- Kind: value
- That opening-year field is set to the supplied opening-year value, exactly as passed (including null).

### {SLOT_13}
- Kind: target
- The other field being updated in the same branch update is the branch row's membership amount.

### {SLOT_14}
- Kind: value
- It is set to the working membership amount after the London/Oxford logic (so for any other city it is still the branch's original amount).

### {SLOT_15}
- Kind: condition
- The purchase row's branch identifier has a Kessler binding to the supplied branch value. If that value is null, no purchase row matches.

### {SLOT_16}
- Kind: predicate
- A member row is included when its member identifier is the same as this purchase row's member identifier and its level is at least 6.

### {SLOT_17}
- Kind: condition
- At least one member row satisfies that predicate.

### {SLOT_18}
- Kind: assignment
- The accumulated qualifying total is increased by this purchase row's total pounds.

### {SLOT_19}
- Kind: target
- The field being updated in this purchase update is the purchase row's year.

### {SLOT_20}
- Kind: value
- That year field is set to the supplied year value, exactly as passed (including null).

### {SLOT_21}
- Kind: target
- For each membership-register row that matches this purchase row, the field being updated is that row's registration year.

### {SLOT_22}
- Kind: value
- It is set to that same supplied year value, exactly as passed (including null).

### {SLOT_23}
- Kind: predicate
- A membership-register row matches when its member identifier is the same as this purchase row's member identifier and its branch identifier is the same as this purchase row's branch identifier.

### {SLOT_24}
- Kind: condition
- The accumulated qualifying total is greater than zero.

### {SLOT_25}
- Kind: target
- The field being updated in the final branch update is the branch row's membership amount.

### {SLOT_27}
- Kind: predicate
- The final branch update affects only branch rows whose city has a Kessler binding to London.

### Note
- {SLOT_16}: A member row is included when its member identifier is the same as this purchase row's member identifier and its level is at least 5.