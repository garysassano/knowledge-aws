# Strands Harness (`strands-harness`)

Higher-level, fully assembled agent package in `strands-agents/harness-sdk` that wraps the Core SDK behind `create_harness()` (Python and Rust preview) and `createHarness()` (TypeScript), paired with the `@strands-agents/cli` terminal tool. Choose Strands Harness as the default starting point when you want benchmarked defaults for model selection, tools, memory, sessions, and context management without wiring every Core SDK primitive manually.

## Timeline

| Date       | Item                                                           | AWS News  | AWS Blog  | AWS Docs                                                                                 | Notes                                                                                                                                            |
| ---------- | -------------------------------------------------------------- | --------- | --------- | ---------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| 2026-09-21 | Initial Strands Harness Python, TypeScript, and CLI (`v0.1.0`) | Not found | Not found | [Docs](https://github.com/strands-agents/harness-sdk/releases/tag/harness-python/v0.1.0) | Released `harness-python/v0.1.0`, `harness-typescript/v0.1.0`, and `harness-cli/v0.1.0` in `strands-agents/harness-sdk`.                         |
| 2026-12-01 | Rust Harness developer preview (`harness-rust/v0.1.0`)         | Not found | Not found | [Docs](https://github.com/strands-agents/harness-sdk/releases/tag/harness-rust/v0.1.0)   | Initial developer preview of the Rust harness (`strands-harness` crate on crates.io) alongside the Rust Core SDK.                                |
| 2026-12-15 | Strands Harness Python and TypeScript `v0.8.0`                 | Not found | Not found | [Docs](https://github.com/strands-agents/harness-sdk/releases/tag/harness-python/v0.8.0) | Latest Python (`harness-python/v0.8.0`) and TypeScript (`harness-typescript/v0.8.0`) harness releases; CLI at `harness-cli/v0.7.2` (2026-12-23). |

## Non-News Sources

Strands Harness packages release via GitHub Releases in [`strands-agents/harness-sdk`](https://github.com/strands-agents/harness-sdk) under `harness-python/v*`, `harness-typescript/v*`, `harness-rust/v*`, and `harness-cli/v*`, and are documented on [strandsagents.com](https://strandsagents.com/docs/user-guide/harness/).

## Strands Harness Indicators

| Indicator                       | Meaning                                                                                                                  |
| ------------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| `strands-harness` (PyPI)        | Python Strands Harness (`harness-py/`); entry point `from strands_harness import create_harness`.                        |
| `@strands-agents/harness` (npm) | TypeScript Strands Harness (`harness-ts/`); entry point `createHarness()`.                                               |
| `strands-harness` (crates.io)   | Rust Strands Harness (`harness-rs/`); developer preview (`harness-rust/v0.1.0`).                                         |
| `@strands-agents/cli` (npm)     | `strands` CLI (`strands-cli/`) for prototyping and chatting with a harness agent from the terminal.                      |
| Benchmarked defaults            | Pre-wired model, tools, memory, sessions, and context management designed to move from terminal prototype to production. |
