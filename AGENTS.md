# Agent Instructions

Meeseeks is an Elixir library for parsing and extracting data from HTML and XML with CSS or XPath selectors. Parsing is done by a Rust NIF in [Meeseeks_Html5ever](https://github.com/mischov/meeseeks_html5ever), so parser changes usually belong there.

- `lib/meeseeks.ex` has the main API and much of the documentation
- `lib/meeseeks/` has documents, extractors, selectors, and the CSS and XPath parsers
- `src/` has the leex and yecc sources; edit the `.xrl` and `.yrl` files, not the generated `.erl` files
- `guides/` has guides that are published with the docs

Follow [CONTRIBUTING.md](CONTRIBUTING.md) for branch names, commit messages, tests, and pull requests.

## Setup

1. Install [mise](https://mise.jdx.dev)
2. Run `mise install` to get the Erlang and Elixir versions in `mise.toml`
3. Run `mix deps.get`

You do not need Rust, because Meeseeks_Html5ever downloads a precompiled NIF.

## Checks

Run these before committing:

```sh
mix test
mix format --check-formatted
```

Many examples in the docs are doctests, so update them when behavior changes.

## Compatibility

Support the same Elixir and Erlang/OTP versions as Meeseeks_Html5ever, which follows [Rustler](https://github.com/rusterlium/rustler#supported-otp-and-elixir-versions). When these change, update the CI matrix, `README.md`, and `CHANGELOG.md` together. Dropping support for a version needs a new minor version.

## Releases

Only release, tag, or publish to Hex when a maintainer asks.
