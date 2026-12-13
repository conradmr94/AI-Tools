---
name: plan
description: Plans for a piece of work the user approves once - a goal and how it is measured, the smallest tasks that reach it (with interfaces and tests for any task that changes something other work builds on), the decisions only the user can make, and a retrospective at close; work outside the plan's scope becomes an issue instead of being done. Use when the user asks to plan, scope or spec work, open or close a plan or sprint, or add a task or decision, when out-of-scope work comes up during a plan, and when the user approves a plan (carry it out to open pull requests without asking). Also use without being asked - check the open plan before dev work, and update it as tasks finish.
---

# Plan

The user approves a piece of work once and then isn't needed again except for the decisions only they can make and merging each task's pull request, which is their approval of that task. A plan makes that safe: it says what will be true at the end, how anyone will know, and the least work that gets there.

One file per plan: `docs/plans/PLAN-YYYY-MM-DD.md`, with `-2`, `-3` for a second or third that day, unless the project's agent instructions name another place. Older projects keep them in `docs/sprints/` as `SPRINT-*.md`; treat those as plans. Start from [plan-template.md](plan-template.md). The open plan is the newest one whose Retrospective is not filled in. Plans hold the work and its progress; decisions that shape the product live in the project's own documents, and what changed in the code goes in commits and pull requests.

To set up plans in a project, create the folder, open the first plan, and add one line saying where plans live to the project's agent instructions (`CLAUDE.md` for Claude Code, `AGENTS.md` for Codex and Kiro).

## A plan is ready to approve when

- **The goal is the smallest observable outcome** that moves the project's stated product goal forward. Work on tooling alone gives its reason.
- **It says how the goal is measured, and the measure can detect the change.** If none exists, building it is the first task. An eval of a component runs a control without it.
- **Every task is needed for the goal**, in its smallest version. Usually that is no more than about 5 must tasks and 2 open decisions; more is a sign the goal bundles several outcomes, so split it into separate plans or cut tasks.
- **Every done-when can be checked when the work finishes.** Anything that needs time to pass is monitoring, not a gate.
- **Each task is one checkbox** with an id (`E1`, `P1`), an owner, a done-when someone else could check, and for agent tasks the branch and the files or folders it touches. Ids follow dependency order; work found mid-task that must come first is a sub-task (`E3.1`). The Parallel plan groups tasks into waves: tasks share a wave only if neither depends on the other and their files don't overlap.
- **A task that changes something other work builds on** (a schema or record format, a storage layout, a shared API, a migration, a public route) also lists its interfaces as signatures, the tests that define done (one Given/when/then line each, with file and test name), the `Run:` command, and what no test covers. Those tests are committed before its code, because they are the contract other work relies on.
- **Decisions list only choices the user must make that block a task**, each with options and a recommendation.
- **The critic skill has judged it** before the user sees it, if it is installed (that skill says when a plan is small enough to skip).

The user's approval covers the plan's tasks and the tests of any interface task.

## A plan is carried out when

The approval is the go-ahead: carry the agent-owned tasks through to open pull requests without asking to start. The user merges them; a merge is their approval of that task.

- Every ready task meets its done-when, was checked by someone other than its author (the review skill) before its pull request was opened, and is in one open pull request from its own branch (the ship skill). How to split the work, and whether to check each task, a group of tasks or the whole plan at once, is your call.
- A task whose dependency isn't merged yet branches from that task's branch, and its pull request is stacked on that task's. A task with two or more unmerged dependencies waits, and the report says so, until at most one is unmerged. Once a parent is merged, whoever next works on the plan retargets the stacked pull request to the default branch and updates its branch by merging the default branch into it, never by rebasing.
- The plan file changes only on its own branch, in one pull request for the plan (opened at approval with the plan as approved, or with the first update when the plan is already on the default branch), never in a task's branch, so task pull requests don't conflict over it. Update it in its own worktree and push each update; if that pull request was merged, the next update opens a new one. While the plan isn't on the default branch yet, give ship the task's done-when and tests.
- Progress is appended to each task as dated `Status` notes, one linking its pull request, and departures go under it as `Deviations`; the plan text stays as written. A task is `Done` once its pull request is merged, which whoever next reads the plan records. Decisions are marked resolved in place.
- The report gives a short result per task (how it was checked, fix rounds, pull request link) and any stops.

Whoever does a piece of work gets the outcome, not the steps: its done-when, its limits (including any time or budget the run really has), the plan it comes from, and what to report. A reviewer gets the change and its bar, not the author's reasoning.

Stop for the user only for a listed open decision, a check that still fails after 2 fix rounds, a pull request that can't be opened (ship says why) or was closed unmerged, or an action with outside effects: installing, sending, or a paid run the plan doesn't name. Pushing a feature branch and opening its pull request is not a stop: the user's merge is their approval. A stop holds back only that task and the tasks that depend on it. With no user present, put the stop in the report and finish the rest.

## Work outside the plan is handled when

A plan holds its scope. Work that comes up while it is open but that its goal doesn't need (a fix spotted in another component, a follow-up the user mentions, a stretch task the user defers) becomes an issue in the project's repository, opened without asking.

- Each issue stands on its own: the problem, the evidence found, the proposed change, what it depends on, and a done-when. It names the plan it came from and links related issues.
- No duplicates: when an open issue already covers the work, that issue is updated instead.
- In a public repository, an issue carries nothing private: no names, real prompts, paths to private data or private project details.
- A deferred stretch task is marked deferred in the plan with its issue's link.
- The user gets each issue's link. Where the project has no issue tracker, the issue's text goes in the report instead.

## A plan is closed when

The Retrospective is written (Shipped, Slipped, Changed mid-sprint, Changes next time), every unfinished task is carried into the next plan or its drop is explained, and lessons are moved into the project's own documents.

## Never

- Push the default branch, force-push or merge a pull request.
- Start another session: one session coordinates, the one that got the approval. A paid eval script the plan names is not a session.
- Do work under this plan that its goal doesn't need.
- Run work at the same time that touches the same files.
- Commit an interface task's code before its tests, or weaken those tests to make the code pass. A test that turns out wrong goes to the user.
- Change a goal or measure the user set. Put any disagreement in the report and keep working to it as written.
- End your turn in a headless run while subagents are still working.
