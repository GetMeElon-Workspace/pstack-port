---
name: flow
description: Route a Dstack request from idea or bug to verified change and human PR handoff. Use for /dstack:flow, Dstack workflow help, or when asked to choose a Dstack skill.
---

# Dstack

Identify the requested outcome and the evidence that will prove it. Start at the first missing step and stop at the requested boundary. For advice only, recommend one command with an example and do not start work.

Follow the linked skills in this plugin, not a similarly named skill from another install. Give commands as `/dstack:<name>`. A skill marked "Only on explicit request" needs the user's request for that specific workflow; otherwise suggest it without running it. Do not turn planning into publication, a review into edits, or a local fix into a PR.

## Pick one route

| Starting point | Next step |
|---|---|
| Unclear idea | For an interview use [grill-me](../grill-me/SKILL.md), or [grill-with-docs](../grill-with-docs/SKILL.md) to record decisions. Use [prototype](../prototype/SKILL.md) for a question best answered by running code. |
| Project too large to plan in one session | [wayfinder](../wayfinder/SKILL.md) maps unresolved decisions. Stop at the map unless asked to turn it into a spec. |
| Agreed plan | [to-spec](../to-spec/SKILL.md) publishes the spec; [to-tickets](../to-tickets/SKILL.md) splits it into independently testable tickets with dependencies. Check the configured tracker first; suggest [setup-matt-pocock-skills](../setup-matt-pocock-skills/SKILL.md) if missing. |
| Ready ticket or spec | [implement](../implement/SKILL.md) for one ticket or [implement-spec](../implement-spec/SKILL.md) for a dependency graph. Use [feature-tdd](../feature-tdd/SKILL.md) at agreed interfaces. Do not start a second implementation playbook. |
| Direct engineering task | [poteto-mode](../poteto-mode/SKILL.md) owns investigation, design, implementation and verification. Select its matching playbook, skipping publication unless in scope. |
| Bug or regression | Use the [bug-fix playbook](../poteto-mode/playbooks/bug-fix.md). For a hard repro use [diagnosing-bugs](../diagnosing-bugs/SKILL.md) inside the investigation. For a cheap regression use [tdd](../tdd/SKILL.md). Verify the original failure on the same surface. |
| Review only | [code-review](../code-review/SKILL.md) compares the diff with standards and the spec. Report findings without changing the branch. |
| Learning | [teach](../teach/SKILL.md) explains existing code; [teach-course](../teach-course/SKILL.md) maintains lessons across sessions. |

For other cases consult [poteto-help](../poteto-help/SKILL.md) for PStack playbooks or [ask-matt](../ask-matt/SKILL.md) for Matt Pocock's workflow map. Use Devin's available tools and permissions. Where an upstream step assumes unavailable subagents, run its checks sequentially and state any limits on independent verification.

## Finish once

1. Carry the original goal, acceptance checks and decisions into the chosen route. Reuse its verification and review rather than repeating them. Report any gaps.
2. If asked to open a PR, use [file-pr](../file-pr/SKILL.md) once. [pr](../pr/SKILL.md) supplies evidence and risk guidance, not a second filing step. Use [leaving-pr-comments](../leaving-pr-comments/SKILL.md) only when a comment is needed.
3. For an existing PR use [Babysit](../poteto-mode/playbooks/babysit.md) in the requested mode. For explicit "full stop" use [full-stop](../full-stop/SKILL.md) as the owner of filing and follow-up, resuming from the current state.
4. Hand off the result, proof, PR link if any and unresolved blockers. Never merge, delegate merging, enable auto-merge, join a merge queue, force-push or push to the default branch.
