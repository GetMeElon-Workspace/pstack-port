#!/usr/bin/env bash
# Apply only the upstream delta, never replace Dstack's tree or manifest.
# Usage: scripts/sync-upstream.sh [--matt] [branch|tag|sha]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT
SRC="$WORKDIR/upstream"

stage_pstack() (
  ROOT="$1"
  PSTACK="$SRC/pstack"
  TEAMKIT="$SRC/cursor-team-kit/skills"

  [ -d "$PSTACK/skills" ]
  mkdir -p "$ROOT/skills" "$ROOT/agents" "$ROOT/docs/benny" "$ROOT/assets"

  # pstack skills
  while IFS= read -r -d '' skill; do
    case "${skill##*/}" in
      statechart) continue ;;
    esac
    cp -R "$skill" "$ROOT/skills/"
  done < <(find "$PSTACK/skills" -mindepth 1 -maxdepth 1 -print0)

  # benny automation skills land as skills/benny-<name>
  for d in "$PSTACK/automations/benny/skills"/*/; do
    [ -d "$d" ] || continue
    cp -R "$d" "$ROOT/skills/benny-$(basename "$d")"
  done

  # benny automation docs land under docs/benny/
  cp "$PSTACK/automations/benny/README.md" "$ROOT/docs/benny/README.md"
  cp "$PSTACK/automations/benny/FOR_AGENTS.md" "$ROOT/docs/benny/FOR_AGENTS.md"
  cp -R "$PSTACK/automations/benny/templates" "$ROOT/docs/benny/templates"

  # vendored cursor-team-kit skills
  for s in deslop control-cli control-ui; do
    cp -R "$TEAMKIT/$s" "$ROOT/skills/$s"
  done

  # agents, docs, license, upstream readme (kept for reference; the repo-root
  # README.md is ours and is never overwritten), assets
  cp "$PSTACK/agents/"*.md "$ROOT/agents/"
  cp -R "$PSTACK/docs/." "$ROOT/docs/"
  cp "$PSTACK/LICENSE" "$ROOT/LICENSE"
  cp "$PSTACK/README.md" "$ROOT/docs/upstream-README.md"
  cp -R "$PSTACK/assets/." "$ROOT/assets/"

  # Drop `disable-model-invocation: true` frontmatter lines: Devin treats
  # the flag as fully uninvocable. Anchored to a whole-line match so prose
  # mentions (e.g. automate-me's guidance bullet) are untouched.
  find "$ROOT/skills" -name SKILL.md -print0 | while IFS= read -r -d '' f; do
    sed -E -i.syncbak '/^disable-model-invocation:[[:space:]]*true[[:space:]]*$/d' "$f"
  done
  find "$ROOT/skills" -name '*.syncbak' -delete

  # Frontmatter name normalizations: file|upstream name|devin name.
  # Devin requires the frontmatter name to equal the skill directory (or, for
  # flat agents, the filename minus .md).
  NAME_TABLE="
skills/poteto-mode/SKILL.md|Poteto Mode|poteto-mode
skills/make-bot-ui/SKILL.md|Make Bot UI|make-bot-ui
skills/benny-setup-benny/SKILL.md|setup-benny|benny-setup-benny
skills/benny-triage-issue-reports/SKILL.md|triage-issue-reports|benny-triage-issue-reports
skills/benny-reproduce-and-fix-issues/SKILL.md|reproduce-and-fix-issues|benny-reproduce-and-fix-issues
agents/comment-sicko.md|Comment Sicko|comment-sicko
"
  echo "$NAME_TABLE" | while IFS='|' read -r path old new; do
    [ -n "$path" ] || continue
    f="$ROOT/$path"
    if [ ! -f "$f" ]; then
      echo "warn: expected file missing: $path (upstream may have moved it)"
      continue
    fi
    if grep -qE "^name:[[:space:]]*$old[[:space:]]*$" "$f"; then
      sed -E -i.syncbak "s/^name:[[:space:]]*$old[[:space:]]*\$/name: $new/" "$f"
      rm -f "$f.syncbak"
    elif ! grep -qE "^name:[[:space:]]*$new[[:space:]]*$" "$f"; then
      echo "warn: $path has neither name '$old' nor '$new'; check its frontmatter"
    fi
  done

  for p in "$PSTACK"/*; do
    case "${p##*/}" in
      LICENSE|README.md|agents|assets|automations|docs|skills|.gitignore|plugin.json) ;;
      *) echo "warn: unmapped upstream path: pstack/${p##*/}" ;;
    esac
  done
)

stage_matt() {
  python3 - "$SRC" "$1" <<'PY'
import json, shutil, sys
from pathlib import Path

src, dest = map(Path, sys.argv[1:])
manifest = json.loads((src / ".claude-plugin/plugin.json").read_text())
aliases = {"tdd": "feature-tdd", "teach": "teach-course"}
for path in manifest["skills"]:
    skill = Path(path)
    if skill.name == ".." or skill.parent not in (Path("skills/engineering"), Path("skills/productivity")):
        sys.exit(f"Unexpected skill path: {path}")
    name = aliases.get(skill.name, skill.name)
    target = dest / "skills" / name
    shutil.copytree(src / skill, target, ignore=shutil.ignore_patterns("agents"))
    md = target / "SKILL.md"
    _, header, text = md.read_text().split("---\n", 2)
    header = header.replace(f"name: {skill.name}\n", f"name: {name}\n", 1)
    if "disable-model-invocation: true\n" in header:
        description = next(line.split(": ", 1)[1] for line in header.splitlines() if line.startswith("description: "))
        if description.startswith('"'):
            description = json.loads(description)
        header = f"name: {name}\ndescription: {json.dumps('Only on explicit request. ' + description)}\n"
        text = "\nStart only when the user explicitly requests this workflow. Otherwise, suggest it and stop.\n" + text
    for old, new in aliases.items():
        text = text.replace(f"/{old}`", f"/{new}`").replace(f'with "{old}"', f'with "{new}"')
        text = text.replace(f"with `{old}`", f"with `{new}`")
    md.write_text("---\n" + header + "---\n" + text)
shutil.copyfile(src / "LICENSE", dest / "LICENSE-MATTPOCOCK")
PY
}

if [[ "${1:-}" == --matt ]]; then
  shift
  source_name=matt
  repo=https://github.com/mattpocock/skills
  paths=(.claude-plugin skills/engineering skills/productivity)
else
  source_name=pstack
  repo=https://github.com/cursor/plugins
  paths=(pstack cursor-team-kit/skills)
fi

ref="${1:-main}"
[[ "$ref" != -* ]] || { echo "Expected a branch, tag or SHA" >&2; exit 1; }
base="$(sed -nE "s/^- $source_name pin: .([0-9a-f]{40}).*/\\1/p" "$ROOT/UPSTREAM.md")"
[[ "$base" =~ ^[0-9a-f]{40}$ ]] || { echo "Missing $source_name pin in UPSTREAM.md" >&2; exit 1; }

git init --quiet "$SRC"
git -C "$SRC" remote add origin "$repo"
git -C "$SRC" sparse-checkout set "${paths[@]}"
stage_ref() {
  git -C "$SRC" fetch --quiet --depth 1 --filter=blob:none origin "$1"
  git -C "$SRC" checkout --quiet --detach FETCH_HEAD
  if [[ -n "$(find "$SRC" -path "$SRC/.git" -prune -o -type l -print -quit)" ]]; then
    echo "Review upstream symlinks before importing" >&2
    exit 1
  fi
  "stage_$source_name" "$WORKDIR/$2"
}

echo "==> Comparing $repo at $base and $ref"
stage_ref "$base" before
stage_ref "$ref" after
sha="$(git -C "$SRC" rev-parse HEAD)"

# A new upstream skill colliding with an existing one, or a change touching
# locally adapted lines, must fail for review rather than overwrite them.
patch="$WORKDIR/update.patch"
git -C "$WORKDIR" diff --no-index --no-renames --binary before after > "$patch" || [[ $? == 1 ]]
if [[ -s "$patch" ]]; then
  git -C "$ROOT" apply -p2 "$patch"
fi
echo "==> $source_name SHA: $sha"
echo "Review the diff and update the $source_name pin in UPSTREAM.md before committing."
