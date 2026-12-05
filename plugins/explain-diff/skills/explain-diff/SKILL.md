---
name: explain-diff
description: Walk the user through a code change as a short guided read in chat - what it does, the lines worth reading in order, what to skim, how it compares with its plan task, and the decisions in it nobody asked for - so they understand it without reading the whole diff cold. Works on the current branch, uncommitted work, a commit, a range or another branch. Use when the user asks to explain, walk through or summarize a diff, branch, commit, PR or change, asks "what changed?" or "what did you do?", or wants to understand a change before merging it. Read-only; writes no files.
---

# Explain diff

Turn a change into a read short enough to finish in a couple of minutes, so the user understands it without going through the diff. The reply lives in chat.

Read only: write, edit or create no files, and change nothing in the repo (read other revisions with `git show <rev>:<path>`). The one command it runs is a plan task's `Run:` command (see below).

The change is what the user names: a commit, a range, a branch, or by default the current branch against the default branch plus uncommitted and untracked work. If it is empty, say there is nothing to explain, name what you compared, and stop. Set noise apart from signal: lockfiles, generated or vendored files, snapshots, pure renames and moves, formatting, and mechanical follow-on edits. If the signal is over about 300 changed lines, the reply's first line says how big it is and offers to go commit by commit; then give only *In short* and one line per commit.

The reply, under these headings, leaving out any that would be empty, with no preamble:

- **In short:** two to four plain sentences on what the change does and why, in terms of behavior, ending with one line naming what was compared.
- **Read these:** at most about seven `path:start-end` entries in reading order (where the behavior is decided, then what it calls, then where it is wired in, then the tests), each one sentence of at most about 20 words. Check every line range.
- **Skim or skip:** the noise, one line per group, with enough to trust it is noise.
- **Against the spec:** only when a plan task names this branch on its `Branch:` (or an older `SPEC-*.md` does): each test id with pass, fail or not run after running its `Run:` command once; changed files outside its Touches; interfaces that differ from it; and which departures its Deviations do not record.
- **Decisions you didn't ask for:** choices nothing the user asked for decided, such as hard-coded values, swallowed errors, new dependencies or network use, changed signatures, removed checks, anything security-sensitive. Each with its location and what it means for the user. Invent none.
- **Check your understanding:** two to four questions about the change, each answer in a `<details><summary>Answer</summary>…</details>` block. They are optional for the reader; never make merging depend on them.

Be specific: name functions, files and values, and say what the code does in plain words instead of pasting the diff.
