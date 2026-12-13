# AI-Tools 🛠️

My personal grab bag of [Claude Code](https://claude.com/claude-code), [Codex](https://developers.openai.com/codex), [Kiro](https://kiro.dev) and [OpenCode](https://opencode.ai) skills — a living collection that grows whenever I build or find something worth keeping around.

## Philosophy

- **Don't build for a point in time.** Models improve and a tool built around today's gaps turns into bloat. 
- **Be declarative, not prescriptive.** Models can do the work better than how you would tell them to. Focus on being goal-oriented.
- **Shape how you work with the model, not how it thinks.** Don't try to change how the model reasons. Change how you interface with it. 
- **Surface only what matters.** Reading slop sucks. Minimize the slop. 
- **Everything between prompt and action costs time.** Only add steps that earn their keep.

## What's in here

| Skill | What it does |
|---|---|
| [`plan`](plugins/plan/skills/plan/SKILL.md) | Plans you approve once: a goal measured by something that can detect the change, the smallest tasks that reach it (with interfaces and tests written first for anything other work builds on), parallel waves, and the decisions only you can make. Work outside a plan's scope becomes an issue instead of creeping in. Each task ends in a pull request you merge. Checks the open plan before dev work and updates it as tasks finish. |
| [`explain-diff`](plugins/explain-diff/skills/explain-diff/SKILL.md) | A short guided read of a code change, in chat: what it does, the lines worth reading in order, what to skim, how it compares with its plan task, and the decisions in it nobody asked for. Writes no files. |
| [`ship`](plugins/ship/skills/ship/SKILL.md) | Takes a finished branch to an open pull request: checks it's ready (feature branch, clean tree, its plan task's done-when met, tests passing), writes the PR description from the plan task and commits, pushes and opens the PR. Never merges or force-pushes; if something isn't ready, it says what and stops. |
| [`review`](plugins/review/skills/review/SKILL.md) | Has someone other than the author check a change: against its done-when when it has one, otherwise as an open review for bugs. The reviewer is a fresh subagent, the harness's own review, or Claude, Codex or Kiro run headless and read-only in a clean copy of the repo. Each finding is checked against the code and reported as confirmed or disputed. Fixes nothing. |
| [`critic`](plugins/critic/skills/critic/SKILL.md) | Before a plan goes ahead (a new plan, a real eval run; skipped for small plans that are easy to undo), a fresh subagent with the project's context but not the author's reasoning judges whether it's the right work: is the goal too big, does it need every task, can the measure actually detect the change, is anything generalized before its second use, does anything wait on time passing or stop for you needlessly. Applies the cuts and brings you only the disagreements. |
| [`ci-failure-triage`](plugins/ci-failure-triage/skills/ci-failure-triage/SKILL.md) | Hand it a failed, stuck or slow CI run (often just the link): it names the root cause from the run's own logs, fixes it at the source and checks the fix the way the failing step runs, and ends with a rerun verdict and the reason. Never reruns blindly, weakens a check to get to green, or watches the next run unless asked. |
| [`repeat-to-skill`](plugins/repeat-to-skill/skills/repeat-to-skill/SKILL.md) | Notices when you keep asking for the same kind of thing (the same steps, the same correction, the same kind of task) in this session and your past ones, and offers to make it a skill, or a line in your instruction file when it's really a standing rule. Checks whether an existing skill should have caught it first, raises it only between tasks, and writes nothing until you say yes. |

More to come as I need them.

## Installing

This repo doubles as a plugin marketplace for both Claude Code and Codex, and Kiro and OpenCode can link its skills straight from a clone. Each skill stands alone, so install only the ones you want.

All four agents use the same skill files. The examples below use a macOS/Linux shell (or WSL) and require Git and the relevant agent.

**Claude Code**

```bash
claude plugin marketplace add conradmr94/AI-Tools
claude plugin install plan@ai-tools --scope user
claude plugin install explain-diff@ai-tools --scope user
claude plugin install ship@ai-tools --scope user
claude plugin install review@ai-tools --scope user
claude plugin install critic@ai-tools --scope user
claude plugin install ci-failure-triage@ai-tools --scope user
claude plugin install repeat-to-skill@ai-tools --scope user
```

`--scope user` installs for you in every project. Use `--scope project` to share a plugin with everyone in a repository (saved in its `.claude/settings.json`), or `--scope local` for just you in one repository. Update with the same scope you installed with.

To update, refresh the marketplace, then update each plugin you installed:

```bash
claude plugin marketplace update ai-tools
claude plugin update plan@ai-tools --scope user
claude plugin update explain-diff@ai-tools --scope user
claude plugin update ship@ai-tools --scope user
claude plugin update review@ai-tools --scope user
claude plugin update critic@ai-tools --scope user
claude plugin update ci-failure-triage@ai-tools --scope user
claude plugin update repeat-to-skill@ai-tools --scope user
```

Restart Claude Code to apply updates.

**Codex**

```bash
codex plugin marketplace add conradmr94/AI-Tools
codex plugin add plan@ai-tools
codex plugin add explain-diff@ai-tools
codex plugin add ship@ai-tools
codex plugin add review@ai-tools
codex plugin add critic@ai-tools
codex plugin add ci-failure-triage@ai-tools
codex plugin add repeat-to-skill@ai-tools
```

To update, refresh the Git marketplace, then re-add each installed plugin to refresh its cached copy:

```bash
codex plugin marketplace upgrade ai-tools
codex plugin add plan@ai-tools
codex plugin add explain-diff@ai-tools
codex plugin add ship@ai-tools
codex plugin add review@ai-tools
codex plugin add critic@ai-tools
codex plugin add ci-failure-triage@ai-tools
codex plugin add repeat-to-skill@ai-tools
```

Start a new Codex chat after updating. If your CLI has no `plugin` command, use the clone-and-link option below. See the [Codex plugin command reference](https://learn.chatgpt.com/docs/developer-commands).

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
ln -s ~/AI-Tools/plugins/repeat-to-skill/skills/repeat-to-skill ~/.kiro/skills/repeat-to-skill
```

Keep the clone at that path: the links point to its files. If `~/AI-Tools` is already a clone of this repo, reuse it and skip `git clone`. If a link destination already exists, inspect it before replacing it.

To update every linked skill:

```bash
git -C ~/AI-Tools pull --ff-only
```

Start a new Kiro session after updating. Create another link when you want to install a newly introduced skill. Custom Kiro agents need skill entries in their existing `resources` array:

```json
"resources": [
  "skill://.kiro/skills/*/SKILL.md",
  "skill://~/.kiro/skills/*/SKILL.md"
]
```

See [Kiro's skill discovery and custom-agent instructions](https://kiro.dev/docs/skills/).

**OpenCode**

OpenCode has no skill marketplace (`opencode plugin` installs npm packages), so link the skills from the same clone as Kiro into OpenCode's global skill directory.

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

OpenCode also reads `~/.claude/skills` and `~/.agents/skills`. If you already linked skills into `~/.agents/skills` for Codex, OpenCode finds them there; don't link them again here. Skills installed through the Claude or Codex marketplaces live in those tools' caches, which OpenCode doesn't read.

Update with `git -C ~/AI-Tools pull --ff-only`, then start a new OpenCode session. See [OpenCode's skill locations](https://opencode.ai/docs/skills).

**Codex without plugins (clone and link)**

Use the same clone as above and link selected skills into Codex's user skill directory. Choose this route or the Codex plugin route to avoid duplicate skills.

```bash
mkdir -p ~/.agents/skills
ln -s ~/AI-Tools/plugins/plan/skills/plan ~/.agents/skills/plan
ln -s ~/AI-Tools/plugins/explain-diff/skills/explain-diff ~/.agents/skills/explain-diff
ln -s ~/AI-Tools/plugins/ship/skills/ship ~/.agents/skills/ship
ln -s ~/AI-Tools/plugins/review/skills/review ~/.agents/skills/review
ln -s ~/AI-Tools/plugins/critic/skills/critic ~/.agents/skills/critic
ln -s ~/AI-Tools/plugins/ci-failure-triage/skills/ci-failure-triage ~/.agents/skills/ci-failure-triage
ln -s ~/AI-Tools/plugins/repeat-to-skill/skills/repeat-to-skill ~/.agents/skills/repeat-to-skill
```

Update with `git -C ~/AI-Tools pull --ff-only`, then start a new chat. Codex supports [symlinked skills in `~/.agents/skills`](https://learn.chatgpt.com/docs/build-skills).

**Using the skills**

Ask for a skill by name, for example “Use explain-diff to walk me through this branch.” Codex also accepts `$explain-diff`; Claude plugin skills use names such as `/explain-diff:explain-diff`.

For `critic` and independent reviews, enable your host's subagent capability. External reviews require the selected reviewer's CLI installed and signed in. `ship` requires an authenticated GitHub CLI (`gh`); CI triage needs access to the run's logs. Installing a skill does not grant additional tool permissions.

## Updating marketplaces

Refresh the marketplace catalog to discover new plugins and versions:

| Provider | Refresh AI-Tools | Refresh all configured marketplaces |
|---|---|---|
| Claude Code | `claude plugin marketplace update ai-tools` | `claude plugin marketplace update` |
| Codex | `codex plugin marketplace upgrade ai-tools` | `codex plugin marketplace upgrade` |
| Kiro | `git -C ~/AI-Tools pull --ff-only` | Kiro uses the linked clone; it has no marketplace refresh command. |
| OpenCode | `git -C ~/AI-Tools pull --ff-only` | OpenCode uses the linked clone; it has no skill marketplace. |

For Claude and Codex, follow the refresh with the installed-plugin update commands in the installation sections above. For Kiro, OpenCode and Codex's clone-and-link setup, pulling the clone updates the linked skills directly. Newly added skills still need to be installed or linked.

## Adding a new skill

1. Drop it in `plugins/<name>/skills/<name>/SKILL.md`. Use real files, not symlinks: Codex skips symlinks when it installs a plugin.
2. Link it for local discovery in all four agents: `ln -s ../../plugins/<name>/skills/<name> .claude/skills/<name>`, `ln -s ../../plugins/<name>/skills/<name> .agents/skills/<name>`, `ln -s ../../plugins/<name>/skills/<name> .kiro/skills/<name>`, and `ln -s ../../plugins/<name>/skills/<name> .opencode/skills/<name>`. Create these directories first if needed.
3. Add a Claude Code manifest at `plugins/<name>/.claude-plugin/plugin.json` (`name`, `version`, `description`, `author`) and an entry in `.claude-plugin/marketplace.json` (`name`, `description`, `"source": "./plugins/<name>"`, `version`). Leave `strict` and `skills` out of the entry: with `strict: false` and a plugin.json, Claude Code refuses to load the plugin ("conflicting manifests"), and `skills/` is found without them.
4. Add a Codex manifest at `plugins/<name>/.codex-plugin/plugin.json` (`"skills": "./skills"`) and an entry in `.agents/plugins/marketplace.json`. Keep the name, version and description consistent with the Claude manifest and marketplace entry. When a skill changes, bump both manifests and the Claude marketplace version together.
5. Add its install and update commands above, including clone-and-link instructions.
6. Update the table above, then run `bash tests/hosts.test.sh` and `bash plugins/review/tests/export-tree.test.sh`.

No PR template, no ceremony — just useful skills, kept sharp.
