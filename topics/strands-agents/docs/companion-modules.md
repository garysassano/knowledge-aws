# Companion Modules (`Box`, `Shell`, `Stash`, `Evals`)

Standalone open-source repositories under the `strands-agents` GitHub organization that solve specific operational jobs around an agent: OS-level policy sandboxing (`Box`), fast in-process shell execution (`Shell`), filesystem-mounted context and memory (`Stash`), and systematic evaluation (`Evals`). Each module can be adopted independently alongside Strands Core SDK, Strands Harness, or third-party coding agents and harnesses.

## Timeline

| Date       | Item                                               | AWS News                                                                                      | AWS Blog  | AWS Docs                                                            | Notes                                                                                                                                                             |
| ---------- | -------------------------------------------------- | --------------------------------------------------------------------------------------------- | --------- | ------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 2025-12-03 | Strands Evals initial release (`v0.1.0`, preview)  | [News](https://aws.amazon.com/about-aws/whats-new/2025/12/typescript-strands-agents-preview/) | Not found | [Docs](https://github.com/strands-agents/evals/releases/tag/v0.1.0) | Evaluation framework (`strands-agents-evals` on PyPI) for testing and benchmarking agent behavior; reached `v1.14.0` on 2026-12-16.                               |
| 2026-06-16 | Strands Shell initial release (`v0.1.0`)           | Not found                                                                                     | Not found | [Docs](https://github.com/strands-agents/shell/releases/tag/v0.1.0) | In-process Bourne-compatible shell (`strands-shell` / `@strands-agents/shell`) with 50+ commands and no fork/exec/syscalls; reached `v0.8.0` on 2026-12-18.       |
| 2026-10-07 | Strands Box initial release (`v0.1.0`, preview)    | Not found                                                                                     | Not found | [Docs](https://github.com/strands-agents/box/releases/tag/v0.1.0)   | Rust OS-isolated sandbox with default-deny Dogwood policies and credential injection on macOS (Apple silicon 15+) and Linux; reached `v0.4.1` on 2026-12-10.      |
| 2026-12-01 | Strands Stash initial release (`v0.1.0`)           | Not found                                                                                     | Not found | [Docs](https://github.com/strands-agents/stash/releases/tag/v0.1.0) | Mounts AgentCore Memory, Bedrock KBs, AWS Context, web search, and MCP servers as one directory of files to keep large results out of the context window.         |
| 2026-12-01 | Strands Box supported on Bedrock AgentCore Runtime | [News](https://aws.amazon.com/about-aws/whats-new/2026/12/agentcore-runtime-strands-box/)     | Not found | [Docs](https://strandsagents.com/box/)                              | Layered microVM + Box isolation on AgentCore Runtime; Dogwood decisions logged to CloudWatch Logs; AgentCore Gateway injects credentials from AgentCore Identity. |

## Non-News Sources

Releases for `box`, `shell`, `stash`, and `evals` are published in their respective GitHub repositories and tracked via `strands-box-releases`, `strands-shell-releases`, `strands-stash-releases`, and `strands-evals-releases` in `news/strands-agents.md`.

## Companion Modules Indicators

| Indicator                       | Meaning                                                                                                                                            |
| ------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------- |
| `strands-agents/box` + Dogwood  | Rust OS sandbox (`brew install --cask strands-agents/tap/box`) using the Dogwood policy language; wraps Strands, Claude Code, Codex, Kiro CLI, pi. |
| `strands-agents/box` + `credsd` | Pairs locally with AWS Credential Daemon (`credsd`) to inject scoped credentials without placing secrets in the sandboxed agent's environment.     |
| `strands-agents/shell`          | In-process Bourne-compatible shell (`grep`, `sed`, `jq`, `curl`, `find`, 50+ commands) with explicit host-file and URL-credential allowlists.      |
| `strands-agents/stash`          | Context-as-files workspace and memory manager plugins for Python and TypeScript; works in any agent harness.                                       |
| `strands-agents/evals`          | Evaluation SDK (`strands-agents-evals`) for offline and CI quality validation of agent trajectories and outputs.                                   |
| `strands-agents/agent-sop`      | Open-source natural-language Agent Standard Operating Procedures (SOPs) repository for structured multi-step agent workflows.                      |
