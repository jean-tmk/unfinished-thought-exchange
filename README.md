# Unfinished Thought Exchange

> A floral correspondence market for sentences that stopped halfway through.

**Live exhibit:** https://jean-tmk.github.io/unfinished-thought-exchange/

## What it is

This is a playful writing tool about incompleteness. Visitors do not need to finish a thought or make it profound; they can trade fragments, combine incompatible clauses, and notice how meaning changes when authorship becomes anonymous and temporary.

## What a visitor can do

1. Catch or withdraw a fragment currently passing through the exchange.
2. Deposit an unfinished sentence of your own.
3. Annotate, pair, or rearrange fragments in the composition area.
4. Print a temporary receipt or keep a small local collection.

## How it works

- Swift models fragments, exchange tickets, pairing rules, receipts, archives, and constellations.
- JavaScript implements the static browser port, drag interactions, sound, composition, and local state.
- CSS builds the dense floral visual system and responsive exchange desk.
- Additional language modules express alternate matching, routing, and archival strategies without changing the deployed frontend.

## Repository map

| Path | What it does |
|---|---|
| `.github/workflows/pages.yml` | GitHub Actions workflow that validates, builds, and/or deploys the exhibit. |
| `Package.swift` | Swift package and target declaration. |
| `Sources/Constellation.swift` | Domain, engine, tooling, or specification source in the repository’s polyglot architecture. |
| `Sources/ExchangeCore.swift` | Domain, engine, tooling, or specification source in the repository’s polyglot architecture. |
| `app.js` | The browser interaction runtime and top-level state coordinator. |
| `index.html` | The deployable HTML shell: metadata, accessible structure, controls, and script/style entry points. |
| `styles.css` | The primary responsive visual system. |
| `assets/` | 1 production illustration/icon files loaded by the live interface. |
| `polyglot/` | 9 isolated language-atlas files plus the majority registry and manifest; these never load in the visible frontend. |

## Languages and why they are here

Percentages below are calculated from the byte counts currently returned by GitHub Linguist. Tiny language-atlas modules are intentionally isolated from the production frontend.

| Language | GitHub | Role |
|---|---:|---|
| Swift | 59.6% | the majority exchange domain model |
| HTML | 19.4% | semantic trading-floor shell |
| Scala | 3.0% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |
| Erlang | 2.8% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |
| OCaml | 2.5% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |
| F# | 2.4% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |
| Nim | 2.2% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |
| Crystal | 2.1% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |
| Dart | 2.1% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |
| Zig | 2.1% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |
| Racket | 1.8% | an isolated language-atlas adapter used to broaden the comparative polyglot collection without changing the exhibit UI |

### About the language atlas

Where present, `polyglot/language-atlas.json` is the machine-readable index of the languages assigned to this repository. `polyglot/languages/` contains one small, independent signature module per assignment, and `polyglot/majority/` contains the larger registry that preserves the intended majority language. These files are documentation and comparative code specimens: the live site does not download or execute them.

## Local development

```bash
python3 -m http.server 8000
```

Then open `http://localhost:8000` unless the framework development server prints a different local address.

## Privacy and access

- No sign-in is required.
- No API key is required for the live exhibit.
- No visitor text is sent to an AI service.
- Any saved progress stays in local browser storage unless the README explicitly describes an optional external architecture.
- Sound begins only after a user gesture where browser autoplay rules require it.

## Deployment

The public version is a static GitHub Pages deployment. The workflow in `.github/workflows/` is the source of truth for its exact build and publish steps. The favicon is stored with the deployed app so browser tabs and bookmarks use the project’s own mark.
