# DPLAN Implementation Plan

- Status: `DRAFT`
- Plan version: `<version>`
- Created: `<YYYY-MM-DD HH:MM:SS timezone>`
- Source: `<absolute-path>`
- Target: `<absolute-path>`
- Approval: `PENDING`

## 1. Objective and scope

### Objective

`<One precise, observable objective.>`

### Non-goals

- `<Explicitly excluded work.>`

### Invariants

- Do not modify the source project.
- Keep every Git operation local.
- Do not create a GitHub fork, change a remote, fetch, pull, or push.
- Record source visibility and fork status as `unknown` unless explicitly
  verified.
- Resolve every experiment name and count only from the project's own sources.

## 2. Source snapshot

| Field | Value |
| --- | --- |
| Source path | `<path>` |
| Branch | `<branch>` |
| HEAD | `<sha>` |
| origin | `<url-or-none>` |
| upstream | `<url-or-none>` |
| Visibility | `unknown` |
| GitHub fork status | `unknown` |
| Uncommitted changes | `<summary>` |
| Untracked files | `<count-and-summary>` |
| Submodules | `<summary>` |

## 3. Target working copy

- Target directory: `<path>`
- Naming basis: `<slug + timestamp>`
- Pre-copy state: only `plans/`
- Copy scope: complete working tree, `.git`, tracked modifications, and
  untracked files
- Source `plans/` handling: `<non-conflicting destination>`
- Local branch: `<branch>`
- Git policy: `record-only` or `local-commits`

## 4. Work packages

Order these by dependency. Each package must identify files, behavior changes,
and completion evidence.

### WP-1 `<name>`

- Purpose:
- Files/modules:
- Required changes:
- Completion evidence:

### WP-2 `<name>`

- Purpose:
- Files/modules:
- Required changes:
- Completion evidence:

## 5. Static checks and strict smoke test

### Static checks

```text
<command>
```

Expected:

```text
<exit code, output, or invariant>
```

### Strict smoke test

Exercise the real entry point with the smallest realistic input. Do not
substitute an import-only check for an executable path.

```text
<command>
```

- Working directory:
- Inputs:
- Expected outputs:
- Required field/format checks:
- Required exit code:
- Stop condition on failure:

## 6. Experiment discovery result

- Result: `none` or `<finite manifest>`
- Authoritative definition: `<path and key/line>`
- Resolved count: `<count>`
- If none: run no experiments; finish after implementation and smoke
  verification.
- If ambiguous: stop before execution and ask the user; do not infer entries.

## 7. Declared experiment runs

Fill this section only for experiments declared by the project. `S2` is a
possible project label, never a DPLAN default.

| ID | Definition source | Config | Working directory | Command | Outputs | Metrics | Acceptance | tmux window | Log |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `<id>` | `<path/key>` | `<config>` | `<cwd>` | `<command>` | `<output>` | `<metric>` | `<condition>` | `<window>` | `<log>` |

Machine-readable contract: `plans/experiment-manifest.yaml`

## 8. Risks and decisions

- `<risk or decision>`

## 9. Acceptance criteria

- [ ] The source project is unchanged, with before-and-after evidence.
- [ ] The target includes the complete `.git`, uncommitted state, and untracked
      files.
- [ ] DPLAN plans are preserved and source plans are retained without conflict.
- [ ] Every Git operation is local; no remote changed.
- [ ] The implementation matches the approved scope.
- [ ] Static checks pass.
- [ ] The strict smoke test passes.
- [ ] Only project-defined experiments run, with matching IDs, count, and
      commands.
- [ ] Every declared experiment has logs, outputs, metrics, and acceptance
      evidence.
- [ ] The report separates verified facts, failures, and unverified claims.

## 10. Report contract

Create `plans/verification-report.md`. Include actual commands, exit codes,
artifact paths, metrics, failures, retries, and unresolved work. The reviewing
agent must verify independently rather than repeat the implementer's claims.

## 11. Approval

Do not execute until the user explicitly approves this exact plan. Any material
change invalidates approval.
