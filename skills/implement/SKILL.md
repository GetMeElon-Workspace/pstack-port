---
name: implement
description: "Only on explicit request. Implement a piece of work based on a spec or set of tickets."
---

Start only when the user explicitly requests this workflow. Otherwise, suggest it and stop.

Implement the work described by the user in the spec or tickets.

If the user passes a ticket reference, fetch it (and its spec, if any) from the issue tracker and state its title before starting. If the reference is ambiguous, ask.

Use a task branch, never the default branch. Record the starting commit for review.
Call the Skill tool with "feature-tdd" where possible, at pre-agreed seams.

Run typechecking regularly, single test files regularly, and the full test suite once at the end.

Once done, commit only your work to the task branch.

Then call the Skill tool with "code-review" against the starting commit. Verify and commit any fixes on top. If a PR was requested, continue with [file-pr](../file-pr/SKILL.md). Stop before merge.
