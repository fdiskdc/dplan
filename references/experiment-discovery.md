# Project-defined experiment discovery

DPLAN does not have a built-in experiment stage, label, or count.

## Search order

Inspect the project's own sources in this order:

1. Explicit configuration files and experiment registries.
2. README, runbooks, and design notes.
3. Training, evaluation, benchmark, and orchestration scripts.
4. Existing project plans and prior verification reports.
5. Test fixtures that declare executable experiment matrices.

This order is a search strategy, not permission to combine incompatible
definitions. Prefer a single authoritative source when one is identified.

## Resolution rules

- Treat labels such as `S2`, `stage-2`, `suite B`, or `ablation` as project
  vocabulary only.
- Resolve each experiment's exact ID, configuration, working directory,
  command, inputs, outputs, metrics, acceptance criteria, and required
  environment.
- Preserve the project's count. Zero, one, three, four, or more are all valid.
- If the user names a subset, require an exact match and record that selection.
- If definitions conflict or the count cannot be resolved, do not execute a
  partial set. Return to the user with the competing sources.
- If no experiment is defined, record `experiments: none`. Finish after code
  changes and strict smoke verification; do not invent a substitute run.

## Manifest requirements

Write `plans/experiment-manifest.yaml` only after resolving the set. Each run
must include:

```yaml
- id: "<stable project ID>"
  definition_source: "<path and key or line>"
  config: "<path>"
  cwd: "<path>"
  command: "<argv or shell command>"
  inputs: ["<path>"]
  outputs: ["<path>"]
  metrics: ["<metric>"]
  acceptance: "<observable pass condition>"
  environment: "<environment/checkpoint details>"
  tmux:
    session: "<existing-session-or-null>"
    window: "<new-window-name>"
  log: "<path>"
```

The plan must distinguish a command copied from the project from a command
proposed by DPLAN. Proposed commands require explicit review and must still be
traceable to the project's configuration.

## Execution gate

All experiments are blocked until:

1. The plan is approved and hash-verified.
2. The target copy and local Git baseline are verified.
3. Static checks pass.
4. The strict smoke test passes.

For long-running runs, use a fresh window in an existing tmux session when the
project requires tmux. Confirm the session and window are unused, assign a
unique log, launch, capture the pane, and verify the foreground process. If no
existing session is available, ask before creating one.
