---
name: git-repos
description: "Work with git repositories: fetch, create branches, and create worktrees."
---

# git-repos

## When to Use This Skill

Use this skill when you need to interact with a repository managed by git. Always check for a `.jj` directory at the repo root first — if present, the repo is jj-managed and you should use the `jj-repos` skill instead. If there is no `.jj` directory, assume git.

## Inputs

- **repo_path** (required): Absolute path to the git repository.
- **branch_name** (optional): Name for a new branch.
- **worktree_path** (optional): Path where a new git worktree should be created.

## Steps

### Fetch / update from remote

```
git -C <path/to/repo> fetch
```

### Create a branch

```
git -C <path/to/repo> switch -c <branch_name>
```

### Create a worktree

```
git -C <path/to/repo> worktree add ~/wip/<feature_name>/ <branch_name>
```

## Examples

```bash
# Fetch latest from remote
git -C /Users/me/workspace/koyeb/ansible fetch

# Create a branch
git -C /Users/me/workspace/koyeb/ansible switch -c blallo/KOYEB-1234/my-feature

# Create a worktree for the branch
git -C /Users/me/workspace/koyeb/ansible worktree add ~/workspace/wip/KOYEB-1234/ blallo/KOYEB-1234/my-feature
```

## Edge Cases

- **Repo is jj-managed:** If there is a `.jj` directory at the repo root, do not use git commands. Use the `jj-repos` skill instead.
- **Branch already exists:** `git switch -c` will fail if the branch name is taken. Check with `git branch --list <branch_name>` first, or pick a different name.
- **Worktree path already exists:** `git worktree add` will fail if the target directory is not empty. Choose a different path or clean up the existing directory.
- **Detached HEAD:** If the repo is in a detached HEAD state, create a branch before making changes.
