---
name: repeat-to-skill
description: >-
  Notice when the user keeps asking for the same kind of thing and propose a skill (or a standing rule) that would cover it, so they stop having to say it. Use without being asked when the user has given the same kind of instruction, correction or request about three times in this session, or twice here and it also turns up in their past sessions: the same steps spelled out again, the same "don't do X" correction, the same checklist or output format, the same kind of task phrased differently. Also use when the user asks "what do I keep asking you?", "should this be a skill?", "make a skill out of this", or wants their recent prompts mined for skill ideas.
---

# Repeat to skill

The user should only have to explain a thing once. When they find themselves saying it again, the useful move is to offer to make it permanent, briefly, at a moment that doesn't derail the work.

## What counts as a repeat

Same intent, not same words. "Keep the commit short", "one-line commit message please" and "why is the commit message a paragraph?" are one repeat. Typical shapes:

- a procedure the user walks through again ("check the logs, find the step, fix it, tell me if a rerun is needed")
- a correction that keeps coming back ("don't summarize the diff, just show me the lines")
- a recurring kind of task with its own expectations (triaging a link, writing up a release, cleaning disk space)
- a format or checklist the user keeps restating

Not repeats: "continue", "yes", follow-ups within one ongoing task, or the same request made because the last attempt failed.

## Done means

- The pattern is named in one line, with the user's own instances quoted briefly as evidence (a few words each, not whole prompts).
- Past sessions were checked when they can be read, so the proposal rests on more than this conversation. Read the user's own typed prompts only, for the last 30 days or so, and judge them by meaning: word matching misses most repeats. In Claude Code they are the `type: "user"` entries with string content in `~/.claude/projects/<project>/*.jsonl`, skipping `isMeta` entries and command or system-reminder text; in Codex, the user-role messages in `~/.codex/sessions/YYYY/MM/DD/*.jsonl`, skipping injected context such as AGENTS.md and environment blocks. On other hosts, use the session store if it is easy to find, otherwise go on with this session alone and say so.
- What already exists was checked first. If an installed skill should have caught this, the proposal is a sharper description or a fix for that skill, not a new one. If an instruction file or memory already says it and the user still has to repeat it, say that it is being ignored or unclear, and propose fixing that.
- The right home was chosen. A standing preference or constraint ("always…", "never…", "keep it short") becomes a line in CLAUDE.md, AGENTS.md or memory, not a skill. A skill is for a kind of task with its own trigger, steps and finish line.
- The proposal is short: the name (one that does not collide with the host's built-in commands or an installed skill), when it triggers in the user's own phrasings, what done means, what it never does, and where it would be written. Then one question: write it?
- Nothing is written until the user says yes. On yes, write it where the user's skills live: in a skills repository, follow its own instructions for adding a skill; otherwise `~/.claude/skills/<name>/SKILL.md`, `~/.agents/skills/<name>/SKILL.md` or the host's equivalent. Then use it the next time the pattern comes up.

## Never

- Interrupt a task in progress. Raise it when the current piece of work is finished, at the end of a turn.
- Propose from a single instance, or propose the same pattern again in a session after the user declined it.
- Propose more than one or two things at once. When mining past sessions on request, rank by how often and how recently the pattern appears and stop at the few strongest.
- Quote secrets, credentials or other people's private details from transcripts, or send transcript content anywhere outside this machine.
- Write, edit or install a skill, or change an instruction file, without the user's yes.
