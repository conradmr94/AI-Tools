---
name: ci-failure-triage
description: Find out why a CI run failed, stalled or ran slowly, fix the cause, and say whether a rerun is needed. Use when the user pastes a CI run or job link, often bare or as "failed: <url>", "this failed", "we've regressed", or "how did that fail? it's literally a version bump"; when they paste a failing log excerpt; or when they ask why a job is still queued, "what is the holdup here?", or why a run took so long before failing.
---

# CI failure triage

The user hands over a failed, stuck or slow run and wants it understood and dealt with, not narrated.

## Done means

- The root cause is named from that run's own logs, or from the excerpt the user pasted. It is the step and line that actually broke, not the first red line or a later error that followed from it.
- When the cause is in the repository, it is fixed at the source and the fix is checked locally the way the failing step runs. The answer says what was changed.
- The answer ends with a rerun verdict: rerun now, rerun after the fix lands, or no rerun because it would fail again or isn't needed, with the reason.

## Never

- Rerun blindly to see whether it passes, or call a failure flaky without evidence from the logs or the run history.
- Get a run to green by weakening the check: skipping or deleting tests, adding continue-on-error, loosening gates or thresholds, or pinning around a real incompatibility without saying so.
- Say it's fixed when the fix has only been reasoned about and not run.
- Watch the next run unless the user asked for that.
- Make unrelated changes while fixing; any second problem found goes in the report.

Keep the report short: the cause, the fix, the verdict on a rerun, and anything that still needs the user's decision.
