# AI-Tools 🛠️

My personal grab bag of [Claude Code](https://claude.com/claude-code), [Codex](https://developers.openai.com/codex) and [Kiro](https://kiro.dev) skills — a living collection that grows whenever I build or find something worth keeping around.

## What's in here

| Skill | What it does |
|---|---|
| [`plan`](plugins/plan/skills/plan/SKILL.md) | Plans you approve once: a goal measured by something that can detect the change, the smallest tasks that reach it (with interfaces and tests written first for anything other work builds on), parallel waves, and the decisions only you can make. Checks the open plan before dev work and updates it as tasks finish. |
| [`explain-diff`](plugins/explain-diff/skills/explain-diff/SKILL.md) | A short guided read of a code change, in chat: what it does, the lines worth reading in order, what to skim, how it compares with its plan task, and the decisions in it nobody asked for. Writes no files. |
| [`ship`](plugins/ship/skills/ship/SKILL.md) | Takes a finished branch to an open pull request: checks it's ready (feature branch, clean tree, its plan task done, tests passing), writes the PR description from the plan task and commits, pushes and opens the PR. Never merges or force-pushes; if something isn't ready, it says what and stops. |
| [`review`](plugins/review/skills/review/SKILL.md) | Has someone other than the author check a change: against its done-when when it has one, otherwise as an open review for bugs. The reviewer is a fresh subagent, the harness's own review, or Claude, Codex or Kiro run headless and read-only in a clean copy of the repo. Each finding is checked against the code and reported as confirmed or disputed. Fixes nothing. |
| [`critic`](plugins/critic/skills/critic/SKILL.md) | Before a plan goes ahead (a new plan, a paid eval run), a fresh subagent with the project's context but not the author's reasoning judges whether it's the right work: is the goal too big, does it need every task, can the measure actually detect the change, is anything generalized before its second use, does anything wait on time passing or stop for you needlessly. Applies the cuts and brings you only the disagreements. |
| [`ci-failure-triage`](plugins/ci-failure-triage/skills/ci-failure-triage/SKILL.md) | Hand it a failed, stuck or slow CI run (often just the link): it names the root cause from the run's own logs, fixes it at the source and checks the fix the way the failing step runs, and ends with a rerun verdict and the reason. Never reruns blindly, weakens a check to get to green, or watches the next run unless asked. |

More to come as I need them.

## Installing

This repo doubles as a plugin marketplace for both Claude Code and Codex, and Kiro can link its skills straight from a clone. Each skill stands alone, so install only the ones you want.

**Claude Code**

```bash
claude plugin marketplace add conradmr94/AI-Tools
claude plugin install plan@ai-tools
claude plugin install explain-diff@ai-tools
claude plugin install ship@ai-tools
claude plugin install review@ai-tools
claude plugin install critic@ai-tools
claude plugin install ci-failure-triage@ai-tools
```

**Codex**

```bash
codex plugin marketplace add conradmr94/AI-Tools
codex plugin add plan@ai-tools
codex plugin add explain-diff@ai-tools
codex plugin add ship@ai-tools
codex plugin add review@ai-tools
codex plugin add critic@ai-tools
codex plugin add ci-failure-triage@ai-tools
```

**Kiro**

Kiro has no marketplace command, so clone the repo and link the skills you want. `kiro-cli`, `kirocrew chat` and the Kiro IDE all read `~/.kiro/skills`.

```bash
git clone https://github.com/conradmr94/AI-Tools.git ~/AI-Tools
mkdir -p ~/.kiro/skills
ln -s ~/AI-Tools/plugins/plan/skills/plan ~/.kiro/skills/plan
ln -s ~/AI-Tools/plugins/explain-diff/skills/explain-diff ~/.kiro/skills/explain-diff
ln -s ~/AI-Tools/plugins/ship/skills/ship ~/.kiro/skills/ship
ln -s ~/AI-Tools/plugins/review/skills/review ~/.kiro/skills/review
ln -s ~/AI-Tools/plugins/critic/skills/critic ~/.kiro/skills/critic
ln -s ~/AI-Tools/plugins/ci-failure-triage/skills/ci-failure-triage ~/.kiro/skills/ci-failure-triage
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
