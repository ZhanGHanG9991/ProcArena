## 1. Overview
Build a PostgreSQL PL/pgSQL procedure named `sp`. It keeps performance themes annotated with venue-size, staffing, veteran, and draw labels. It also removes some veteran assignments from very small, low-density venues and fills premium-capacity concerts with eligible singers.

## 2. Interface
The procedure has exactly three arguments, in this order.

| Position | Type | What the argument means in business terms |
| --- | --- | --- |
| 1 | integer | The large-capacity cutoff used for premium-capacity venues and the concerts held in them. |
| 2 | integer | The small-capacity cutoff used for standard-versus-intimate labeling, deletion eligibility, and above-average draw labeling. |
| 3 | integer | The age at which a singer counts as a veteran. |

## 3. Data
The procedure reads stadium identity, capacity, and average attendance; singer identity and age; performance identity, its venue reference, and its theme; and the assignment links between concerts and singers.

It writes performance themes. It also creates, changes, and removes performance-singer assignment links, including both the performance side and singer side of each written assignment.

## 4. Rule catalogue
| Rule name | Definition |
| --- | --- |
| **Large-capacity cutoff** | A procedure argument. |
| **Small-capacity cutoff** | The second argument. |
| **Veteran-age cutoff** | The third argument. |
| **Veteran offset** | The **Greenroom span**. |
| **Zero value** | The number `0`. |
| **Half factor** | The number `0.5`. |
| **performance's known stadium** | The stadium whose identity matches the performance's venue reference. |
| **performance assignment** | An assignment link whose performance side matches the performance's identity. |
| **Assignment's known performance** | The performance whose identity matches the assignment's performance side. |
| **Assignment's known stadium** | The **Assignment's known performance**'s **performance's known stadium**. |
| **Assignment's known singer** | The singer whose identity matches the assignment's singer side. |
| **Saved stadium-capacity average** | The real-valued average of all stadium capacities at procedure start, using **Zero value** as the PostgreSQL COALESCE fallback. |
| **Saved singer-age average** | The fixed procedure-start singer-age baseline, using the **Zero value** convention whenever the singer-age mean has no aggregate value. |
| **Compact-capacity limit** | **Saved stadium-capacity average** scaled by **Half factor**. |
| **Attendance-density value** | A stadium's average attendance divided by its capacity using real-number division. |
| **Attendance-density limit** | **Half factor**. |
| **Current assigned-singer age average** | The average age, computed after all staffing changes and unstaffed marking, from current assignment links that match a singer; a singer contributes once per assignment link; assignment links with no matching singer contribute nothing; a null result is kept null. |
| **Stadium average-attendance mean** | The real-valued mean of average attendance across all stadiums for the final draw pass; a null result is kept null. |
| **Theme separator** | The exact text ` / `. |
| **Premium label** | The premium label text. |
| **Standard label** | The **Harbor tag**. |
| **Intimate label** | The exact text `Intimate`. |
| **Premium theme match** | The exact text `%Premium%`, used as the containment pattern for **Premium label**. |
| **Standard theme match** | The exact text `%Standard%`, used as the containment pattern for **Harbor tag**. |
| **Intimate theme match** | The exact text `%Intimate%`, used as the containment pattern for **Intimate label**. |
| **Unstaffed append text** | The exact text ` / Unstaffed`. |
| **Unstaffed marker** | The exact text `Unstaffed`. |
| **Unstaffed theme match** | The exact text `%Unstaffed%`, used as the containment pattern for **Unstaffed marker**. |
| **Veteran Spotlight append text** | The exact text ` / Veteran Spotlight`. |
| **Veteran Spotlight marker** | The exact text `Veteran Spotlight`. |
| **Veteran Spotlight theme match** | The exact text `%Veteran Spotlight%`, used as the containment pattern for **Veteran Spotlight marker**. |
| **Above Average Draw append text** | The exact text ` / Above Average Draw`. |
| **Above Average Draw marker** | The exact text `Above Average Draw`. |
| **Above Average Draw theme match** | The **Balcony-signal pattern**, used as the containment pattern for **Above Average Draw marker**. |
## 5. Processing specification
Run the passes below in the listed order. The order is part of the result because theme text is appended in this sequence, and later staffing labels use assignment state after the earlier changes.

1. At procedure start, set aside **Saved stadium-capacity average** and **Saved singer-age average**.

2. Apply the venue-size theme label. Every performance with a **performance's known stadium** and a current theme that fails **Premium theme match**, **Standard theme match**, and **Intimate theme match** ends with one added **Theme separator** followed by one label. Use **Premium label** when the stadium's capacity is at least **Large-capacity cutoff**. If that is not true, use **Harbor tag** when the capacity is at least **Small-capacity cutoff**. If neither cutoff is met, use **Intimate label**. The **Large-capacity cutoff** check takes priority over the **Small-capacity cutoff** check.

3. Delete only assignment links that satisfy every item below for the same assignment link:
   - it has an **Assignment's known performance**, an **Assignment's known stadium**, and an **Assignment's known singer**;
   - the **Assignment's known stadium**'s capacity is strictly below **Small-capacity cutoff**;
   - that same capacity is strictly below **Compact-capacity limit**;
   - that stadium's **Attendance-density value** is strictly below **Attendance-density limit**;
   - the **Assignment's known singer**'s age is at least **Veteran-age cutoff**.

   Assignment links missing any of those known matches are not deleted by this pass.

4. Do premium-capacity assignment work for every performance with a **performance's known stadium** whose capacity is at least **Large-capacity cutoff**.

   For one of those concerts, look for prime singers first. A singer is prime for it when the singer's age is at least **Veteran-age cutoff** reduced by **Greenroom span**, is strictly below **Veteran-age cutoff**, and no **performance assignment** for this same performance already names that same singer. Pick the prime singer with the smallest age. If there is still a tie, pick the smallest singer identity in ascending character order.

   If a prime singer is found, write that singer as the performance's assignment. If the performance has no **performance assignment**, create one for this performance and the chosen singer. If the performance already has a **performance assignment** with a different singer, change it to the chosen singer. If it already has the chosen singer, leave it unchanged.

   If no prime singer is found, look for fallback singers. A singer is fallback for the performance when the singer's age is strictly below **Veteran-age cutoff** reduced by **Greenroom span**, is strictly below **Saved singer-age average**, and no **performance assignment** for this same performance already names that same singer. Pick the fallback singer with the largest age. If there is still a tie, pick the smallest singer identity in ascending character order.

   If a fallback singer is found, use the same performance-keyed insert-or-change behavior used for a prime singer. If neither a prime singer nor a fallback singer is found, make no assignment change for that performance. A singer assigned to a different performance is still eligible; only the same singer already assigned to this same performance makes that singer ineligible for this performance.

5. Once deletion and all premium-capacity assignment work are complete, append **Unstaffed append text** to every performance's theme when the performance has no remaining **performance assignment** and the theme fails **Unstaffed theme match** for **Unstaffed marker**. Any **performance assignment** counts as staffing for that performance, even when its singer side has no matching singer.

6. Then compute **Current assigned-singer age average**.

7. Append **Veteran Spotlight append text** to each performance's theme when the performance has a **performance assignment** with an **Assignment's known singer**, that singer's age is at least **Veteran-age cutoff** and passes the average-age check, and the theme fails **Veteran Spotlight theme match** for **Veteran Spotlight marker**.

8. Finally, append **Above Average Draw append text** to each performance's theme when the performance has a **performance's known stadium**, that stadium's capacity is at least **Small-capacity cutoff**, that stadium's average attendance treated as a real value is at least **Stadium average-attendance mean**, and the theme fails **Balcony-signal pattern** for **Above Average Draw marker**.

## 6. Edge cases and error behaviour
- PostgreSQL's normal null rules apply to every comparison: when a comparison evaluates to null, it is not true for these filters.
- Average calculations ignore null input values. When there are no non-null inputs, the aggregate result is null before any fallback named in Section 4 is applied.
- The only averages with a fallback are **Saved stadium-capacity average** and **Saved singer-age average**. **Current assigned-singer age average** and **Stadium average-attendance mean** keep null; their dependent label passes then make no changes because the needed comparisons are not true.
- Text comparisons, including containment checks and singer-identity ordering, are case-sensitive under normal PostgreSQL behavior.
- A null theme is not changed by any append pass, including venue-size, unstaffed, veteran spotlight, and above-average draw.
- The deletion pass's **Attendance-density value** is not evaluated when the stadium capacity is **Zero value**. That condition is treated as not satisfied, so no division-by-zero error is raised for it.
- Singer selection has the prime and fallback tie-breaks stated in Section 5. There is no required processing order among different premium-capacity concerts; assignment to some other performance does not affect eligibility for the current one.
- There is no special exception handling. Any PostgreSQL runtime error not avoided by the rules above propagates to the caller, and transaction effects follow the caller's transaction context.