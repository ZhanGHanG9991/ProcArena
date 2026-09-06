"""What both construction stages need: the corpus, the provider, the database, the
gates that are pure text, and the run mechanics.

Nothing here knows which stage is calling it.  A module that would have to ask belongs in
`procarena.base` or `procarena.single` instead.
"""
