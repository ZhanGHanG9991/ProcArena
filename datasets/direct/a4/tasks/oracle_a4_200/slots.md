## Slots

### {SLOT_1}
- Kind: condition
- Branch membership amount = supplied membership amount.

### {SLOT_2}
- Kind: assignment
- Working membership amount = the branch's current membership amount.

### {SLOT_3}
- Kind: condition
- Branch city is London.

### {SLOT_4}
- Kind: assignment
- Working membership amount = text(current membership amount + 10).

### {SLOT_5}
- Kind: condition
- Working membership amount, as a number, is above 100.

### {SLOT_6}
- Kind: assignment
- Working membership amount = text(100).

### {SLOT_7}
- Kind: condition
- Branch city is Oxford.

### {SLOT_8}
- Kind: condition
- Branch opening year before the update is earlier than 2005.

### {SLOT_9}
- Kind: assignment
- Working membership amount = text(current membership amount - 20).

### {SLOT_10}
- Kind: assignment
- Working membership amount = text(current membership amount - 10).

### {SLOT_11}
- Kind: target
- Update the branch opening year.

### {SLOT_12}
- Kind: value
- Set it to the supplied opening-year value.

### {SLOT_13}
- Kind: target
- Also update the branch membership amount.

### {SLOT_14}
- Kind: value
- Set it to the working membership amount after the city logic.

### {SLOT_15}
- Kind: condition
- Purchase branch identifier = supplied branch value.

### {SLOT_16}
- Kind: predicate
- Member matches this purchase by member identifier and has level at least 6.

### {SLOT_17}
- Kind: condition
- There is at least one such member.

### {SLOT_18}
- Kind: assignment
- Add this purchase total pounds to the qualifying total.

### {SLOT_19}
- Kind: target
- Update the purchase year.

### {SLOT_20}
- Kind: value
- Set it to the supplied year value.

### {SLOT_21}
- Kind: target
- For matching membership-register rows, update registration year.

### {SLOT_22}
- Kind: value
- Set it to the same supplied year value.

### {SLOT_23}
- Kind: predicate
- Membership-register match: same member identifier and branch identifier as this purchase.

### {SLOT_24}
- Kind: condition
- Qualifying total is greater than zero.

### {SLOT_25}
- Kind: target
- Final branch update changes membership amount.

### {SLOT_26}
- Kind: value
- Set it to text(smaller of qualifying total and 100).

### {SLOT_27}
- Kind: predicate
- Final branch update is just London branches, that's it.