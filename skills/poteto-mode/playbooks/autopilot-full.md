### Autopilot-full

**Run a queue of independent PRs to merge-ready, not merged.** Never merge a PR, enable auto-merge, enter a merge queue, delegate merging, or force-push.

1. **Honor the operator's gates.** Work only on the queue's items. Leave items the operator reserved to them. A request to state the plan is not a go.
2. **Assign one owner per PR.** Run independent owners in parallel off trunk. Open PRs early per [Opening a PR](opening-a-pr.md) so CI and bots can run alongside the work. Have each owner prove the change on the real artifact, run repository checks, and follow [Babysit](babysit.md). Push normally and record every head and decision per **show-me-your-work**. On a conflict, stale base, or rejected push, report the affected branch and stop that item rather than rewriting published history.
3. **Verify independently at the code-ready head.** A fresh **swarm** re-runs the gates, proves the load-bearing behavior live, and audits the diff. Run another swarm for new behavior, redesigns, or a large new diff. For smaller changes, recheck affected lanes and require fresh green CI on the current head. Apply the [Shipping](shipping.md) verdict rules before carrying forward any result.
4. **Keep the operator's stop binding.** Relay a hold immediately to every owner. Have each report where it stands and make no further writes until released.
5. **Hand off.** Report each open PR, its head and verification verdict, and any outstanding blocker. Stop each item once verified and green, and leave merging to the operator.
