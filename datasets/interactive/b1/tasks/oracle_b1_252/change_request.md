Summary: The procedure must process each fetched member's purchases and register entry as well as the member's name, then apply a later purchase uplift and set every branch's membership amount.

Every purchase row is increased by 10 pounds, or by 20 pounds if the member's hometown contains the text North Carolina.

For each member row fetched by the cursor, the name is now set differently depending on that member's Level: for a particular Level, set it to the second argument followed by a single space and the member's existing name; for every other Level, set it to just the second argument. After setting the name, every purchase row for that member has its total increased by 10 pounds, except that if the member's hometown contains the text South Carolina the increase is 20 pounds instead of 10. Then, using the purchase total as just increased, the member's register year must be the year of the last purchase row processed for that member whose increased total exceeds 400; if no such purchase row exists, the register year remains unchanged.

After the loop, but before the branch membership amounts are decided, apply the Catawba rule. This extra 30 is applied to purchase totals in ordinary sequential execution: after the per-member register-year decisions and before the branch decision below.

Finally, every branch's membership amount is set: to the text 100 if at least one purchase row with that branch's identifier and an eligible member number has a total greater than 400, and to the text 50 for every other branch.