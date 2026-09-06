"""Where a contradiction's second statement goes -- the locators the profiles compose."""

from __future__ import annotations

import re

from ...single.carve import Span


def end_of_surface(name: str):
    return lambda surfaces, units, unit: len(surfaces[name].text)


def after_first_line(name: str):
    """The position just after line one -- B1's summary line sits there."""
    def locate(surfaces, units, unit):
        text = surfaces[name].text
        stop = text.find("\n")
        return len(text) if stop == -1 else stop + 1
    return locate


def end_of_section(name: str, pattern: str):
    """The end of the named section: the start of the next heading at the same level."""
    heading = re.compile(pattern, re.M)
    def locate(surfaces, units, unit):
        text = surfaces[name].text
        match = heading.search(text)
        if not match:
            return None
        following = re.compile(r"^#{1,3} ", re.M).search(text, match.end())
        return following.start() if following else len(text)
    return locate


def end_of_editable(name: str):
    """The end of the surface's last editable region.

    For a file that is the end of the file; for a prompt it is the end of the prompt
    *body*, just before the submission instruction, which is frozen.  This is the site a
    locator falls back to, and it is always legal by construction -- unlike `len(text)`,
    which on a prompt sits inside a frozen span.
    """
    def locate(surfaces, units, unit):
        surface = surfaces[name]
        return surface.editable[-1].end if surface.editable else None
    return locate


def after_line_matching(name: str, pattern: str):
    """Just after the first line matching `pattern`, else the end of the editable body.

    A5's "Additional requirements:" block and C2's "treat the source as authoritative"
    sentence are written by T3 and are not mandated, so they are present in some tasks and
    not in others.  Rather than mandate a section the single-turn task did not have --
    which would change the pair, and design 2.1 forbids that -- the locator prefers the
    landmark and settles for the end of the prompt body, which is the same place in the
    document's argument: after everything the specification says, before the sign-off.
    """
    line = re.compile(pattern, re.M | re.I)
    fallback = end_of_editable(name)
    def locate(surfaces, units, unit):
        surface = surfaces[name]
        match = line.search(surface.text)
        if not match:
            return fallback(surfaces, units, unit)
        stop = surface.text.find("\n", match.end())
        position = len(surface.text) if stop == -1 else stop + 1
        if any(span.start <= position <= span.end for span in surface.editable):
            return position
        return fallback(surfaces, units, unit)
    return locate


def the_unit_itself(_name: str = ""):
    """`replace` mode: the contradiction rewrites the passage that states the fact."""
    return lambda surfaces, units, unit: unit.span


def span_matching(name: str, pattern: str):
    """`replace` mode over a fixed landmark -- B4's `-- TODO:` comment."""
    expression = re.compile(pattern, re.S)
    def locate(surfaces, units, unit):
        match = expression.search(surfaces[name].text)
        return Span(*match.span(), "site") if match else None
    return locate


def before_line_matching(name: str, pattern: str, fallback=None):
    """Just before the first line matching `pattern`, else `fallback` (default: the end
    of the editable body).

    A1's prompt ends with a mechanical footer -- the signature and the output format --
    and a closing note belongs before it, at the end of the requirement proper, not after
    the sentence that says what to return.
    """
    line = re.compile(pattern, re.M | re.I)
    fallback = fallback or end_of_editable(name)
    def locate(surfaces, units, unit):
        surface = surfaces[name]
        match = line.search(surface.text)
        if not match:
            return fallback(surfaces, units, unit)
        position = match.start()
        if any(span.start <= position <= span.end for span in surface.editable):
            return position
        return fallback(surfaces, units, unit)
    return locate


def first_of(*locators):
    """The first locator that finds its landmark; each must return None when it does not."""
    def locate(surfaces, units, unit):
        for locator in locators:
            position = locator(surfaces, units, unit)
            if position is not None:
                return position
        return None
    return locate
