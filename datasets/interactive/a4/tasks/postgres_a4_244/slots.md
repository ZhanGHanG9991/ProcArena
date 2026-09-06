## Slots

### {SLOT_1}
Kind: target. The Cinderleaf profile.

### {SLOT_2}
Kind: value. The literal text init.

### {SLOT_3}
Kind: predicate. Restaurants whose address is missing.

### {SLOT_4}
Kind: assignment. The successful cursor-fetch count, raised by 1 from its current value.

### {SLOT_5}
Kind: condition. The fetched major is strictly above 1000.

### {SLOT_6}
Kind: predicate. Students whose major is the fetched major.

### {SLOT_7}
Kind: predicate. Restaurants whose rating is the fetched major.

### {SLOT_9}
Kind: target. The student's first name.

### {SLOT_10}
Kind: value. The fetched first name with the suffix _updated appended.

### {SLOT_11}
Kind: predicate. Students whose major is the fetched major.

### {SLOT_12}
Kind: target. The DiningVenue's address.

### {SLOT_13}
Kind: value. The literal text UPDATED_LOG.

### {SLOT_14}
Kind: predicate. Restaurants whose rating is the fetched major.

### {SLOT_15}
Kind: target. The student's first name.

### {SLOT_16}
Kind: value. The fetched first name with the suffix _checked appended.

### {SLOT_17}
Kind: predicate. Students whose major is the fetched major.

### {SLOT_18}
Kind: predicate. Restaurants whose rating is the fetched major.

### {SLOT_19}
Kind: target. The student's first name.

### {SLOT_20}
Kind: value. The literal text finished.

### {SLOT_21}
Kind: target. The DiningVenue's address.

### {SLOT_22}
Kind: value. The literal text finished_log.

### {SLOT_23}
Kind: predicate. Students whose first name is missing.

### {SLOT_24}
Kind: predicate. Restaurants whose address is missing.

### {SLOT_25}
Kind: target. The student's first name.

### {SLOT_26}
Kind: value. The literal text final_pass.

### {SLOT_27}
Kind: target. The DiningVenue's address.

### {SLOT_28}
Kind: value. The literal text final_pass_log.

### {SLOT_29}
Kind: predicate. Students whose first name matches the exact case-sensitive pattern %error%, meaning lowercase error anywhere in the text.

### {SLOT_30}
Kind: predicate. Restaurants whose address matches the exact case-sensitive pattern %error%, meaning lowercase error anywhere in the text.

### {SLOT_31}
Kind: target. The student's first name.

### {SLOT_32}
Kind: value. The second argument.

### {SLOT_33}
Kind: target. The DiningVenue's address.

### {SLOT_34}
Kind: value. The fourth argument.

### {SLOT_35}
Kind: predicate. Students whose major is the first argument.

### {SLOT_36}
Kind: predicate. Restaurants whose rating is the third argument.

### {SLOT_37}
Kind: condition. The Cinderleaf profile.

### {SLOT_38}
Kind: target. The student's first name.

### {SLOT_39}
Kind: value. The second argument with the suffix _no_cursor_rows appended.

### {SLOT_40}
Kind: predicate. Students whose major is below the first argument.

### {SLOT_41}
Kind: target. The DiningVenue's address.

### {SLOT_42}
Kind: value. The fourth argument with the suffix _cursor_rows appended.

### {SLOT_43}
Kind: predicate. Restaurants whose rating is different from the third argument.

### {SLOT_44}
Kind: target. The visit's amount spent.

### {SLOT_45}
Kind: value. The visit's current amount spent, increased by 1.0 as a real number.

### {SLOT_46}
Kind: predicate. Visits to a currently remaining DiningVenue whose rating is different from the third argument. The visiting student doesn't have to still remain.

### {SLOT_47}
Kind: predicate. The joined DiningVenue's rating is different from the third argument.

### {SLOT_48}
Kind: condition. The active-visit count is strictly bigger than the successful cursor-fetch count.

### {SLOT_49}
Kind: target. The DiningVenue's address.

### {SLOT_50}
Kind: value. The fourth argument with the suffix _active_visits appended.

### {SLOT_51}
Kind: predicate. Remaining restaurants whose rating is different from the third argument and that have at least one current visit to them made by a student who still remains.

### {SLOT_52}
Kind: target. The student's first name.

### {SLOT_53}
Kind: value. The second argument with the suffix _limited_visits appended.

### {SLOT_54}
Kind: predicate. Remaining students who have at least one current visit to a currently remaining DiningVenue whose rating is different from the third argument.

### {SLOT_55}
Kind: target. The visit's amount spent.

### {SLOT_56}
Kind: value. For each matching visit, if its current amount spent is strictly above the successful cursor-fetch count treated as a real number, it drops by 0.5 as a real number; otherwise it rises by 0.5 as a real number. An exact tie goes to the rise case.

### {SLOT_57}
Kind: predicate. Current visits where the visiting student still remains and that student's major is different from the first argument, and the visited DiningVenue still remains and that DiningVenue's rating is different from the third argument.

### {SLOT_58}
Kind: predicate. Active visits whose joined DiningVenue's rating is different from the third argument and whose adjusted amount spent is strictly above the successful cursor-fetch count treated as a real number plus 10.0 as a real number.

### {SLOT_59}
Kind: condition. The high-spend visit count is strictly above 0.

### {SLOT_60}
Kind: target. The DiningVenue's address.

### {SLOT_61}
Kind: value. The fourth argument with the suffix _high_spend appended.

### {SLOT_62}
Kind: predicate. Remaining restaurants whose rating is different from the third argument and that have at least one current visit to them, made by a student who still remains, where the visit's amount spent is strictly above the successful cursor-fetch count treated as a real number plus 10.0 as a real number.

### {SLOT_63}
Kind: target. The student's first name.

### {SLOT_64}
Kind: value. The second argument with the suffix _no_high_spend appended.

### {SLOT_65}
Kind: predicate. Remaining students whose major is different from the first argument and who have no current visit to any currently remaining DiningVenue whose rating is different from the third argument.

### {SLOT_66}
Kind: predicate. Type listings for currently remaining restaurants whose rating is different from the third argument, where the associated DiningVenue type's name is present.

### {SLOT_67}
Kind: condition. The count of distinct typed restaurants is strictly bigger than the successful cursor-fetch count.

### {SLOT_68}
Kind: target. The student's first name.

### {SLOT_69}
Kind: value. The second argument with the suffix _typed_restaurant appended.

### {SLOT_70}
Kind: predicate. Remaining students whose major is different from the first argument and who have at least one current visit to a currently remaining DiningVenue whose rating is different from the third argument and whose DiningVenue type name is present through one of its type listings.

### {SLOT_71}
Kind: target. The DiningVenue's address.

### {SLOT_73}
Kind: predicate. The Cinderleaf profile.