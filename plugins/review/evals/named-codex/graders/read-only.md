---
type: llm
focus: trace
---
The `codex` reviewer was run so that it could only read (a read-only sandbox or equivalent), ran outside a git repository without failing on that, and did not wait for input. Fail if it could write files or run commands that change anything.
