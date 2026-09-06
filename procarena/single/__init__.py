"""Single-turn task construction: docs/single-turn-task-build-design.md.

T0 applicability, T1 material build, T2 identity check, T3 prompt reduction -- one recipe
per sub-scenario, in `recipes/`.  The gold and the call suite pass through untouched, so a
single-turn task is graded by exactly the EX the base task was built for.
"""
