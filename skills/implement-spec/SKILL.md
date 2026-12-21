---
name: implement-spec
description: "Only on explicit request. Implement the result of /to-spec and /to-tickets in code."
---

Start only when the user explicitly requests this workflow. Otherwise, suggest it and stop.

You have been provided a spec. This spec should have tickets associated with it, describing how to implement the spec.

The issue tracker should have been provided to you. If not, tell the user to run `/setup-matt-pocock-skills`.

The goal is the entire spec implemented on one **integration branch** off the agreed base. Never push to the default branch, force-push, merge a PR, delegate merging, enable auto-merge or join a merge queue. Leave PR-linked tickets open for human acceptance.

The tickets are not a list of steps. They are a **task graph** with blocking relationships between them. This means there is always a **frontier** of tickets which are ready to be grabbed.

Use fresh-context workers if available and authorized. On separate machines share committed branch tips and accessible links, not local paths. Otherwise work the ready tickets sequentially yourself on the integration branch.

Communication to and from subagents should be sparse. Communicate primarily through **context pointers**: to the spec, tickets, research notes, and previous commits. Don't duplicate information already available via pointers.

**Implementer subagents** should be run in the background where possible for maximum concurrency.

## Steps

1. Read the spec and tickets to understand the task graph.

2. (optional) Use an **exploration subagent** to conduct any exploration required by the tickets - relevant codebase files or external documentation. Ensure the exploration subagent can save files - it should save its markdown notes in a directory outside the repo, accessible by all future subagents. This lets **implementer subagents** focus on implementation rather than exploration.

3. Create the integration branch and record its starting commit. Check for an existing PR before filing anything.

4. Use a fresh **implementer subagent** for each ticket, each in its own worktree on its own branch. Each implementer subagent:
   - starts from the current integration tip in a clean checkout;
   - calls the Skill tool with `feature-tdd` to build the ticket;
   - reports its commit IDs, evidence and remaining risks.

5. Review completed work, apply the ticket's commits to the integration branch in dependency order and rerun affected checks. Stop on conflicts rather than overwriting another worker's edits.

6. If this changes the **frontier** of available tickets, kick off more **implementer subagents** to work on the new tickets. This allows for maximum concurrency.

7. Once all tickets are complete, call the Skill tool with `code-review` against the starting commit. Address confirmed issues and verify the combined result.

8. If a PR was requested, update the existing PR or use [file-pr](../file-pr/SKILL.md) for one PR referencing the spec and tickets. Otherwise report the integration branch. Hand off for human review.

9. Remove only clean worktrees created for this run after verifying their commits are accounted for.
