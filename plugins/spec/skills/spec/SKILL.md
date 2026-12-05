---
name: spec
description: A short spec in docs/specs/ for a change that other work builds on - a schema or record format, a storage layout, a shared module's API, a migration, a public route - written before the code, with the tests that define done. Use when the user asks for a spec, and offer one in a line before such a change. Other changes skip it.
---

# Spec

Write a spec only for a change other work builds on, or when the user asks. Everything else: do the work, tests first wherever there is behavior to test, and have it checked by someone other than its author before it merges.

A spec is `docs/specs/SPEC-YYYY-MM-DD-<slug>.md`, from [spec-template.md](spec-template.md). It says: the goal; what it touches; new or changed interfaces as signatures; the tests that prove it, one Given/when/then line each, plus what no test covers; and any open questions for the user.

- The user approves the spec once, and that approves its tests. The tests are committed before the code.
- Approved tests are the standard: never weaken one to make the code pass. A test that turns out wrong goes to the user.
- Keep commits small, and record any departure from the spec under Deviations.
- It is done when its tests and the project's suite pass. Mark it Done and leave it as the record.
