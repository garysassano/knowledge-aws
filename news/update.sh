#!/usr/bin/env bash
# Filters raw AWS announcements from the provider-news archive using
# news/filters.yaml and merges matching rows into news/<topic>.md.
# Posts whose URL is already cited in topics/<topic>/ are inserted as ✅ with a
# note naming the file that documents them; unseen posts are inserted as 🆕.
#
#   news/update.sh <all|topic> [--archive <dir>] [--explain]
#
# Prints one tab-separated line per newly added 🆕 row:
#   <topic>\t<date>\t<title>\t<url>
set -euo pipefail

dir="$(cd "$(dirname "$0")" && pwd)"
root="$(cd "$dir/.." && pwd)"
filters_yaml="$dir/filters.yaml"

target="${1:?usage: update.sh <all|topic> [--archive <dir>] [--explain]}"
shift

archive="${PROVIDER_NEWS_ARCHIVE:-$root/../provider-news}"
explain=0
while [[ $# -gt 0 ]]; do
  case "$1" in
  --archive)
    archive="${2:?--archive requires a directory path}"
    shift 2
    ;;
  --explain)
    explain=1
    shift
    ;;
  *)
    echo "unknown option: $1" >&2
    exit 2
    ;;
  esac
done

if [[ ! -d "$archive/data" ]]; then
  echo "raw archive not found at $archive/data (pass --archive <dir> or set PROVIDER_NEWS_ARCHIVE)" >&2
  exit 1
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

yq -o json '.' "$filters_yaml" >"$tmp/filters.json"

update_topic() {
  local topic="$1"
  local file="$dir/$topic.md"
  local source topic_dir
  source="$(jq -r --arg t "$topic" '.[$t].source // empty' "$tmp/filters.json")"
  topic_dir="$(jq -r --arg t "$topic" '.[$t].topic_dir // empty' "$tmp/filters.json")"
  if [[ -z "$source" ]]; then
    echo "unknown topic in filters.yaml: $topic" >&2
    exit 2
  fi
  if [[ ! -d "$archive/data/$source" ]]; then
    echo "archive source directory missing: $archive/data/$source" >&2
    exit 1
  fi

  jq -c --slurpfile cfg "$tmp/filters.json" --arg t "$topic" '
    def norm_url:
      gsub(" "; "%20") | sub("^http://"; "https://") | sub("/+$"; "");
    ($cfg[0][$t]) as $c
    | ($c.service_tags // []) as $stags
    | (if ($c.service_title | length) > 0 then "(" + ($c.service_title | join("|")) + ")" else null end) as $st
    | (if ($c.topic_title | length) > 0 then "(" + ($c.topic_title | join("|")) + ")" else null end) as $tt
    | (if ($c.topic_body | length) > 0 then "(" + ($c.topic_body | join("|")) + ")" else null end) as $tb
    | (if ($c.title_exclude | length) > 0 then "(" + ($c.title_exclude | join("|")) + ")" else null end) as $te
    | (([.tags[]? | select(IN($stags[]))] | length > 0) or ($st != null and (.title | test($st; "i")))) as $m_svc
    | ($tt != null and (.title | test($tt; "i"))) as $m_tt
    | ($tb != null and ((.text // "") | test($tb; "i"))) as $m_tb
    | ($te != null and (.title | test($te; "i"))) as $excluded
    | select($m_svc and ($m_tt or $m_tb) and ($excluded | not))
    | {
        date,
        title,
        url: (.url | gsub(" "; "%20")),
        norm_url: (.url | norm_url),
        blog: ([.links[]? | select(test($c.blog_host_pattern; "i"))] | first // "" | gsub(" "; "%20")),
        reasons: (
          (if $m_tt then ["title"] else [] end)
          + (if $m_tb then ["body"] else [] end)
        )
      }
  ' "$archive/data/$source"/*.jsonl >"$tmp/matched-$topic.jsonl"

  if [[ "$explain" -eq 1 ]]; then
    jq -rs 'sort_by(.date) | reverse[] | "\(.date) | [\(.reasons | join(","))] | \(.title) | \(.url)"' "$tmp/matched-$topic.jsonl"
    return 0
  fi

  if [[ ! -f "$file" ]]; then
    echo "inbox file not found: $file" >&2
    exit 1
  fi

  # Collect URLs already documented in topics/<topic>/ so they auto-mark as ✅.
  : >"$tmp/doc-urls-$topic.tsv"
  if [[ -n "$topic_dir" && -d "$root/$topic_dir" ]]; then
    while IFS= read -r md; do
      rel="${md#"$root/$topic_dir/"}"
      rg -o --no-filename -r '$1' '\]\((https?://[^)\s]+)\)' "$md" | while IFS= read -r u; do
        printf '%s\t%s\n' "$u" "$rel"
      done
    done < <(find "$root/$topic_dir" -type f -name '*.md' | sort) >>"$tmp/doc-urls-$topic.tsv"
  fi

  jq -Rs '
    def norm_url: sub("^http://"; "https://") | sub("/+$"; "");
    split("\n") | map(select(. != "") | split("\t") | {key: (.[0] | norm_url), value: .[1]})
    | group_by(.key)
    | map({key: .[0].key, value: (map(.value) | unique | join(", "))})
    | from_entries
  ' "$tmp/doc-urls-$topic.tsv" >"$tmp/doc-map-$topic.json"

  local header
  header="$(awk '/^\| Date /{print NR; exit}' "$file")"
  if [[ -z "$header" ]]; then
    echo "no table header in $file" >&2
    exit 1
  fi

  head -n "$((header + 1))" "$file" >"$tmp/head-$topic.md"
  tail -n "+$((header + 2))" "$file" | { grep '^|' || true; } >"$tmp/rows-$topic.md"

  jq -rs --rawfile rows "$tmp/rows-$topic.md" --slurpfile docs "$tmp/doc-map-$topic.json" --arg topic "$topic" '
    def norm_url: sub("^http://"; "https://") | sub("/+$"; "");
    def cell: gsub("\\s+"; " ") | gsub("^ | $"; "") | gsub("\\|"; "\\|");
    def split_cols:
      gsub("\\\\\\|"; "\u0001")
      | sub("^\\|"; "") | sub("\\|$"; "")
      | split("|")
      | map(gsub("\u0001"; "\\|"));
    def first_url: [scan("\\]\\((https?://[^)\\s]+)\\)") | .[0]] | first // "";

    ($docs[0]) as $doc_map
    | (unique_by(.norm_url)) as $posts
    | ($posts | map({key: .norm_url, value: .}) | from_entries) as $post_map
    | ($rows | split("\n") | map(select(startswith("|")))) as $existing_lines
    | ($existing_lines | map(
        split_cols as $cols
        | ($cols[3] | first_url | norm_url) as $u
        | ($post_map[$u]) as $p
        | {
            norm_url: $u,
            line: (
              if ($p != null and $p.blog != "" and (($cols[4] | gsub("\\s+"; "")) == "")) then
                "| \($cols[0] | gsub("^ +| +$"; "")) | \($cols[1] | gsub("^ +| +$"; "")) | \($cols[2] | gsub("^ +| +$"; "")) | \($cols[3] | gsub("^ +| +$"; "")) | [Blog](\($p.blog)) | \($cols[5] | gsub("^ +| +$"; "")) |"
              else
                .
              end
            )
          }
      )) as $kept
    | ($kept | map(.norm_url) | map({key: ., value: true}) | from_entries) as $known
    | ($posts | map(select($known[.norm_url] | not)) | sort_by([.date, .url]) | reverse) as $added
    | {
        kept_lines: ($kept | map(.line)),
        new_lines: ($added | map(
          ($doc_map[.norm_url] // "") as $doc
          | (if $doc != "" then "✅" else "🆕" end) as $status
          | (if $doc != "" then "Documented in \($doc)" else "" end) as $note
          | "| \(.date) | \(.title | cell) | \($status) | [News](\(.url)) | \(if .blog == "" then "" else "[Blog](\(.blog))" end) | \($note) |"
        )),
        new_untriaged_tsv: ($added | map(select(($doc_map[.norm_url] // "") == "") | "\($topic)\t\(.date)\t\(.title | gsub("[\t\r\n]+"; " "))\t\(.url)"))
      }
  ' "$tmp/matched-$topic.jsonl" >"$tmp/result-$topic.json"

  jq -r '.new_lines[]' "$tmp/result-$topic.json" >"$tmp/new-$topic.md"
  jq -r '.kept_lines[]' "$tmp/result-$topic.json" >"$tmp/kept-$topic.md"

  cat "$tmp/new-$topic.md" "$tmp/kept-$topic.md" | LC_ALL=C sort -s -r -t '|' -k2,2 >"$tmp/table-$topic.md"
  cat "$tmp/head-$topic.md" "$tmp/table-$topic.md" >"$file"

  jq -r '.new_untriaged_tsv[]' "$tmp/result-$topic.json"
}

if [[ "$target" == "all" ]]; then
  while IFS= read -r t; do
    update_topic "$t"
  done < <(jq -r 'keys_unsorted[]' "$tmp/filters.json")
else
  update_topic "$target"
fi
