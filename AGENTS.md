# AGENTS.md

This repo is a source of truth that AI agents use to choose between overlapping AWS options. Accuracy matters more than coverage: a missing row is better than a wrong one.

## Layout

- `README.md`: index of all AWS topics and their announcement inboxes.
- `topics/<topic>/README.md`: curated decision tables (Approach Matrix, Current Feature Support, When To Use What), AWS Names, the category index, and Related But Not Core.
- `topics/<topic>/docs/<category>.md`: one file per base model, in this order: one-paragraph summary, `## Timeline`, an optional notice section for non-News sources, then one `## <Name> Indicators` table.
- `news/<topic>.md`: automated announcement inbox filtered daily from `garysassano/provider-news` via `news/filters.yaml` and `news/update.sh`.
- `news/check.sh`: validates `news/filters.yaml` and all `news/*.md` tables.
- `scripts/check-links.sh`: checks every markdown link in curated docs.

## Changing facts

- Every claim in `topics/` must come from an AWS source: documentation, What's New, an AWS blog, the pricing page, or an AWS-authored skill. If a cell is an inference, say so in the cell. If AWS sources disagree, record both and name them.
- Timeline rows in `topics/` use `| Date | Item | AWS News | AWS Blog | AWS Docs | Notes |`, sorted by date. The date is the What's New "Posted on" date in `YYYY-MM-DD`; use `YYYY-MM` only when no source gives the day.
- Write `Not found` in a link column only after searching for that source. When an AWS page has been retired, say so in Notes and give the source used for the date.
- A fact can appear in several tables (Approach Matrix, Current Feature Support, Category Timelines, a docs file). Update all of them together.
- A new base model gets its own docs file, a matrix column, an AWS Names row, and a Category Timelines row. A feature that depends on an existing model belongs in Related But Not Core.
- When documenting or ruling out an announcement from `news/<topic>.md`, update its status (`✅`, `👀`, or `➖`) in the same PR.
- Bump `Last updated` in `topics/<topic>/README.md` and run `scripts/check-links.sh`, `news/check.sh`, and `biome check .` before committing.

## Adding a new topic

1. Create `topics/<topic>/README.md` and `topics/<topic>/docs/` following the layout above, and add a row to the root `README.md`.
2. Add an entry for `<topic>` in `news/filters.yaml`, create the header file `news/<topic>.md`, exclude `!news/<topic>.md` in `biome.json`, and run `news/update.sh <topic>` against `../provider-news`.

## Style

Write one sentence or paragraph per line and never hard-wrap prose. Biome formats Markdown and YAML (`biome check --write .`), skipping only the generated inbox tables in `news/`.
