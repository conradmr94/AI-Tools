---
name: sprints
description: Sprint plans in docs/sprints/. A sprint is a work period the user opens and closes, holding the tasks for it. Use when the user asks to set up sprints, open, plan or close a sprint, or add a task or decision. Also use without being asked - check the open sprint before dev work, and update it as tasks finish.
---

# Sprints

One file per sprint: `docs/sprints/SPRINT-YYYY-MM-DD.md`, with `-2`, `-3` for a second or third sprint that day. Start it from [sprint-template.md](sprint-template.md). The open sprint is the newest file whose Retrospective is not filled in. Sprint files hold the plan and its progress; decisions that shape the product live in the project's own documents, and tasks link to them. What changed in the code and why belongs in commits and pull requests.

To set up sprints in a project, create `docs/sprints/`, open the first sprint, and add one line saying sprints live there to the project's agent instructions (`CLAUDE.md` for Claude Code, `AGENTS.md` for Codex and Kiro).

## Opening a sprint

- The goal is the smallest observable outcome that moves the project's stated product goal forward. Work on tooling alone needs a stated reason.
- Every task is needed for the goal, in its smallest version. At most 5 must tasks and 2 open decisions; more means the goal is too big.
- Say how the goal is measured, and confirm the measure can detect the change. If none exists, building it is the first task. An eval of a component runs a control without it.
- Done-whens can be checked when the work finishes. Anything that needs time to pass is monitoring, not a gate.
- Set a total budget for any paid runs.
- Before showing the plan to the user, run the critic skill on it if it is installed.

## Tasks

- One checkbox each: an id (`E1`, `P1`), an owner, a done-when someone else could check, and for agent tasks the files or folders it touches.
- Ids follow dependency order. Work found mid-task that must come first is a sub-task (`E3.1`).
- Progress is appended to the task as dated `Status` or `Done` notes; the plan text stays as written.
- Tasks run in parallel only if neither depends on the other and the files they touch do not overlap. The Parallel plan groups them into waves.

## Decisions

List only choices the user must make that block a task, each with options and a recommendation. Mark them resolved in place.

## Closing a sprint

Write the Retrospective: Shipped, Slipped, Changed mid-sprint, Changes next time. Carry every unfinished task into the next sprint, or say why it was dropped. Move lessons into the project's own documents.
