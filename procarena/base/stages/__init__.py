"""The four stages of design 1, in the order they run.

Each stage is a `run(...)` function returning a result dataclass with an `ok` flag and,
when it is not ok, the design-8 status the record drops with.  No stage raises for an
outcome the design has a status for; exceptions are reserved for the provider and the
database genuinely failing.
"""
