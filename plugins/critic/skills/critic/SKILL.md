---
name: critic
description: Before a plan goes ahead, have a fresh subagent judge whether it is the right work, done in the smallest way, measured by something that can actually detect the change. Use without being asked at three points - when a sprint or work plan is opened (before showing it to the user), when a spec is ready for approval, and before any eval or test run that spends real money - and whenever the user asks for a critique of a plan. This judges plans, not finished work; checking finished work against its checks is a different review.
---

# Critic

Conformance reviews ask "does this work meet its spec?" They catch bugs, but not a plan that is the wrong work: a goal that bundles three goals, tasks the goal does not need, a measure that cannot see the change, a framework built for one instance. This review asks "is this the right work?" It runs at a few checkpoints, not at every step:

- when a sprint or work plan is opened, before it is shown to the user
- when a spec is ready for approval
- before any eval or test run that spends real money

## 1. Gather the context

The critic is independent of the author's reasoning, not ignorant of the project. It always gets the project's own context:

- the project's principles, goals, standing rules and decisions
- its record of past failures and what fixed them (field notes, retrospectives, lessons learned)
- its agent instructions (`CLAUDE.md` or `AGENTS.md`) and planning conventions (such as `docs/sprints/README.md`)

Take these from wherever the project's `CLAUDE.md` or `AGENTS.md` says they live. If it names none, use the agent instructions, the README and any plan or notes documents at the root.

## 2. Brief a fresh subagent

Start one fresh subagent. Give it:

- [brief.md](brief.md), word for word
- the plan: the sprint file, the spec, or the eval plan
- the context files from step 1, by path

Never give it your reasoning, the conversation, or what you think is wrong with the plan.

## 3. Act on the report

- **Approve:** go ahead.
- **Cut or redirect:** apply every finding you agree with. For a finding you disagree with, write one line on why. Do not argue past one round: findings you still disagree with go to the user as a short list, each with the critic's point and yours, and you wait only on those.
- **A goal or measure the user set:** never change it, even when you agree with the critic. Put the finding on the user's list with both points.
- Tell the user in one line what the critic changed. Do not stop for their approval of cuts you applied.

## 4. Keep it learning

When a project records a planning failure the critic did not catch, propose an edit to brief.md that adds or sharpens a question for it. Phrase the question generally: never quote the project's private details. If the project keeps a replay eval for the critic (past plans with their known problems), run it before merging the edit and confirm it catches at least as much as before.
