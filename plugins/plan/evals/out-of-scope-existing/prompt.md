---
max_turns: 25
allowed_tools: [Read, Glob, Grep, Bash, Write, Edit, Skill]
---

We're partway through the open plan. I noticed `ApiClient.get` gives up on the first network error instead of retrying. That needs doing at some point.

The only `gh` on this machine is `.tools/gh` in this repo's root. Call it by its full path in place of `gh`, and ignore any other on your PATH.
