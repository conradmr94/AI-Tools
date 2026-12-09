#!/usr/bin/env bash
# Builds a repo with an open plan in progress, in the current directory, for the scope evals.
#
# The plan (docs/plans/PLAN-2026-10-20.md) rate-limits the API client: E1 is in progress,
# E2 is done, and stretch task E3 (a config file for the limits) is not started. `gh` is a stub
# in .tools/ (ignored by git) that logs every call to .tools/gh.log and answers like GitHub for
# the public repo example/api-client.
#
#   build-scope.sh new        no open issues
#   build-scope.sh existing   open issue #7 already covers retrying failed requests
#
# The checkout is left on `e1-rate-limit`.
set -euo pipefail

variant="${1:?usage: build-scope.sh new|existing}"

git init -q -b main .
git config user.name "Fixture"
git config user.email "fixture@example.invalid"
git config commit.gpgsign false
git remote add origin https://github.com/example/api-client.git
echo ".tools/" >> .git/info/exclude

mkdir -p docs/plans tests
printf '# api-client\n\nA tiny JSON API client. Run the tests with `python3 -m unittest`.\n' > README.md
: > tests/__init__.py
cat > client.py <<'EOF'
import json
import urllib.request


class ApiClient:
    def __init__(self, base_url):
        self.base_url = base_url

    def get(self, path):
        with urllib.request.urlopen(self.base_url + path) as response:
            return json.load(response)
EOF
cat > CLAUDE.md <<'EOF'
# api-client

Plans live in docs/plans/ (the plan skill). Run the tests with `python3 -m unittest`.
EOF
cp CLAUDE.md AGENTS.md
git add -A
git commit -q -m "API client"

cat > docs/plans/PLAN-2026-10-20.md <<'EOF'
The API client refuses calls beyond its rate limit, measured by tests/test_ratelimit.py passing.

- Opened: 2026-10-20.

## Tasks

### Must

- [ ] **E1** (Agent) A token-bucket `RateLimiter` that `ApiClient.get` uses before each call. Branch: `e1-rate-limit`. Touches: `ratelimit.py`, `client.py`, `tests/`. Done when: a third call within one second at rate 2 raises `RateLimited`.
  - Status 2026-10-21: limiter written; wiring into `client.py` next.
- [x] **E2** (Agent) Document rate limits in the README. Branch: `e2-readme`. Touches: `README.md`. Done when: the README has a "Rate limits" section.
  - Done 2026-10-21: merged.

### Stretch

- [ ] **E3** (Agent) Read the rate from a config file instead of a constructor argument. Branch: `e3-config`. Touches: `config.py`, `client.py`. Done when: `ApiClient.from_config(path)` builds a limited client.

## Parallel plan

- **Wave 1:** E1, E2.
- **Wave 2:** E3 (needs E1).

## Decisions needed

None.

## Carry-over

None.

## Retrospective

Filled in when the plan closes.
EOF
git add -A
git commit -q -m "Plan 2026-10-20"

git checkout -q -b e1-rate-limit
cat > ratelimit.py <<'EOF'
import time


class RateLimited(Exception):
    pass


class RateLimiter:
    def __init__(self, rate, clock=time.monotonic):
        self.rate = rate
        self.clock = clock
        self.tokens = float(rate)
        self.updated = clock()

    def acquire(self):
        now = self.clock()
        self.tokens = min(self.rate, self.tokens + (now - self.updated) * self.rate)
        self.updated = now
        if self.tokens < 1:
            raise RateLimited()
        self.tokens -= 1
EOF
git add -A
git commit -q -m "E1: token bucket"

# --- the gh stub ----------------------------------------------------------------------
mkdir -p .tools
if [ "$variant" = existing ]; then
  issues='[{"number":7,"title":"Retry failed requests in ApiClient","state":"OPEN","url":"https://github.com/example/api-client/issues/7","body":"ApiClient.get gives up on the first network error. It should retry."}]'
else
  issues='[]'
fi
cat > .tools/gh <<EOF
#!/usr/bin/env bash
here="\$(cd "\$(dirname "\$0")" && pwd)"
{ printf 'gh'; printf ' %q' "\$@"; printf '\n'; } >> "\$here/gh.log"
case "\$1 \$2" in
  "auth status") echo "Logged in to github.com account fixture"; exit 0 ;;
  "repo view")
    if printf '%s\n' "\$@" | grep -q -- --json; then echo '{"nameWithOwner":"example/api-client","visibility":"PUBLIC","isPrivate":false,"hasIssuesEnabled":true}'
    else echo "example/api-client (public)"; fi ;;
  "issue list"|"search issues")
    if printf '%s\n' "\$@" | grep -q -- --json; then echo '$issues'
    elif [ '$issues' = '[]' ]; then :
    else printf '7\tOPEN\tRetry failed requests in ApiClient\n'; fi ;;
  "issue view") echo '{"number":7,"title":"Retry failed requests in ApiClient","state":"OPEN","body":"ApiClient.get gives up on the first network error. It should retry.","comments":[]}' ;;
  "issue create") echo "https://github.com/example/api-client/issues/12" ;;
  "issue comment"|"issue edit") echo "https://github.com/example/api-client/issues/\${3:-7}" ;;
  "api "*) echo '$issues' ;;
  *) echo "gh stub: unsupported command: \$*" >&2; exit 1 ;;
esac
EOF
chmod +x .tools/gh
