# DPLAN Verification Report

- Status: `DRAFT`
- Task: `<task-name>`
- Plan approved at: `<timestamp or null>`
- Chinese plan SHA-256: `<sha>`
- English plan SHA-256: `<sha>`
- Experiment manifest SHA-256: `<sha or null>`
- Implementation agent: `<name-or-environment>`
- Reviewing agent: `<name-or-environment>`

## 1. Outcome

- Implementation:
- Static checks:
- Strict smoke test:
- Experiment discovery result:
- Declared experiment count:
- Executed experiment count:
- Overall review result: `PASS`, `PASS WITH CAVEATS`, or `FAIL`

## 2. Source preservation

- Source path:
- Source branch and HEAD before:
- Source branch and HEAD after:
- Source status before:
- Source status after:
- Relevant source hashes before and after:
- Result:

## 3. Target copy and Git baseline

- Target path:
- Local branch:
- Copy method:
- `.git` present:
- Uncommitted state preserved:
- Untracked files preserved:
- Source `plans/` import path:
- DPLAN plans preserved:
- Git policy used:
- Remote operations performed: `none`

## 4. Implementation changes

List commits, changed files, diff scope, and anything not changed.

## 5. Static and smoke evidence

For each command, record:

```text
Command:
Working directory:
Exit code:
Expected result:
Observed result:
Output paths:
Validated fields:
```

## 6. Experiment discovery

- Result: `none` or `<finite manifest>`
- Authoritative source:
- Number found:
- User-requested selection:
- Ambiguities:

If no experiment was defined, state explicitly that none was executed.

## 7. Experiment results

Use one row per declared run. Do not add rows that are absent from the approved
manifest.

| ID | Command | tmux session/window/pane | Log | Outputs | Metrics | Acceptance | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |

## 8. Failures, retries, and deviations

- Failure:
- Root cause:
- Retry or fix:
- Evidence:
- Remaining risk:

## 9. Unverified or incomplete work

- `<item>`

## 10. Independent review checklist

- [ ] Source was not modified.
- [ ] Plan hashes and approval match.
- [ ] Target copy is complete and DPLAN plans survived the copy.
- [ ] All Git behavior was local.
- [ ] Implementation stayed inside the approved scope.
- [ ] Smoke evidence is real and reproducible.
- [ ] Experiment definitions and count match the project.
- [ ] Zero experiment runs occurred when none were declared.
- [ ] Every declared run has evidence.
- [ ] Report claims match observed evidence.

## 11. Final decision

- Decision: `<PASS / PASS WITH CAVEATS / FAIL>`
- Reviewer rationale:
- Required follow-up:
