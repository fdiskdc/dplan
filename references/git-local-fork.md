# Local copy and Git baseline

This reference defines the local "agent fork" used by DPLAN. It is a complete
filesystem copy with its existing Git database, not a GitHub fork and not a Git
worktree sharing the source repository.

## Source inspection before approval

Record, without changing the source:

```bash
git -C "<source>" rev-parse --show-toplevel
git -C "<source>" status --porcelain=v2 --branch
git -C "<source>" remote -v
git -C "<source>" branch --show-current
git -C "<source>" rev-parse HEAD
git -C "<source>" submodule status
```

Visibility and GitHub fork status are `unknown` unless the user or project
configuration supplies a verified value. Presence of `origin` and `upstream`
remotes may be recorded, but it does not prove a GitHub fork relationship.

## Target layout

The planning agent creates:

```text
<target>/
  plans/
    implementation-plan.zh-CN.md
    implementation-plan.en.md
    experiment-manifest.yaml
```

The target is otherwise empty before approval. The implementer later copies the
source into this target without replacing DPLAN's `plans/` content.

## Copy requirements after approval

- Copy the full working tree, including hidden files and `.git`.
- Preserve tracked modifications and untracked files.
- Do not alter the source to make it clean.
- Preserve DPLAN's planning files.
- If the source already contains `plans/`, import it under
  `plans/source-import/<timestamp>/` or another approved non-conflicting path.
- Do not copy system sockets, device files, mount points, or accidental loops.
- Do not follow directory symlinks into unrelated filesystems; record symlink
  targets instead.
- Verify file counts, Git HEAD, dirty state, and plan files after copying.

Choose a copy method after checking the local tools and filesystem behavior.
Whatever method is chosen must preserve modes where relevant and must be stated
in both plans. Do not assume that `Rsync`, GNU `cp`, or GNU `tar` exists.

## Local Git record

Use `plans/git-baseline.json` to capture at least:

```json
{
  "source_path": "<absolute-path>",
  "target_path": "<absolute-path>",
  "source_branch": "<branch-or-null>",
  "source_head": "<sha>",
  "remotes": [{"name": "<name>", "url": "<url>"}],
  "visibility": "unknown",
  "fork_status": "unknown",
  "status_porcelain_v2": "<text>",
  "tracked_diff": "<path-to-patch>",
  "untracked_files": ["<relative-path>"],
  "submodules": ["<status-line>"],
  "copy_method": "<method>",
  "target_branch": "<branch>"
}
```

The plan may require `record-only` or `local-commits`. Never change that policy
without user approval. Even with `local-commits`, never stage or commit files
beyond the approved scope.

Forbidden in this Skill:

```text
gh repo fork
git remote add
git remote set-url
git fetch
git pull
git push
network clone
```

## Source-immutability checks

Before execution, after copying, and during review, compare the source's branch,
HEAD, remotes, status, and relevant file hashes. A downstream agent must not
claim source preservation without evidence.
