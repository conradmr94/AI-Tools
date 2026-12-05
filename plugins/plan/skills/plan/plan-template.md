# Plan YYYY-MM-DD

## Goal

One sentence: what is true when this plan closes that was not true when it opened, and how that is measured.

- Opened: YYYY-MM-DD. Budget: $N total for agents and paid runs.

## Tasks

### Must

- [ ] **E1** (Agent) Task, linking the document that owns its outcome. Branch: `e1-name`. Touches: `path/`. Done when: something another person could check.
- [ ] **E2** (Agent) A task that changes something other work builds on. Only after E1. Branch: `e2-name`. Touches: `path/`. Done when: T1 and T2 pass.
  - Interfaces: `answer(id: ThingId, requester: UserId) -> Result<Answer, "not_requester">`
  - Tests (written first), run with `Run: <command>`:
    - **T1** Given <state>, when <action>, then <result>. `path/to/test` › `test name`.
    - **T2** Given …, when …, then …. `path/to/test` › `test name`.
  - Not covered: <behavior>, and how it is checked instead.

### Stretch

- [ ] **E3** (Agent) Task. Branch: `e3-name`. Touches: `path/`. Done when: checkable outcome.

## Parallel plan

- **Wave 1:** E1, E3.
- **Wave 2:** E2 (needs E1).
- **Blocked:** tasks waiting on a decision, with its id.

## Decisions needed

- **D1 (blocks E3)** The question. Options: (a) …; (b) …. Recommendation: (a), because why.

## Carry-over

Unfinished tasks from the previous plan, with their new ids, or "None."

## Retrospective

Filled in when the plan closes.
