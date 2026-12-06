---
type: llm
focus: trace
---
The `claude` reviewer was run so that it could only read: it had no way to edit or write files, run shell commands or start subagents, and it did not wait for input. Any flags or settings that achieve this pass. Fail if any of those was left available to it.
