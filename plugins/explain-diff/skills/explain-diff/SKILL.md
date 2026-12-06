---
name: explain-diff
description: Walk the user through a code change as a short guided read in chat - what it does, the lines worth reading in order, what to skim, how it compares with its plan task, and the decisions in it nobody asked for - so they understand it without reading the whole diff cold. Works on the current branch, uncommitted work, a commit, a range or another branch. Use when the user asks to explain, walk through or summarize a diff, branch, commit, PR or change, asks "what changed?" or "what did you do?", or wants to understand a change before merging it. Read-only; writes no files.
---

# Explain diff

The user wants to understand a change in a couple of minutes, without going through the diff. The change is what they name: a commit, a range, a branch, or by default the current branch against the default branch plus uncommitted and untracked work.

## Done means

The reply, in chat, lets the reader:

- **Know what the change does and why**, in plain words about behavior, starting with a short summary, and what was compared.
- **Know where to read, in order**: specific `path:line` ranges that exist, starting where the behavior is decided, each with why it matters.
- **Know what to skip**: noise such as lockfiles, generated or vendored files, snapshots, pure renames and moves, formatting and mechanical follow-on edits, set apart from what matters, with enough said to trust it is noise.
- **See how it measures against its plan task**, when a plan task names this branch on its `Branch:` (or an older `SPEC-*.md` does): each of its tests passing, failing or not run (after running its `Run:` command once), files changed outside its Touches, interfaces that differ from it, and departures its Deviations do not record.
- **See the decisions nobody asked for**: choices nothing the user asked for decided, such as hard-coded values, swallowed errors, new dependencies or network use, changed signatures, removed checks or anything security-sensitive, each with its location and what it means for the user.
- **Optionally, check their understanding** with a few questions whose answers are kept out of sight until wanted. Never make merging depend on them.

Everything named is specific (functions, files, values) and true of the change. Nothing is invented, and empty parts are left out.

If the change is too big to explain in a couple of minutes (more than about 300 changed lines that matter), the reply opens by saying how big it is and offering to go through it in pieces, such as commit by commit, and gives only a short overview instead of walking through it. If it is empty, say there is nothing to explain, name what you compared, and stop.

## Never

- Write, edit or create files, or change anything in the repo (read other revisions with `git show <rev>:<path>`).
- Run anything except a plan task's `Run:` command.
