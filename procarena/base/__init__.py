"""Base-task construction: docs/base-task-build-design.md.

S1 enhances the gold, S2 writes the well-rounded prompt, S3 gates it for information
loss, S4 regenerates the call suite.  Out comes a base task, which is what
`procarena.single` consumes.
"""
