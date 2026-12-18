### Shipping

**Verify the stack and hand off the contiguous merge-ready run from the bottom.** Never merge a PR, enable auto-merge, enter a merge queue, delegate merging, or force-push.

1. **Verify each PR independently.** Use GitHub CLI by default, or the Origin CLI when it resolves the repository. A fresh agent that did not write the change proves its behavior live. Use [Babysit](babysit.md) to check readiness and report conflicts, unresolved review feedback, or failing checks.
2. **Check the current head.** CI must be green on that head. Compare the base-to-head `git patch-id` with the verdict's patch before carrying it forward. Rerun affected verification if the patch or base changed the behavior the verdict covers.
3. **Identify the ready run.** Starting at the lowest unmerged PR, stop at the first PR without a passing verdict or current green checks. A verified PR above that gap is not part of the ready run.
4. **Hand off and stop.** Report the PRs bottom-up, their current heads and verdicts, the first blocker, and any changes the operator must make to bases or branches. Leave landing and queue management to the operator.
