"""Multi-turn task construction (docs/multi-turn-task-build-design.md).

Single-turn factors by sub-scenario, because carving a template and mutating a procedure
share nothing.  This stage factors the other way: there are exactly three operators --
jargon injection, information masking, contradiction injection -- and nine surfaces to
apply them to, so the operators are shared code and a sub-scenario is a `profiles/` entry
describing its surface.
"""
