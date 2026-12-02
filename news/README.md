# Announcement inboxes

Each topic in `topics/` has an automated announcement inbox here, filtered daily from [garysassano/provider-news](https://github.com/garysassano/provider-news) using [filters.yaml](filters.yaml):

- [EventBridge Cross-Account](eventbridge-cross-account.md)
- [CloudWatch Cross-Account](cloudwatch-cross-account.md)
- [OpenTelemetry & ADOT](otel-adot.md)

## How they stay current

The [news workflow](../.github/workflows/news.yml) checks out `garysassano/provider-news` with `fetch-depth: 1`, runs [update.sh](update.sh), validates the tables with [check.sh](check.sh), and commits changes via `createCommitOnBranch`.

When a newly matched announcement's URL is already cited anywhere under `topics/<topic>/`, `update.sh` inserts it as ✅ with a pointer to the file that documents it.
Otherwise it lands at the top of the table as 🆕 and posts a comment on the rolling `AWS announcements triage` issue (labelled `tracking`) so it gets noticed.
Existing rows keep their title, status and notes; an empty AWS Blog cell is filled automatically if the archive links a matching blog post.

Pass `--explain` to `update.sh` locally to see which posts match a topic's filter without editing any Markdown file.

## Status

| Status | Meaning                                                 |
| ------ | ------------------------------------------------------- |
| 🆕     | Not looked at yet                                       |
| 👀     | Watching (preview or pending docs; revisit at GA)       |
| ⬜     | Relevant; needs to be integrated into `topics/<topic>/` |
| ✅     | Documented in `topics/<topic>/`                         |
| ➖     | Does not affect this topic                              |
