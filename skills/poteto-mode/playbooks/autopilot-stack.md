### Autopilot-stack

Follow [Autopilot-full](autopilot-full.md), except stack a PR on another PR's branch when it actually depends on that PR. Keep independent PRs based on trunk.

When a lower PR changes, check whether the dependent heads need updating or reverification. If needed, merge the current base into the dependent task branch and push normally. If that conflicts or a push is rejected, report the branch and stop that item. Require green CI at the current head and reevaluate each verdict per [Shipping](shipping.md).

Stop when each PR is verified and green at its current head, or when an item is blocked. Hand off PR links, verdicts, blockers, and bottom-to-top review order. Never merge a PR, enable auto-merge, enter a merge queue, delegate merging, or force-push.
