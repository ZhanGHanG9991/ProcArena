"""The model registry: one alias per model, resolved from .env.

A stage names a model and nothing else.  `--model ds-pro`, `--solver-model solver-pro`,
`PROCARENA_SIMULATOR_MODEL=ds-flash` -- the endpoint, the key, the vendor's own model id and
the protocol quirks all live here, keyed by that alias, so no caller has to carry a URL.

The registry is read from environment variables so that adding a model is an .env edit
rather than a code change:

    PROCARENA_MODEL_<ALIAS>="<route> | <model_id> | <key_env> [| opt=value, opt=value]"

`<ALIAS>` is the name a stage uses, upper-cased with `-` written as `_`; lookup normalises
both ways, so `PROCARENA_MODEL_DS_PRO` is reachable as `ds-pro`, `ds_pro` or `DS_PRO`.
`<key_env>` names the variable holding the key -- never the key itself, so a registry line
is safe to paste into a bug report.

Three things about the routes are load-bearing and were measured, not assumed:

* **A path-routed gateway routes on the URL path and ignores the body's `model`.**
  Posting to one deployment while naming another in the body answers from the *path's*
  model and says so in the response.  A single base_url with the model varied per call
  would therefore run a whole pipeline on one model while the ledger recorded two, so
  this route builds the deployment into the base_url per alias and two aliases on it are
  two HTTP clients by construction.
* **That same gateway still needs `model` in the body.**  Omitting it drops the request
  into a different validation path with its own parameter rules, so the client always
  sends it -- which is what the OpenAI SDK does natively anyway.
* **Keys can be per-resource rather than per-route.**  One key may open some deployment
  ids and 403 on others, which is why the key is named per alias, not per route.

Which gateway each route points at, and what each key opens, is deployment: it lives in
`.env` next to the keys, never here.
"""

from __future__ import annotations

import os
from dataclasses import dataclass

# A route supplies the *path shape* and the wire protocol.  It deliberately does NOT
# supply a host: a gateway's address is deployment, not design.  It differs per
# organisation and per machine, and compiling one in would put a private hostname into a
# file that gets committed and shared.  Each route reads its root from the environment
# instead -- `PROCARENA_ROUTE_PATH_GATEWAY`, `PROCARENA_ROUTE_ARK` -- which lives in `.env` and is
# gitignored, or from a registry line's own `base_url=`.
#
# `{model}` in a suffix is the alias's model_id.  That part *is* design: it is how
# A path gateway's per-deployment path is built, and getting it wrong silently answers from the
# wrong model (see the note at the top of this file).
ROUTE_SUFFIX = {
    "path_gateway": "/openai/deployments/{model}",
    "ark": "",
    "deepseek": "",
    "openai": "",
    "anthropic": "",
}

# The only compiled-in endpoint, and only because it is the vendor's own public one, named
# by the design and already in the tree before this registry existed.
ROUTE_DEFAULT = {"deepseek": "https://api.deepseek.com"}

# Which protocol each route speaks.  Only these two exist; a new vendor is a new route
# name pointing at one of them.
ROUTE_PROTOCOL = {
    "path_gateway": "openai",
    "ark": "openai",
    "deepseek": "openai",
    "openai": "openai",
    "anthropic": "anthropic",
}

PREFIX = "PROCARENA_MODEL_"

# Where each route's root comes from: PROCARENA_ROUTE_PATH_GATEWAY, PROCARENA_ROUTE_ARK, ...
ROUTE_OVERRIDE = "PROCARENA_ROUTE_"


def root_env(route: str) -> str:
    """The variable that supplies this route's endpoint root."""
    return f"{ROUTE_OVERRIDE}{route.upper()}"


class RegistryError(SystemExit):
    """A registry line is malformed, or names a key variable that is not set."""


@dataclass(frozen=True)
class ModelSpec:
    """Everything needed to call one model, resolved from one registry line."""

    alias: str
    route: str
    model_id: str
    base_url: str
    key_env: str
    api_key: str
    # Optional per-model overrides.  `max_tokens` caps the run's budget for models whose
    # ceiling is lower than the pipeline default; None means "use the run's setting".
    max_tokens: int | None = None
    # Top-level body fields a particular endpoint rejects.
    strip: tuple = ()
    # Anthropic extended thinking, in tokens.  0 leaves the field off entirely.
    thinking_budget: int = 0
    # USD per million tokens, (input, output).  Absent means the run report cannot price
    # this model and will say so rather than quietly reporting zero.
    price: tuple | None = None
    notes: str = ""

    @property
    def protocol(self) -> str:
        return ROUTE_PROTOCOL.get(self.route, "openai")

    @property
    def endpoint_key(self) -> tuple:
        """Two aliases sharing this pair share one HTTP client."""
        return (self.base_url, self.api_key)


def normalize(name: str) -> str:
    """`DS_PRO`, `ds_pro` and `ds-pro` are one alias; vendor ids pass through unchanged."""
    return name.strip().lower().replace("_", "-")


def _parse_options(text: str, alias: str) -> dict:
    options: dict = {}
    for item in text.split(","):
        item = item.strip()
        if not item:
            continue
        key, sep, value = item.partition("=")
        if not sep:
            raise RegistryError(
                f"{PREFIX}{alias}: option {item!r} is not `name=value`")
        options[key.strip()] = value.strip()
    return options


def _spec_from(alias: str, line: str) -> ModelSpec:
    parts = [piece.strip() for piece in line.split("|")]
    if len(parts) < 3:
        raise RegistryError(
            f"{PREFIX}{alias}: expected `route | model_id | key_env [| options]`, "
            f"got {line!r}")
    route, model_id, key_env = parts[0], parts[1], parts[2]
    options = _parse_options(parts[3], alias) if len(parts) > 3 else {}
    if route not in ROUTE_SUFFIX:
        raise RegistryError(
            f"{PREFIX}{alias}: unknown route {route!r}; "
            f"known routes are {', '.join(sorted(ROUTE_SUFFIX))}")

    # A line's own `base_url=` is taken whole; otherwise the route's root comes from the
    # environment and the route appends its path shape.
    explicit = options.pop("base_url", "").strip()
    if explicit:
        base_url = explicit
    else:
        root = (os.environ.get(root_env(route), "").strip()
                or ROUTE_DEFAULT.get(route, ""))
        if not root:
            raise RegistryError(
                f"{PREFIX}{alias}: route {route!r} has no endpoint. Set "
                f"{root_env(route)} in .env to the gateway root, or give this line its "
                f"own `base_url=...`.")
        base_url = root.rstrip("/") + ROUTE_SUFFIX[route]
    base_url = base_url.replace("{model}", model_id)

    api_key = os.environ.get(key_env, "").strip()
    price = None
    if "price_in" in options or "price_out" in options:
        price = (float(options.pop("price_in", 0.0)), float(options.pop("price_out", 0.0)))
    # A variable name cannot hold a dot, so a line may expose a friendlier alias. The
    # name derived from the variable keeps working too.
    spec = ModelSpec(
        alias=normalize(options.pop("alias", "") or alias),
        route=route,
        model_id=model_id,
        base_url=base_url.rstrip("/"),
        key_env=key_env,
        api_key=api_key,
        max_tokens=int(options.pop("max_tokens")) if "max_tokens" in options else None,
        strip=tuple(part for part in options.pop("strip", "").split("+") if part),
        thinking_budget=int(options.pop("thinking_budget", 0) or 0),
        price=price,
        notes=options.pop("note", ""),
    )
    if options:
        raise RegistryError(
            f"{PREFIX}{alias}: unknown option(s) {', '.join(sorted(options))}")
    return spec


_CACHE: dict = {}


def registry(refresh: bool = False) -> dict:
    """Every alias declared in the environment, keyed by its normalised name."""
    if _CACHE and not refresh:
        return _CACHE
    _CACHE.clear()
    for name, value in os.environ.items():
        if not name.startswith(PREFIX) or not value.strip():
            continue
        declared = name[len(PREFIX):]
        spec = _spec_from(declared, value)
        _CACHE[spec.alias] = spec
        # The variable's own name stays a working alias even when the line renamed it,
        # so both the environment-safe name and the public alias resolve.
        _CACHE.setdefault(normalize(declared), spec)
    return _CACHE


def resolve(name: str):
    """The spec for `name`, or None when nothing in the registry claims it.

    Returning None rather than raising is deliberate: an unregistered name is still a
    valid vendor model id against whatever endpoint the run is configured with, which is
    what every pre-registry command line did.
    """
    if not name:
        return None
    table = registry()
    found = table.get(normalize(name))
    if found:
        return found
    # A vendor id, spelled out.  Unambiguous only when exactly one alias carries it.
    matches = [spec for spec in table.values() if spec.model_id == name.strip()]
    return matches[0] if len(matches) == 1 else None


def aliases() -> list:
    """The canonical alias per model, for showing a human what is on offer.

    `registry()` holds each spec under two keys -- the name its line declared and the one
    derived from the variable -- so listing its keys shows every model twice.
    """
    return sorted({spec.alias for spec in registry().values()})


def require(name: str) -> ModelSpec:
    """`resolve`, but a miss is fatal and lists what was on offer."""
    spec = resolve(name)
    if spec is None:
        known = ", ".join(aliases()) or "(registry is empty)"
        raise RegistryError(
            f"unknown model {name!r}. Registered aliases: {known}\n"
            f"Declare it in .env as {PREFIX}<ALIAS>=\"route | model_id | key_env\".")
    return spec


def secrets() -> tuple:
    """Every key the registry can reach, for redacting them out of error text."""
    return tuple({spec.api_key for spec in registry().values() if spec.api_key})


def describe() -> list:
    """One row per alias for `procarena models`, ordered by route then alias."""
    rows = []
    # A spec is reachable under both its declared and its derived name; list it once.
    unique = {spec.alias: spec for spec in registry().values()}
    for spec in sorted(unique.values(), key=lambda item: (item.route, item.alias)):
        rows.append({
            "alias": spec.alias,
            "route": spec.route,
            "protocol": spec.protocol,
            "model_id": spec.model_id,
            "key_env": spec.key_env,
            "key": "set" if spec.api_key else "MISSING",
            "max_tokens": spec.max_tokens or "",
            "priced": "yes" if spec.price else "no",
            "notes": spec.notes,
        })
    return rows
