---
name: plan
description: Plans for a piece of work the user approves once - a goal and how it is measured, the smallest tasks that reach it (with interfaces and tests for any task that changes something other work builds on), the decisions only the user can make, and a retrospective at close; work outside the plan's scope becomes an issue instead of being done. Use when the user asks to plan, scope or spec work, open or close a plan or sprint, or add a task or decision, when out-of-scope work comes up during a plan, and when the user approves a plan (carry it out to merge without asking). Also use without being asked - check the open plan before dev work, and update it as tasks finish.
---

# Plan

One file per plan: `docs/plans/PLAN-YYYY-MM-DD.md`, with `-2`, `-3` for a second or third that day, unless the project's agent instructions name another place. Older projects keep them in `docs/sprints/` as `SPRINT-*.md`; treat those as plans. Start from [plan-template.md](plan-template.md). The open plan is the newest one whose Retrospective is not filled in. Plans hold the work and its progress; decisions that shape the product live in the project's own documents, and what changed in the code goes in commits and pull requests.

To set up plans in a project, create the folder, open the first plan, and add one line saying where plans live to the project's agent instructions (`CLAUDE.md` for Claude Code, `AGENTS.md` for Codex and Kiro).

## Writing a plan

- The goal is the smallest observable outcome that moves the project's stated product goal forward. Work on tooling alone needs a stated reason.
- Say how the goal is measured, and confirm the measure can detect the change. If none exists, building it is the first task. An eval of a component runs a control without it.
- Every task is needed for the goal, in its smallest version. At most 5 must tasks and 2 open decisions; more means the goal is too big.
- Done-whens can be checked when the work finishes. Anything that needs time to pass is monitoring, not a gate.
- Before showing the plan to the user, run the critic skill on it if it is installed.

The user approves the plan once. That covers its tasks, and the tests of any interface task.

## Tasks

- One checkbox each: an id (`E1`, `P1`), an owner, a done-when someone else could check, and for agent tasks the branch and the files or folders it touches.
- A task that changes something other work builds on (a schema or record format, a storage layout, a shared API, a migration, a public route) also lists its interfaces as signatures, the tests that define done (one Given/when/then line each, with file and test name), the `Run:` command, and what no test covers. Its tests are committed before its code and never weakened to make the code pass; a test that turns out wrong goes to the user. Departures go under the task as `Deviations`.
- Ids follow dependency order. Work found mid-task that must come first is a sub-task (`E3.1`).
- Progress is appended to the task as dated `Status` or `Done` notes; the plan text stays as written.
- Tasks run in parallel only if neither depends on the other and the files they touch do not overlap. The Parallel plan groups them into waves.

## Carrying out a plan

The user's approval is the go-ahead for its agent-owned tasks: carry them out to merge without asking to start. Done means every ready task meets its done-when, was checked by someone other than its author (the review skill) before it reached the default branch, is merged locally, and is recorded in the plan, with a short report per task (how it was checked, fix rounds, merge commit) and any stops. How to split the work, and whether to check each task, a group of tasks or the whole plan at once, is your call.

- One session coordinates: the one that got the approval. It never starts another session; a paid eval script the plan names is not a session.
- Work that runs at the same time never touches the same files, and nothing merges before what it depends on.
- Whoever does a piece of work gets the outcome, not the steps: its done-when, its limits, the plan it comes from, and what to report. A reviewer gets the change and its bar, not the author's reasoning.
- Never push. Never change a goal or measure the user set; put any disagreement in the report and keep working to it as written.
- Stop for the user only for a listed open decision, a check that still fails after 2 fix rounds, or an action with outside effects: installing, pushing, sending, or a paid run the plan doesn't name. A stop holds back only that task and the tasks that depend on it. With no user present, put the stop in the report and finish the rest.
- In a headless run, do not end your turn while subagents are still working.

## Work outside the plan

A plan holds its scope. Work that comes up while it is open but that its goal doesn't need (a fix spotted in another component, a follow-up the user mentions, a stretch task the user defers) is not done under this plan: it becomes an issue in the project's repository, opened without asking. Done means:

- Each issue stands on its own: the problem, the evidence found, the proposed change, what it depends on, and a done-when. It names the plan it came from and links related issues.
- No duplicates: when an open issue already covers the work, that issue is updated instead.
- In a public repository, an issue carries nothing private: no names, real prompts, paths to private data or private project details.
- A deferred stretch task is marked deferred in the plan with its issue's link.
- The user gets each issue's link. Where the project has no issue tracker, the issue's text goes in the report instead.

## Decisions

List only choices the user must make that block a task, each with options and a recommendation. Mark them resolved in place.

## Closing a plan

Write the Retrospective: Shipped, Slipped, Changed mid-sprint, Changes next time. Carry every unfinished task into the next plan, or say why it was dropped. Move lessons into the project's own documents.
