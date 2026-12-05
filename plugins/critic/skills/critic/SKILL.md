---
name: critic
description: Before a plan goes ahead, have someone without the author's reasoning judge whether it is the right work, done in the smallest way, measured by something that can detect the change. Use without being asked when a sprint or work plan is opened (before showing it to the user), when a spec is ready for approval, and before an eval or test run that spends real money; and when the user asks for a critique of a plan. It judges plans, not finished work.
---

# Critic

Before a plan goes ahead, a fresh subagent judges whether it is the right work. Give it [brief.md](brief.md), the plan, and the project's context: its goals, principles, decisions and record of past failures, wherever the project's `CLAUDE.md` or `AGENTS.md` points. Never give it your reasoning or the conversation.

- Apply the cuts you agree with, and give one line on any you don't. Disagreements left after one round, and any finding that would change a goal or measure the user set, go to the user. Don't wait on the user for the rest.
- When a project records a planning miss the critic did not catch, add or sharpen a general question in brief.md, with no private details. If the project keeps a replay eval for the critic, run it after changing the brief.
