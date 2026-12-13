---
name: ship
description: Take a finished feature branch to an open pull request - check it is ready (feature branch, clean tree, its plan task's done-when met, tests passing, not behind its remote), write the PR title and description from the plan task and commits, push the branch and open the PR with gh. Never merges, force-pushes or pushes the default branch; when the work is not ready it says why and stops. Use when the user says "ship this", "ship it", "open a PR", "open a pull request", "make a PR for this branch" or "send this for review".
---

# Ship

The user wants the current branch in front of reviewers as a pull request they review and merge.

## Ready means

All of these hold. Check every one that applies and report all that fail in one message, with the fix for each; then change nothing, push nothing and open nothing. Skip a check that depends on one that failed (there is no plan task to find for the default branch). Fetching and running the tests are fine; if the tree is dirty, say the tests ran on what is on disk.

- The branch is a feature branch, not the default branch (`origin/HEAD`, else `main`, else `master`). If it is the default branch, offer to create one.
- Nothing is uncommitted. If something is, name each file and ask whether to commit it, leave it out or discard it.
- The plan task that names this branch on its `Branch:` (or, in older projects, a `SPEC-*.md` in `docs/specs/` naming it) is finished: its done-when met, or every slice ticked.
- Its `Run:` command and the project's documented test command pass (from `CLAUDE.md`, `AGENTS.md`, `README.md` or a `test` script), with each failing test named.
- The branch is not behind its copy on `origin`.

## Done means

When it is ready, or the user says to ship anyway:

- **One open PR for this branch**, against the default branch, or against the parent branch when this one is stacked on an unmerged branch whose PR is still open (the body then says to merge the parent first). Shipped anyway, it is a draft with the failed checks at the top of its body. If the branch already had an open PR, its body is updated instead of a second one opened.
- **A short imperative title and a short body** under these `##` headings, leaving out empty ones: What, Why, Tests (commands run and results; the plan task's test ids with results, and what no test covers for the reviewer to check by hand), Deviations, Commits (one line each since the base), Merging (a stacked parent, or open PRs touching the same files). It comes from the plan task and the commits, and follows the user's rules for commits and PRs (`~/.claude/CLAUDE.md`, `~/.kiro/steering/`, the project's `CLAUDE.md` or `AGENTS.md`). No AI attribution.
- **Only this branch was pushed**, to `origin`, with its upstream set. If the push or `gh` fails, the user gets the reason in one line and the title and body ready to paste.
- **The report** gives the PR link, each check with its result and the commands run, the base and why, and anything left for the user.

## Never

- Merge a pull request, merge a branch into the default branch, force-push (`--force`, `--force-with-lease`, `-f`), or push the default branch.
- Wait on or poll CI.
- Guess a test command the project doesn't document.
- Give up because `git` or `gh` is blocked by something outside the repo, such as a sandbox stub, before looking for another install.
