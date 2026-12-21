# Dstack sources

Dstack owns the root Devin manifest, version, README, [flow router](./skills/flow/SKILL.md) and validation. Each upstream contributes files to the same flat `skills/<name>/` tree. No other plugin manifest ships here.

## PStack and Cursor team-kit

- pstack pin: `2fe20ae5594afb9531310e2757d2b9b07d931124` (PStack 0.15.51)
- [cursor/plugins](https://github.com/cursor/plugins), Lauren Tan, [MIT](./LICENSE)

| Upstream | Dstack |
|---|---|
| `pstack/skills/<name>/` | `skills/<name>/`, except `statechart` and its TLA+/Lean toolchain and test corpus |
| `pstack/automations/benny/skills/<name>/` | `skills/benny-<name>/` |
| `pstack/automations/benny/{README,FOR_AGENTS,templates}` | `docs/benny/` |
| `cursor-team-kit/skills/{deslop,control-cli,control-ui}/` | `skills/<name>/` |
| `pstack/{agents,docs,assets,LICENSE}` | corresponding root paths |
| `pstack/README.md` | `docs/upstream-README.md` (upstream reference only) |

The sync script normalizes the skill names for `poteto-mode`, `make-bot-ui`, the three Benny skills and the `comment-sicko` agent. Dstack adds Devin setup and workflow links and adapts shipping, worker instructions and the guide for human PR handoff.

## TStack

[t3dotgg/tstack](https://github.com/t3dotgg/tstack/tree/b4260d887cf22bd26617cdf86847138577d46414), Theo Browne, [MIT](./LICENSE-TSTACK). The curated PR skills are `file-pr`, `full-stop` and `leaving-pr-comments`. Filing uses Matt's `pr` evidence guidance and PStack's Babysit playbook. Full Stop ends at merge-ready. Update these three manually by reviewing their upstream diff against the linked revision, including the license, then advance the link. Do not bring in automatic landing.

## Matt Pocock

- matt pin: `6634aff3416b6cd9cc6ac825ab68349096ff35eb` (v1.3.2)
- [mattpocock/skills](https://github.com/mattpocock/skills), Matt Pocock, [MIT](./LICENSE-MATTPOCOCK). Retain the [additional PR credits](./skills/pr/CREDITS.md).

Import exactly the 20 engineering and seven productivity directories listed in the upstream `.claude-plugin/plugin.json` skills array. Keep reference files, templates and scripts; omit Codex picker metadata (`agents/openai.yaml`), the upstream plugin installer and unpromoted buckets. No provider-specific marketplace is needed.

- Keep PStack's `tdd` and `teach`. Map Matt's `tdd` to `feature-tdd` and `teach` to `teach-course` in directory names, frontmatter and callers (including `ask-matt`, `implement`, `implement-spec`).
- For both PStack and Matt, omit `disable-model-invocation: true` because it prevents Devin from invoking the skill. For Matt's 16 user-invoked skills, replace it with explicit-request guidance in the description and body. These are behavioral instructions, not access controls.
- Local edits connect `ask-matt` and `pr` to Dstack, adapt handoffs for separate machines, protect credentials in `wizard` and keep implementation on task branches with no delegated merging. Review these when updating.

## Sync

From a clean checkout with Git, Bash, Python 3 and Node:

```bash
scripts/sync-upstream.sh                 # PStack and team-kit from main
scripts/sync-upstream.sh --matt          # Matt's published set from main
node scripts/validate.mjs
git status --short
git diff
```

Run one source at a time. Append a tag, branch or full SHA to either command to select a revision. The two pin lines above are machine-readable. The script stages the pinned and requested versions in a temporary directory, transforms both and applies only their difference to the checkout. It never replaces the plugin manifest, wipes the skills tree, commits or pushes. A sync to the same pin is a no-op, not a reinstall.

Git rejects conflicting edits or an added file that would overwrite an existing one. If that happens, compare the two upstream revisions and port the conflicting changes by hand along with the rest of that update. Check new commands, aliases, explicit-request guards, local links, licenses and the no-merge policy. After review, update the corresponding pin above, version and README counts as needed. Commit the pin with the changes.
