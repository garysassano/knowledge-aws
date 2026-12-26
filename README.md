# Knowledge: AWS

Agent-oriented reference notes for overlapping AWS architectural options and the announcements behind them, backed by daily announcement inboxes filtered from [garysassano/news-archive](https://github.com/garysassano/news-archive).

Maintenance rules for agents are in [AGENTS.md](AGENTS.md).

## Topics

| Topic                        | Curated Reference                                                               | Announcement Inbox                                                     | Scope                                                                                                                      |
| ---------------------------- | ------------------------------------------------------------------------------- | ---------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| EventBridge Cross-Account    | [topics/eventbridge-cross-account/](topics/eventbridge-cross-account/README.md) | [news/eventbridge-cross-account.md](news/eventbridge-cross-account.md) | EB Bus-to-Bus, EB Direct Targets, EB Shared Bus (`eventsv2`), and related cross-account / cross-region options             |
| CloudWatch Cross-Account     | [topics/cloudwatch-cross-account/](topics/cloudwatch-cross-account/README.md)   | [news/cloudwatch-cross-account.md](news/cloudwatch-cross-account.md)   | CW Console (legacy), CW OAM, CW Centralization, CW Omni, and related cross-account / cross-region options                  |
| OpenTelemetry & ADOT         | [topics/otel-adot/](topics/otel-adot/README.md)                                 | [news/otel-adot.md](news/otel-adot.md)                                 | ADOT vs. upstream OTel, CloudWatch Native OTLP (traces/metrics/logs/delivery), Application Signals, and OTel↔ADOT mappings |
| Bedrock AgentCore Runtime    | [topics/bedrock-agentcore-runtime/](topics/bedrock-agentcore-runtime/README.md) | [news/bedrock-agentcore-runtime.md](news/bedrock-agentcore-runtime.md) | Runtime V1 (MicroVM), Runtime V2 (MicroVM), Runtime Instances (EC2), and related AgentCore Runtime options                 |
| Strands Agents               | [topics/strands-agents/](topics/strands-agents/README.md)                       | [news/strands-agents.md](news/strands-agents.md)                       | Core SDK (Python/TypeScript/Rust), Strands Harness & CLI, and companion modules (Box, Shell, Stash, Evals)                 |
| Model Context Protocol (MCP) | [topics/mcp/](topics/mcp/README.md)                                             | [news/mcp.md](news/mcp.md)                                             | AWS Managed MCP Servers, open-source `awslabs/mcp` & proxy, and hosting custom MCP via AgentCore Gateway/Runtime           |

## How curated notes and announcement inboxes work together

- **`topics/<topic>/`** holds hand-curated, source-verified decision matrices, AWS name mappings, and per-model timelines (`| Date | Item | AWS News | AWS Blog | AWS Docs | Notes |`). Automation never modifies these files.
- **`news/<topic>.md`** holds every AWS What's New post matching `news/filters.yaml`, updated daily from `garysassano/news-archive`. Posts already cited in `topics/<topic>/` are automatically recognized as ✅; newly discovered posts land as 🆕 and post a comment on the rolling `AWS announcements triage` issue (labelled `tracking`).

See [news/README.md](news/README.md) for the triage workflow and status legend.
