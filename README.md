# Dstack

One Devin plugin for taking an idea, ticket or bug report to a verified change. [PStack](https://github.com/cursor/plugins/tree/main/pstack) supplies the engineering playbooks, [Matt Pocock's skills](https://github.com/mattpocock/skills) cover planning, implementation and review, and [TStack](https://github.com/t3dotgg/tstack) handles PR filing and handoff.

## Install

Install the repository root **once**. The GitHub repository is still `GetMeElon-Workspace/pstack-port`; the plugin name and command prefix are now `dstack`.

**Devin CLI or Desktop:**

```bash
devin plugins install GetMeElon-Workspace/pstack-port
```

**Devin Cloud:** in Customize, install the GitHub plugin from https://github.com/GetMeElon-Workspace/pstack-port.

**Local authoring** (instead of the GitHub install):

```bash
git clone https://github.com/GetMeElon-Workspace/pstack-port.git
devin plugins install --local ./pstack-port
```

Upgrading from the old port? Replace `/pstack-port:` with `/dstack:` in saved prompts. The original skill names still work under the new prefix. If your client still shows the old plugin, remove that entry and reinstall from the same repository. Don't install the three upstream plugins alongside Dstack.

## Get started

Give [`/dstack:flow`](./skills/flow/SKILL.md) a goal and a way to tell whether it worked. Start at any stage. No tracker or model setup is required for a direct task.

```text
/dstack:flow A timed-out export writes duplicate rows on retry. Reproduce it, fix it and verify one row per ID. Open a PR for review.
```

For this request the agent uses PStack's bug-fix playbook, Matt's diagnosis loop if the failure is hard to reproduce, and TStack's filing workflow. It stops at the PR. A request for advice or a plan stops before implementation.

| If you want to… | Start here |
|---|---|
| Configure a project's tracker, triage labels and domain docs | [`/dstack:setup-matt-pocock-skills`](./skills/setup-matt-pocock-skills/SKILL.md) once before tracker-based workflows |
| Stress-test an idea and record decisions | [`/dstack:grill-with-docs`](./skills/grill-with-docs/SKILL.md) or [`/dstack:grill-me`](./skills/grill-me/SKILL.md) without docs |
| Publish an agreed plan and break it into work | [`/dstack:to-spec`](./skills/to-spec/SKILL.md), then [`/dstack:to-tickets`](./skills/to-tickets/SKILL.md) |
| Build one ticket or a graph of tickets | [`/dstack:implement`](./skills/implement/SKILL.md) or [`/dstack:implement-spec`](./skills/implement-spec/SKILL.md) |
| Investigate, build or verify directly | [`/dstack:poteto-mode`](./skills/poteto-mode/SKILL.md) |
| Review a branch against the spec and standards | [`/dstack:code-review`](./skills/code-review/SKILL.md) with a base branch or commit |
| Open a PR or follow it through checks and review | [`/dstack:file-pr`](./skills/file-pr/SKILL.md) or [`/dstack:full-stop`](./skills/full-stop/SKILL.md) |
| Pick a specialist skill | [`/dstack:poteto-help`](./skills/poteto-help/SKILL.md) for playbooks or [`/dstack:ask-matt`](./skills/ask-matt/SKILL.md) for planning and productivity |

**Human merge only.** Dstack never merges PRs, delegates merging, enables auto-merge, joins a merge queue or force-pushes. Filing a PR does not by itself start monitoring.

## What's included

96 skills in one flat [skills](./skills/) directory: the Dstack router, 65 PStack-family skills (including Benny and three Cursor team-kit dependencies), three TStack skills and all 27 skills in Matt Pocock's v1.3.2 plugin. No second plugin, submodule or runtime download is needed.

Two pairs had the same upstream name. Choose by intent:

| PStack | Matt Pocock |
|---|---|
| [`tdd`](./skills/tdd/SKILL.md): focused bug regression | [`feature-tdd`](./skills/feature-tdd/SKILL.md): vertical slices at agreed interfaces |
| [`teach`](./skills/teach/SKILL.md): explain how and why code works | [`teach-course`](./skills/teach-course/SKILL.md): keep lessons and progress across sessions |

Skills can match by description. Matt's originally user-invoked workflows carry explicit-request instructions, not a runtime permission boundary. `pr` supplies body guidance; `file-pr` owns filing. [`leaving-pr-comments`](./skills/leaving-pr-comments/SKILL.md) covers review replies.

## Devin compatibility

- The [PStack guide](./docs/guide/README.md) describes upstream playbooks. Read bare skill names as `/dstack:<name>`. Cursor model rules, Custom Modes and shortcuts are not Devin settings. Use available Devin models and tools instead.
- The two profiles in [agents](./agents/) are for CLI/Desktop. Use authorized child sessions or sequential checks on Cloud. Share commits or links across machines, not local paths.
- Optional bootstrap and PR watcher scripts in [poteto-mode](./skills/poteto-mode/scripts/) use [Bun](https://bun.sh). The [Benny guides](./docs/benny/) require a separately configured automation. No automation runs on install.

## Maintaining Dstack

Run `node scripts/validate.mjs` before submitting changes. [UPSTREAM.md](./UPSTREAM.md) records the pinned revisions, file mappings, local adaptations and sync commands.

MIT: [PStack and team-kit](./LICENSE) by Lauren Tan and contributors, [TStack](./LICENSE-TSTACK) by Theo Browne, [Matt Pocock's skills](./LICENSE-MATTPOCOCK) by Matt Pocock. See also the [PR visual credits](./skills/pr/CREDITS.md).
