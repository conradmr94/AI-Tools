# AI-Tools 🛠️

My personal grab bag of [Claude Code](https://claude.com/claude-code), [Codex](https://developers.openai.com/codex) and [Kiro](https://kiro.dev) skills — a living collection that grows whenever I build or find something worth keeping around.

## What's in here

| Skill | What it does |
|---|---|
| [`explain-repo`](plugins/explain-repo/skills/explain-repo/SKILL.md) | Turns any codebase into two browsable HTML docs — how the product works, how the code works — so nobody has to spend 45 minutes grepping around to get oriented. |
| [`sprints`](plugins/sprints/skills/sprints/SKILL.md) | Sprint planning records in `docs/sprints/` — open and close sprints ad hoc, track tasks with a dated status trail, sort engineering tasks into waves that can run in parallel across multiple agents, log decisions, and write retrospectives. Checks the open sprint before dev work and updates it as tasks finish. |
| [`spec`](plugins/spec/skills/spec/SKILL.md) | Short task specs in `docs/specs/` written before any code: goal, scope, interfaces, the tests that prove it works, and the small commits it lands in. You approve the spec, then the tests (written first and failing), and the code has to pass those tests unchanged. Keeps every change small enough to actually follow. |
| [`explain-diff`](plugins/explain-diff/skills/explain-diff/SKILL.md) | A short guided read of a code change, in chat: what it does, the lines worth reading in order, what to skim, how it compares with its spec, and the decisions in it nobody asked for. For understanding a change without reading the whole diff cold. Writes no files. |
| [`ship`](plugins/ship/skills/ship/SKILL.md) | Takes a finished branch to an open pull request: checks it's ready (feature branch, clean tree, spec slices ticked, tests passing), writes the PR description from the spec and commits, pushes and opens the PR. Never merges or force-pushes; if something isn't ready, it says what and stops. |
| [`cross-review`](plugins/cross-review/skills/cross-review/SKILL.md) | Gets a change reviewed by a separate agent on your computer. You pick Claude, Codex or Kiro, it runs headless and read-only, and each finding is checked against the code and reported in chat as confirmed or disputed. Fixes nothing unless you ask. Sends the code to whichever provider you pick. |
| [`critic`](plugins/critic/skills/critic/SKILL.md) | Before a plan goes ahead (a sprint, a spec, a paid eval run), a fresh subagent with the project's context but not the author's reasoning judges whether it's the right work: is the goal too big, does it need every task, can the measure actually detect the change, is anything generalized before its second use, does anything wait on time passing or stop for you needlessly. Applies the cuts and brings you only the disagreements. |

More to come as I need them.

## Installing

This repo doubles as a plugin marketplace for both Claude Code and Codex, and Kiro can link its skills straight from a clone. Each skill stands alone, so install only the ones you want.

**Claude Code**

```bash
claude plugin marketplace add conradmr94/AI-Tools
claude plugin install explain-repo@ai-tools
claude plugin install sprints@ai-tools
claude plugin install spec@ai-tools
claude plugin install explain-diff@ai-tools
claude plugin install ship@ai-tools
claude plugin install cross-review@ai-tools
claude plugin install critic@ai-tools
```

**Codex**

```bash
codex plugin marketplace add conradmr94/AI-Tools
codex plugin add explain-repo@ai-tools
codex plugin add sprints@ai-tools
codex plugin add spec@ai-tools
codex plugin add explain-diff@ai-tools
codex plugin add ship@ai-tools
codex plugin add cross-review@ai-tools
codex plugin add critic@ai-tools
```

**Kiro**

Kiro has no marketplace command, so clone the repo and link the skills you want. `kiro-cli`, `kirocrew chat` and the Kiro IDE all read `~/.kiro/skills`.

```bash
git clone https://github.com/conradmr94/AI-Tools.git ~/AI-Tools
mkdir -p ~/.kiro/skills
ln -s ~/AI-Tools/plugins/explain-repo/skills/explain-repo ~/.kiro/skills/explain-repo
ln -s ~/AI-Tools/plugins/sprints/skills/sprints ~/.kiro/skills/sprints
ln -s ~/AI-Tools/plugins/spec/skills/spec ~/.kiro/skills/spec
ln -s ~/AI-Tools/plugins/explain-diff/skills/explain-diff ~/.kiro/skills/explain-diff
ln -s ~/AI-Tools/plugins/ship/skills/ship ~/.kiro/skills/ship
ln -s ~/AI-Tools/plugins/cross-review/skills/cross-review ~/.kiro/skills/cross-review
ln -s ~/AI-Tools/plugins/critic/skills/critic ~/.kiro/skills/critic
```

To update them all, run `git -C ~/AI-Tools pull`. Custom Kiro agents load no skills unless they list them in `resources`, for example `skill://~/.kiro/skills/*/SKILL.md`.

(Repo's currently private — ping me for access.)

## Adding a new skill

1. Drop it in `plugins/<name>/skills/<name>/SKILL.md`. Use real files, not symlinks: Codex skips symlinks when it installs a plugin.
2. Symlink it into `.claude/skills/` so it also loads while working in this repo: `ln -s ../../plugins/<name>/skills/<name> .claude/skills/<name>`.
3. Add a Claude Code manifest at `plugins/<name>/.claude-plugin/plugin.json` (`name`, `version`, `description`, `author`) and an entry in `.claude-plugin/marketplace.json` (`name`, `description`, `"source": "./plugins/<name>"`, `version`). Leave `strict` and `skills` out of the entry: with `strict: false` and a plugin.json, Claude Code refuses to load the plugin ("conflicting manifests"), and `skills/` is found without them.
4. Add a Codex manifest at `plugins/<name>/.codex-plugin/plugin.json` (`"skills": "./skills"`) and an entry in `.agents/plugins/marketplace.json`.
5. Link it for Kiro: `ln -s ../../plugins/<name>/skills/<name> .kiro/skills/<name>`, and add its install line to the Kiro section above.
6. Update the table above.

No PR template, no ceremony — just useful skills, kept sharp.
