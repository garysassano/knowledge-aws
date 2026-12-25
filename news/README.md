# Announcement inboxes

Each topic in `topics/` has an automated announcement inbox here, filtered daily from [garysassano/news-archive](https://github.com/garysassano/news-archive) using [filters.yaml](filters.yaml):

- [EventBridge Cross-Account](eventbridge-cross-account.md)
- [CloudWatch Cross-Account](cloudwatch-cross-account.md)
- [OpenTelemetry & ADOT](otel-adot.md)
- [Bedrock AgentCore Runtime](bedrock-agentcore-runtime.md)
- [Strands Agents](strands-agents.md)
- [Model Context Protocol (MCP)](mcp.md)

## How they stay current

The [news workflow](../.github/workflows/news.yml) calls the shared inbox workflow from `garysassano/news-archive` ([inbox/](https://github.com/garysassano/news-archive/tree/main/inbox)), which filters the archive through `filters.yaml`, validates the tables and commits the change through `createCommitOnBranch`.

When a newly matched announcement's URL is already cited anywhere under `topics/<topic>/`, it is added as ✅ with a note naming the file that documents it.
Otherwise it lands at the top of the table as 🆕 and posts a comment on the rolling `AWS announcements triage` issue (labelled `tracking`) so it gets noticed.
Existing rows keep their title, status and notes; an empty AWS Blog cell is filled automatically if the archive links a matching blog post.

With `garysassano/news-archive` checked out next to this repository, run `../news-archive/inbox/update.sh --news-dir news` to update the inboxes locally, add `--explain <topic>` to see which posts match a filter without editing anything, and run `../news-archive/inbox/check.sh --news-dir news` to validate the tables.

## Status

| Status | Meaning                                                 |
| ------ | ------------------------------------------------------- |
| 🆕     | Not looked at yet                                       |
| 👀     | Watching (preview or pending docs; revisit at GA)       |
| ⬜     | Relevant; needs to be integrated into `topics/<topic>/` |
| ✅     | Documented in `topics/<topic>/`                         |
| ➖     | Does not affect this topic                              |
