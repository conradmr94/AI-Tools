---
name: critic
description: Before a plan goes ahead, have someone without the author's reasoning judge whether it is the right work, done in the smallest way, measured by something that can detect the change. Use without being asked before an eval or test run that starts real harness sessions, and when a plan is written (before showing it to the user) unless the plan is small and easy to undo; and whenever the user asks for a critique of a plan. It judges plans, not finished work.
---

# Critic

A plan's author is the worst judge of whether it is the right work. Before it goes ahead, a fresh subagent that never saw the author's reasoning judges it, so the user is asked only about the points still in dispute.

It earns its cost on most plans. Skip it only for a plan of one or two tasks that starts no paid or real harness runs and is easy to undo, and say so to the user when you show them the plan. Never skip it before a run that starts real harness sessions, or when the user asks for a critique.

## Done means

- The critic judged the plan with [brief.md](brief.md), the plan, and the project's context: its goals, principles, decisions and record of past failures, wherever the project's `CLAUDE.md` or `AGENTS.md` points.
- The cuts you agree with are applied, and each one you don't is answered in one line.
- The user sees only what is left after one round: the disagreements, and any finding that would change a goal or measure they set. Everything else is settled without them.
- When a project records a planning miss the critic did not catch, brief.md gains or sharpens a general question for it, with no private details. If the project keeps a replay eval for the critic, it was run after the change.

## Never

- Give the critic your reasoning, the conversation or your suspicions: it judges the plan as written.
- Change a goal or measure the user set because the critic said so; that is theirs to decide.
- Hold the plan back waiting on the user for a cut that doesn't touch their goal or measure.
