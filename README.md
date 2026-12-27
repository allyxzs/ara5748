# Personal Digital Libraries Guide · ARA 5748

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5748/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5748/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Personal Digital Libraries Guide logo">

**Interactive personal digital libraries guide with educational guidance, myths and truths and FAQs.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Interactive personal digital libraries guide with educational guidance, myths and truths and FAQs. The demo is offline and deterministic: same input, same output, every time.

- Teach the first careful step, not the whole archive: beginners learn by finishing one box well, with the guide open beside the table.
- A personal digital library earns its shelf with metadata: author, year, where the file lives, and a reading note in your own words.
- Progress is information, not pressure: a slower archive week is data for the plan, and care with fragile originals comes before speed to the deadline.
- Everything stays on this device: export a local JSON backup you control; nothing about your archive, names, dates or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:57480> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Topics to learn (personal digital library shelves)** = `30.0`
- **Topics already covered** = `7.5`
- **Topics per week** = `1.0`
- **Weeks of study** = `10.0`

Outputs:

- **Topics left**: `22.5`
- **Needed per week**: `2.25`
- **Projected covered**: `17.5`
- **Progress so far (%)**: `25.0`

```console
$ ./bin/ara5748 demo
Personal Digital Libraries Guide
{"agent": "ara5748", "name": "Personal Digital Libraries Guide", "inputs": [30.0, 7.5, 1.0, 10.0], "result": [22.5, 2.25, 17.5, 25.0]}
$ ./bin/ara5748 calculate 30.0 7.5 1.0 10.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara5748","port":57480}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your archive, names and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device. Personal and family archives stay only on this device: names, dates, scans and notes are never uploaded. Share only what is yours to share, with consent from living people named. A personal digital library earns its shelf with metadata: author, year, where the file lives, and a reading note in your own words.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (57xx · Memory, Archives & Digital Preservation).
