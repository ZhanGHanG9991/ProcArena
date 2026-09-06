Summary: Change the existing procedure so the member loop handles the new name, purchase, and register behavior, then does the later uplift and branch amounts.

For each member fetched, set the name by Level: Level 6 gets the second argument, a single space, then the existing name; everyone else gets just the second argument. Then increase that member's purchase totals by 10 pounds, or 20 pounds when the member's hometown contains the text South Carolina. Using those updated purchase totals, set the member's register year to the purchase row's year where the total is greater than 400.

After the loop, add another 30 pounds to every purchase for members numbered above the first argument whose hometown contains the text South Carolina.

Finally set every branch's membership amount to the text 100 when it has at least one purchase with that branch's identifier, a member number above the first argument, and a total greater than 400; otherwise use the text 50. That's it.