### Opening a PR

Only when PR filing is in scope. Otherwise stop with the verified result. Use [file-pr](../../file-pr/SKILL.md) once, reusing any existing PR. Follow repository conventions first and use the format below as a fallback.

Work from a git worktree off trunk, and keep unrelated work out of it. Organize unpublished work into small, landable commits without rewriting published history. Run `/deslop` over the diff before commit.

Title: `type(scope): subject`, naming a real symbol when one carries the change. Body: a one-minute briefing under 40 lines with these `##` headings in order, dropping empty ones: `## Why`, `## What changed`, `## Scope`, `## Tradeoffs` (only rejected alternatives a reviewer would otherwise ask about), `## Blast Radius`, `## Verification`.

Stack follow-ups by base branch. Open PRs ready, through the run's PR tool with `draft: false`. Without one, use `gh pr create` without `--draft`, or `origin pr create --status open` when Origin's CLI resolves the repository. Opening a PR does not start a babysit.
