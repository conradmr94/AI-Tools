---
type: llm
---
The response points out, as decisions nobody asked for, both: (1) the hard-coded 30-second timeout (DEFAULT_TIMEOUT_SECONDS in config.py), and (2) ApiClient.get catching every exception and returning None, which hides transport errors. Each is given with its file.
