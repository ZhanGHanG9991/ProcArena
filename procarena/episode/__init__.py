"""The episode: a solver, a user simulator, a selector and nine tools.

Design: docs/user-simulator-and-toolkit-design.md.  This package *runs* built multi-turn
tasks; it does not build anything and does not score anything.  What it produces is a
transcript and a per-entry record of which oracle entries the solver recovered, which is
what the deferred scoring design (benchmark-design 7) will be computed from.
"""
