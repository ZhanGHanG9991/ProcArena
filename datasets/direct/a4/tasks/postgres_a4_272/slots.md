## Slots

### {SLOT_1}
*Kind:* condition. The first argument is below 0.

### {SLOT_2}
*Kind:* assignment. 10 more than the first argument.

### {SLOT_3}
*Kind:* target. The country’s area.

### {SLOT_4}
*Kind:* value. The current result value.

### {SLOT_5}
*Kind:* predicate. The country is the one identified by the second argument.

### {SLOT_6}
*Kind:* condition. The first argument is below 10.

### {SLOT_7}
*Kind:* assignment. Twice the first argument.

### {SLOT_8}
*Kind:* predicate. The country’s area is exactly the first argument.

### {SLOT_9}
*Kind:* condition. The first argument is below 20.

### {SLOT_10}
*Kind:* assignment. 3 less than the first argument.

### {SLOT_11}
*Kind:* target. The coaster’s own identifier.

### {SLOT_12}
*Kind:* value. The third argument increased by the current result value.

### {SLOT_13}
*Kind:* predicate. The coaster’s length is exactly the fourth argument.

### {SLOT_14}
*Kind:* assignment. Half of the first argument, using PostgreSQL’s integer-division behavior.

### {SLOT_15}
*Kind:* predicate. The coaster is the one identified by the third argument.

### {SLOT_16}
*Kind:* predicate. The coaster belongs to the country identified by the second argument, and its length is at least the fourth argument.

### {SLOT_17}
*Kind:* condition. The matching ride count is more than 0.

### {SLOT_18}
*Kind:* target. The country’s population.

### {SLOT_19}
*Kind:* value. That country row’s current population increased by the matching ride count.

### {SLOT_20}
*Kind:* predicate. The country is the one identified by the second argument.

### {SLOT_21}
*Kind:* predicate. The country’s identifier is no greater than the second argument.

### {SLOT_22}
*Kind:* condition. The computed area total is greater than the first argument.

### {SLOT_23}
*Kind:* target. The country’s languages text.

### {SLOT_24}
*Kind:* value. That country row’s current languages text, treating null as empty, with ':area-total' appended.

### {SLOT_25}
*Kind:* predicate. The country is the one identified by the second argument, and its area is no greater than the computed area total.

### {SLOT_26}
*Kind:* predicate. The coaster belongs to the country identified by the second argument, and its length is at least the fourth argument.

### {SLOT_27}
*Kind:* condition. The computed height total is greater than the fourth argument.

### {SLOT_28}
*Kind:* target. The coaster’s status.

### {SLOT_29}
*Kind:* value. That coaster row’s current status, treating null as empty, with ':height-total' appended.

### {SLOT_30}
*Kind:* predicate. The coaster belongs to the country identified by the second argument, and its height is no greater than the computed height total.

### {SLOT_31}
*Kind:* predicate. The coaster belongs to the country identified by the second argument.

### {SLOT_32}
*Kind:* condition. The computed maximum country coaster length is greater than the fourth argument.

### {SLOT_33}
*Kind:* target. The country’s name, not the coaster’s name.

### {SLOT_34}
*Kind:* value. That country row’s current name, treating null as empty, with ':max-length' appended.

### {SLOT_35}
*Kind:* predicate. The country is the one identified by the second argument, and its area is no greater than the first argument increased by the computed maximum country coaster length.

### {SLOT_36}
*Kind:* predicate. The coaster belongs to the country identified by the second argument, its length is below the fourth argument, and its height is below the first argument treated as a real number.

### {SLOT_37}
*Kind:* condition. The short-low ride count is at least the current counter.

### {SLOT_38}
*Kind:* target. The country’s languages text.

### {SLOT_39}
*Kind:* value. That country row’s current languages text, treating null as empty, with ':short-low-' and then the short-low ride count as text appended.

### {SLOT_40}
*Kind:* predicate. The country is the one identified by the second argument, and its population is at least the short-low ride count.

### {SLOT_41}
*Kind:* target. The coaster’s opening-date text.

### {SLOT_42}
*Kind:* value. That coaster row’s current opening-date text, treating null as empty, with ':no-short-low' appended.

### {SLOT_43}
*Kind:* predicate. The coaster belongs to the country identified by the second argument, its own identifier is no greater than the third argument, and its length is below the fourth argument.

### {SLOT_44}
*Kind:* predicate. The coaster belongs to the country identified by the second argument, and its speed text matches exactly the regex literal ^[0-9]+([.][0-9]+)?$.

### {SLOT_45}
*Kind:* condition. The computed average country speed is greater than the first argument treated as a real number.

### {SLOT_46}
*Kind:* target. The country’s languages text.

### {SLOT_47}
*Kind:* value. That country row’s current languages text, treating null as empty, with ':avg-speed-high' appended.

### {SLOT_48}
*Kind:* predicate. The country is the one identified by the second argument.

### {SLOT_49}
*Kind:* target. The coaster’s status.

### {SLOT_50}
*Kind:* value. That coaster row’s current status, treating null as empty, with ':avg-speed-low' appended.

### {SLOT_51}
*Kind:* predicate. The coaster belongs to the country identified by the second argument, and its length is at least the fourth argument.

### {SLOT_52}
*Kind:* assignment. The current counter increased by 1.

### {SLOT_53}
*Kind:* target. The country’s area.

### {SLOT_54}
*Kind:* value. The current result value increased by the current counter.

### {SLOT_55}
*Kind:* predicate. The country is the one identified by the second argument.

### {SLOT_56}
*Kind:* predicate. The coaster’s own identifier is above the current result value.

### {SLOT_57}
*Kind:* assignment. The current result value increased by 5.

### {SLOT_58}
*Kind:* target. The coaster’s length.

### {SLOT_59}
*Kind:* value. The fourth argument increased by the current counter.

### {SLOT_60}
*Kind:* predicate. The coaster is the one identified by the third argument.

### {SLOT_61}
*Kind:* predicate. The country’s area is below the current result value.

### {SLOT_62}
*Kind:* assignment. The current counter multiplied by 2.

### {SLOT_63}
*Kind:* target. The country’s own identifier.

### {SLOT_64}
*Kind:* value. The second argument increased by the current result value.

### {SLOT_65}
*Kind:* predicate. The country’s area is exactly the first argument.

### {SLOT_66}
*Kind:* target. The coaster’s own identifier.

### {SLOT_67}
*Kind:* value. The third argument reduced by the current counter.

### {SLOT_68}
*Kind:* predicate. The coaster’s length is exactly the fourth argument.

### {SLOT_69}
*Kind:* predicate. The country is the one identified by the second argument.

### {SLOT_70}
*Kind:* assignment. The current result value reduced by 4.

### {SLOT_71}
*Kind:* target. The coaster’s length.

### {SLOT_72}
*Kind:* value. Twice the fourth argument.

### {SLOT_73}
*Kind:* predicate. The coaster is the one identified by the third argument.