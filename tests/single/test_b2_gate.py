"""B2's clock gate: the ratio, the noise it sits in, and the test that survives it.

The numbers in these tests are measured, not invented.  Each one is a real sample sequence
from `perf.compare` against the built B2 tasks, which is what makes them worth asserting
on: the separation rule has to accept the degradations that are real and reject the ones
that only look real once two medians are divided.
"""

from __future__ import annotations

from procarena.common import perf


def _role(samples, ok=True):
    role = perf.Role(ok=ok)
    role.samples = list(samples)
    role.seconds = perf.statistics.median(samples) if samples else 0.0
    return role


def _comparison(**roles):
    return perf.Comparison(roles={name: _role(samples)
                                  for name, samples in roles.items()},
                           scale_rows=10000, repeats=len(next(iter(roles.values()))))


# --- spread ------------------------------------------------------------------------

def test_spread_is_one_procedures_own_repeat_to_repeat_noise():
    # postgres_b2_000's gold, as built: tight.
    assert round(_role([0.6545, 0.6522, 0.6316, 0.7518]).spread, 3) == 1.190
    # oracle_b2_002's gold, as built: one 0.35s draw among 2.3s runs.
    assert _role([2.2321, 2.2841, 2.6169, 0.3473]).spread > 7


def test_spread_of_a_single_sample_is_one_rather_than_an_error():
    assert _role([1.0]).spread == 1.0
    assert _role([]).spread == 1.0


# --- separation --------------------------------------------------------------------

def test_a_real_degradation_separates():
    """postgres_b2_000, measured: gold 0.63-0.75s, slow version 1.37-1.57s."""
    comparison = _comparison(gold=[0.6545, 0.6522, 0.6316, 0.7518],
                             slow=[1.3658, 1.39, 1.4044, 1.5715])
    assert comparison.separated("slow", "gold")
    assert not comparison.separated("gold", "slow")


def test_a_degradation_that_is_only_slower_on_average_does_not():
    """oracle_b2_002, measured: 1.12x by the ratio of medians, and interleaved.

    This is the task the whole rule exists for.  It cleared a 1.1x clock threshold and it
    was never measurably slower -- its slowest gold run (2.62s) is slower than the slow
    version's fastest (2.30s), so no single pair of runs demonstrates the difference.
    """
    comparison = _comparison(gold=[2.2321, 2.2841, 2.6169, 0.3473],
                             slow=[2.3029, 2.5527, 2.4999, 2.5942])
    assert perf.ratio(comparison["slow"].seconds, comparison["gold"].seconds) >= 1.1
    assert not comparison.separated("slow", "gold")


def test_one_procedure_against_itself_never_separates():
    """The negative control, from the measured noise runs: the same procedure twice.

    Whatever the clock says about two runs of one procedure, they must never be certified
    as different -- that is the false positive that would let a task be built on noise.
    Measured on PostgreSQL (4.5% apart) and on Oracle (87% apart, bimodal): neither
    separated, in either direction.
    """
    postgres = _comparison(a=[0.359, 0.45, 0.443, 0.428, 0.486],
                           b=[0.344, 0.409, 0.424, 0.458, 0.439])
    oracle = _comparison(a=[6.036, 3.083, 3.109, 5.988, 5.918],
                         b=[3.159, 3.101, 3.055, 5.972, 6.049])
    for comparison in (postgres, oracle):
        assert not comparison.separated("a", "b")
        assert not comparison.separated("b", "a")
    # ...and on Oracle the bare ratio of medians is off by 87% on that same data, which is
    # what a 1.1x threshold would have been deciding against.
    assert perf.ratio(oracle["a"].seconds, oracle["b"].seconds) > 1.8


def test_separation_needs_both_roles_measured():
    comparison = perf.Comparison(roles={"slow": _role([2.0, 2.1]),
                                        "gold": _role([], ok=False)})
    assert not comparison.separated("slow", "gold")
    assert not comparison.separated("slow", "absent")


def test_the_record_carries_the_spread_so_the_noise_is_readable():
    record = _role([1.0, 2.0]).as_record()
    assert record["spread"] == 2.0
    assert record["samples"] == [1.0, 2.0]
