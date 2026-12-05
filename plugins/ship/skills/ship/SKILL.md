---
name: ship
description: Take a finished feature branch to an open pull request - check it is ready (feature branch, clean tree, its plan task done, tests passing, not behind its remote), write the PR title and description from the plan task and commits, push the branch and open the PR with gh. Never merges, force-pushes or pushes the default branch; when the work is not ready it says why and stops. Use when the user says "ship this", "ship it", "open a PR", "open a pull request", "make a PR for this branch" or "send this for review".
---

# Ship

Take the current branch to an open pull request the user reviews and merges.

Never merge a pull request or a branch, never force-push (`--force`, `--force-with-lease`, `-f`), never push the default branch, and never wait on or poll CI.

**Ready first.** Stop at the first of these that fails: say what failed and offer the fix, but change nothing, push nothing and open nothing.

1. The branch is a feature branch, not the default branch (`origin/HEAD`, else `main`, else `master`). If it is the default branch, offer to create one.
2. Nothing is uncommitted. If something is, name each file and ask whether to commit it, leave it out or discard it.
3. The plan task that names this branch on its `Branch:` (or, in older projects, a `SPEC-*.md` in `docs/specs/` naming it) is finished: its done-when met, or every slice ticked.
4. Its `Run:` command and the project's documented test command pass (from `CLAUDE.md`, `AGENTS.md`, `README.md` or a `test` script). Never guess an undocumented command. Name each failing test.
5. The branch is not behind its copy on `origin`.

If the user says to ship anyway, open the PR as a draft with the failed check at the top of its body.

**Base.** The default branch, unless this branch is stacked on an unmerged branch whose PR is still open; then that branch, and the body says to merge the parent first.

**The PR.** A short imperative title, and a short body under these `##` headings, leaving out empty ones: What, Why, Tests (commands run and results; the plan task's test ids with results, and what no test covers for the reviewer to check by hand), Deviations, Commits (one line each since the base), Merging (a stacked parent, or open PRs touching the same files). Take it from the plan task and the commits, and follow the user's rules for commits and PRs (`~/.claude/CLAUDE.md`, `~/.kiro/steering/`, the project's `CLAUDE.md` or `AGENTS.md`). No AI attribution. Pass the body with `--body-file -` and a quoted heredoc. If the branch already has an open PR, update its body instead of opening a second.

Push with `git push -u origin <branch>` and nothing else. If the push or `gh` fails, say why in one line and give the title and body ready to paste.

**Report:** the PR link, each check with its result and the commands run, the base and why, and anything left for the user.

If `git` or `gh` is blocked for a reason outside the repo (a sandbox stub, for example), find another install (`which -a git`) and call it by full path before deciding you can't ship.
