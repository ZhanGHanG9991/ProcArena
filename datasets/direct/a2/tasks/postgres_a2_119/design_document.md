Build a PostgreSQL PL/pgSQL procedure for concert theme and staffing maintenance.

create procedure sp(arg1 integer, arg2 integer, arg3 integer)

arg1 is the large-capacity cutoff for premium venues, arg2 is the small-capacity cutoff for standard/intimate venues and draw rules, and arg3 is the age where a singer counts as a veteran.

At the start, capture the average stadium capacity and average singer age, using 0 if either average is absent. Use ` / ` as the theme separator. The venue-size labels are `Premium`, `Standard`, and `Intimate`; only add one when the concert has a known stadium and its theme does not already contain any of those labels. Capacity at least arg1 is `Premium`, otherwise capacity at least arg2 is `Standard`, otherwise it is `Intimate`.

Then remove veteran assignment links at very small, low-density venues: the assignment must have a known concert, stadium, and singer; the stadium capacity must be below arg2 and below half of the saved average stadium capacity; the stadium must have nonzero capacity with average attendance divided by capacity below 0.5; and the singer age must be at least arg3.

For each concert in a known stadium with capacity at least arg1, try to staff it with an eligible singer not already assigned to that same concert. Prefer a prime singer: age at least arg3 - 15 and below arg3, choosing the youngest and then the smallest singer identity in ascending character order. If none exists, use a fallback singer: age below arg3 - 15 and below the saved average singer age, choosing the oldest and then the smallest singer identity. Insert an assignment if the concert has none, otherwise change the concert's assignment to the chosen singer. A singer assigned to another concert is still eligible.

After those staffing changes, append ` / Unstaffed` to concerts with no remaining assignment link and no existing `Unstaffed` marker. Any assignment link counts as staffing even if its singer side no longer matches a singer.

Next, compute the current average age of assigned singers from the remaining assignment links that match singers. Append ` / Veteran Spotlight` to concerts that have an assigned known singer whose age is at least arg3 and at least that current assigned-singer average, unless the theme already contains `Veteran Spotlight`.

Finally, compute the mean stadium average attendance and append ` / Above Average Draw` to concerts whose known stadium has capacity at least arg2 and average attendance at least that mean, unless the theme already contains `Above Average Draw`.