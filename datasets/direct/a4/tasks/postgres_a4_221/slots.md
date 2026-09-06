Use the slots to express the cleanup rules, not to change the surrounding template.

`{SLOT_1}` and `{SLOT_12}` target the manager’s own level. `{SLOT_2}` is `-1`; `{SLOT_13}` is `-2`. `{SLOT_14}` targets the railway number stored on a manager-to-railway link, and `{SLOT_19}` targets the management start year on a manager-to-railway link. `{SLOT_7}` advances the fetched-row count by one; `{SLOT_15}` is the current fetched-row count. `{SLOT_17}` means the cursor fetched the full batch of 8 age values. `{SLOT_20}` is the fifth argument.

For predicates based on the fetched age value, use `{SLOT_3}` for Managers whose age matches it, `{SLOT_4}` for Manager-to-railway links whose manager number matches it, `{SLOT_5}` for Managers whose own level matches it, and `{SLOT_6}` for Manager-to-railway links whose railway number matches it.

For the target railway cleanup, `{SLOT_8}` finds a train attached to the target railway record: the train’s railway number matches that railway’s number, and that railway is numbered by the sixth argument, built by the builder text from the second argument, with built value from the fifth argument. `{SLOT_9}` finds Trains on the railway numbered by the sixth argument whose train name is the second argument. `{SLOT_10}` finds Railways numbered by the sixth argument whose built value is the fifth argument. `{SLOT_11}` finds Trains whose starting place is the second argument and whose arrival value is the fifth argument.

For the target manager links, `{SLOT_16}` finds Manager-to-railway links for the manager numbered by the fourth argument. `{SLOT_18}` narrows those to links whose management start year is the fifth argument, with two missing values counting as the same too. `{SLOT_21}` finds those whose stored railway number is the current fetched-row count.

For stale or marked records, `{SLOT_22}` is Managers with no working-year start value, `{SLOT_23}` is Manager-to-railway links with no management start year, `{SLOT_24}` is Managers whose own level is below 0, and `{SLOT_25}` is Manager-to-railway links whose railway number is below 0.

For age offsets, `{SLOT_26}` and `{SLOT_27}` pair Managers whose age is 1 year less than the first argument with Manager-to-railway links for the manager numbered 1 less than the fourth argument; `{SLOT_28}` and `{SLOT_29}` do the same for 2 less; `{SLOT_30}` and `{SLOT_31}` do the same for 3 less.

For named stale states, `{SLOT_32}` and `{SLOT_33}` match Managers whose working-year start value is `extra_stale` and Manager-to-railway links whose management start year is `extra_stale_log`; `{SLOT_34}` and `{SLOT_35}` use `more_stale` and `more_stale_log`; `{SLOT_36}` and `{SLOT_37}` use `final_stale` and `final_stale_log`.