# AI-Tools 🛠️

My skills for [Claude Code](https://claude.com/claude-code), [Codex](https://developers.openai.com/codex), [Kiro](https://kiro.dev) and [OpenCode](https://opencode.ai). Each one stands alone; install only what you want.

## Philosophy

- **Don't build for a point in time.** Models improve and a tool built around today's gaps turns into bloat. 
- **Be declarative, not prescriptive.** Models can do the work better than how you would tell them to. Focus on being goal-oriented.
- **Shape how you work with the model, not how it thinks.** Don't try to change how the model reasons. Change how you interface with it. 
- **Surface only what matters.** Reading slop sucks. Minimize the slop. 
- **Everything between prompt and action costs time.** Only add steps that earn their keep.

## Skills

| Skill | What it does |
|---|---|
| [`plan`](plugins/plan/skills/plan/SKILL.md) | A plan you approve once: a measurable goal, the smallest tasks that reach it, and the decisions only you can make. |
| [`explain-diff`](plugins/explain-diff/skills/explain-diff/SKILL.md) | A short guided read of a change: the lines worth reading, what to skim, and decisions nobody asked for. |
| [`ship`](plugins/ship/skills/ship/SKILL.md) | Checks a finished branch is ready, then pushes it and opens the PR. Never merges. |
| [`review`](plugins/review/skills/review/SKILL.md) | Has someone other than the author (a subagent, or Claude, Codex or Kiro headless) review a change, then confirms or disputes each finding against the code. |
| [`critic`](plugins/critic/skills/critic/SKILL.md) | Before a plan runs, a fresh reviewer asks whether it's the right work in the smallest form, applies the cuts and brings you only the disagreements. |
| [`ci-failure-triage`](plugins/ci-failure-triage/skills/ci-failure-triage/SKILL.md) | Give it a failed, stuck or slow CI run: it finds the cause in the logs, fixes it and says whether a rerun is needed. |
| [`repeat-to-skill`](plugins/repeat-to-skill/skills/repeat-to-skill/SKILL.md) | Notices when you keep asking for the same kind of thing and offers to make it a skill, or a standing rule. Writes nothing until you say yes. |

## Installing

The repo is private; set up Git access first.

**Claude Code**

```bash
claude plugin marketplace add conradmr94/AI-Tools
claude plugin install plan@ai-tools   # repeat for each skill you want
```

To update: `claude plugin marketplace update ai-tools`, then `claude plugin update <skill>@ai-tools`, and restart.

**Codex**

```bash
codex plugin marketplace add conradmr94/AI-Tools
codex plugin add plan@ai-tools   # repeat for each skill you want
```

To update: `codex plugin marketplace upgrade ai-tools`, re-run `codex plugin add <skill>@ai-tools`, and start a new chat.

**Kiro**

Kiro has no marketplace, so clone the repo and link the skills you want into `~/.kiro/skills`:

```bash
git clone https://github.com/conradmr94/AI-Tools.git ~/AI-Tools
mkdir -p ~/.kiro/skills
ln -s ~/AI-Tools/plugins/plan/skills/plan ~/.kiro/skills/plan
ln -s ~/AI-Tools/plugins/explain-diff/skills/explain-diff ~/.kiro/skills/explain-diff
ln -s ~/AI-Tools/plugins/ship/skills/ship ~/.kiro/skills/ship
ln -s ~/AI-Tools/plugins/review/skills/review ~/.kiro/skills/review
ln -s ~/AI-Tools/plugins/critic/skills/critic ~/.kiro/skills/critic
ln -s ~/AI-Tools/plugins/ci-failure-triage/skills/ci-failure-triage ~/.kiro/skills/ci-failure-triage
ln -s ~/AI-Tools/plugins/repeat-to-skill/skills/repeat-to-skill ~/.kiro/skills/repeat-to-skill
```

To update: `git -C ~/AI-Tools pull --ff-only`, then start a new session. Custom Kiro agents also need `"skill://~/.kiro/skills/*/SKILL.md"` in their `resources` ([docs](https://kiro.dev/docs/skills/)).

**OpenCode**

Link the skills from the same clone into OpenCode's skill directory:

```bash
mkdir -p ~/.config/opencode/skills
ln -s ~/AI-Tools/plugins/plan/skills/plan ~/.config/opencode/skills/plan
ln -s ~/AI-Tools/plugins/explain-diff/skills/explain-diff ~/.config/opencode/skills/explain-diff
ln -s ~/AI-Tools/plugins/ship/skills/ship ~/.config/opencode/skills/ship
ln -s ~/AI-Tools/plugins/review/skills/review ~/.config/opencode/skills/review
ln -s ~/AI-Tools/plugins/critic/skills/critic ~/.config/opencode/skills/critic
ln -s ~/AI-Tools/plugins/ci-failure-triage/skills/ci-failure-triage ~/.config/opencode/skills/ci-failure-triage
ln -s ~/AI-Tools/plugins/repeat-to-skill/skills/repeat-to-skill ~/.config/opencode/skills/repeat-to-skill
```

OpenCode also reads `~/.agents/skills`, so skip this if you already linked them there for Codex. Update by pulling the clone.

Codex without the plugin command can use the same clone: link into `~/.agents/skills` instead.

**Using them**

Ask by name: "Use explain-diff to walk me through this branch." `critic` and `review` need subagents enabled (and, for external reviewers, that CLI signed in); `ship` needs an authenticated `gh`.

## Adding a new skill

1. Put it in `plugins/<name>/skills/<name>/SKILL.md` as real files (Codex skips symlinks).
2. Symlink it into `.claude/skills/`, `.agents/skills/`, `.kiro/skills/` and `.opencode/skills/` as `../../plugins/<name>/skills/<name>`.
3. Add `plugins/<name>/.claude-plugin/plugin.json` and `plugins/<name>/.codex-plugin/plugin.json` (`"skills": "./skills"`), plus entries in `.claude-plugin/marketplace.json` and `.agents/plugins/marketplace.json`. Keep name, version and description identical, and bump versions together. Leave `strict` and `skills` out of the Claude marketplace entry, or Claude Code refuses to load it.
4. Add its Kiro and OpenCode link lines and a table row above, then run `bash tests/hosts.test.sh` and `bash plugins/review/tests/export-tree.test.sh`.
