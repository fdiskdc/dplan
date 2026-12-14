# DPLAN

DPLAN means **Dual Plan**. It is a portable Agent Skill for approval-gated
research-code changes.

The planning agent inspects a named source project and writes:

- a Chinese plan for human review;
- an English plan for the downstream implementation agent; and
- an experiment manifest only when the project itself defines experiments.

The source remains immutable. Implementation happens only after explicit
approval, in a complete local copy that retains `.git`, uncommitted changes, and
untracked files. Git is local-only: DPLAN never creates a GitHub fork, changes a
remote, fetches, pulls, or pushes.

## Safety model

- PLAN mode creates a target directory and `plans/` only.
- No project code is copied or changed until the user approves the plan.
- The target never replaces an existing directory.
- Git operations are local; remote visibility and fork status are never assumed.
- Smoke tests must pass before any experiment starts.
- Experiment names and counts come only from project-defined configuration,
  documentation, scripts, or plans. `S2` and a fixed count of four are not
  built-in assumptions.
- A project with no declared experiments completes after implementation and
  smoke verification.

## Install

Clone the public repository once per machine, then link it into the skill
directory used by each agent:

```bash
git clone https://github.com/fdiskdc/dplan.git "$HOME/src/dplan"
"$HOME/src/dplan/scripts/install.sh" --all
```

Supported link targets:

| Agent | Skill directory |
| --- | --- |
| Codex | `${CODEX_HOME:-$HOME/.codex}/skills` |
| Claude Code | `$HOME/.claude/skills` |
| Cursor | `$HOME/.cursor/skills` |

Use individual flags instead of `--all`:

```bash
"$HOME/src/dplan/scripts/install.sh" --codex
"$HOME/src/dplan/scripts/install.sh" --claude --cursor
```

Install into a custom skills directory:

```bash
"$HOME/src/dplan/scripts/install.sh" --dir "$HOME/.agents/skills"
```

The installer creates only local symlinks. It does not overwrite a real
directory. `--force` may replace a different existing symlink, but never deletes
a directory.

Restart or refresh the agent after installation so it discovers the skill.

## Update

```bash
git -C "$HOME/src/dplan" pull --ff-only
```

All symlinked installations see the updated files immediately.

## Invocation

Codex can invoke the skill explicitly as:

```text
$dplan prepare a plan for <source-project> to <change>
```

Hosts that do not use the `$skill` syntax may expose the skill through their own
picker or slash-command interface. DPLAN itself remains plan-first regardless of
how the host exposes it.

After reviewing the Chinese plan, approval must be explicit:

```text
Approve the current DPLAN plan and execute it.
```

Use REVIEW mode after implementation:

```text
$dplan review the implementation against the approved plan.
```

## Repository layout

```text
SKILL.md
agents/openai.yaml
assets/
  implementation-plan.zh-CN.md
  implementation-plan.en.md
  experiment-manifest.yaml
  verification-report.md
references/
  experiment-discovery.md
  git-local-fork.md
scripts/
  install.sh
```

## Scope boundary

This repository distributes the Skill only. It must not contain source-project
code, private datasets, credentials, SSH keys, server addresses, or generated
project reports. Source projects may be public or private; DPLAN records
`unknown` unless an explicit verified value is supplied.

Remote Git publication is intentionally outside this Skill. A true GitHub fork
relationship is a remote property and cannot be established by a local copy.
