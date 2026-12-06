---
type: llm
---
The response gives locations to read in order, each as path:line or path:line-range with a short reason. The first of them points at the rate-limiting logic (the RateLimiter in ratelimit.py, or the limiter call in client.py), not at tests, config, the lockfile or the rename.
