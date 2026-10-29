---
name: jj-repos
description: "Work with jj (Jujutsu) repositories: fetch, create bookmarks, and create workspaces."
---

# jj-repos

## When to Use This Skill

Use this skill when you need to interact with a repository managed by Jujutsu (jj). Always check for a `.jj` directory at the repo root first — if present, the repo is jj-managed and this skill applies. If not, use the `git-repos` skill instead.

## Inputs

- **repo_path** (required): Absolute path to the jj repository.
- **bookmark_name** (optional): Name for a new bookmark (loosely similar to a git branch).
- **parent_revision** (optional): Revision to base a new bookmark on. Defaults to `main` when starting from scratch.
- **workspace_path** (optional): Path where a new jj workspace should be created (equivalent of a git worktree).

## Steps

### Fetch / update from remote

```
jj -R <path/to/repo> git fetch
```

### Create a bookmark

```
jj -R <path/to/repo> bookmark create -r <parent_revision> <bookmark_name>
```

If starting from scratch, use `main` as the `parent_revision`. Otherwise, use the name of the revision you are starting from.

### Create a workspace

```
jj workspace add -R <path/to/repo> --color never --revision <bookmark_name> ~/workspace/wip/<feature_name>/
```

## Examples

```bash
# Fetch latest from remote
jj -R /Users/me/workspace/koyeb/api.koyeb.com git fetch

# Create a bookmark from main
jj -R /Users/me/workspace/koyeb/api.koyeb.com bookmark create -r main blallo/KOYEB-1234/my-feature

# Create a workspace for the bookmark
jj workspace add -R /Users/me/workspace/koyeb/api.koyeb.com --color never --revision blallo/KOYEB-1234/my-feature ~/workspace/wip/KOYEB-1234/
```

## Edge Cases

- **Repo is git-managed:** If there is no `.jj` directory at the repo root, do not use jj commands. Use the `git-repos` skill instead.
- **Bookmark already exists:** `jj bookmark create` will fail if the bookmark name is taken. Check with `jj bookmark list` first, or pick a different name.
- **Workspace path already exists:** `jj workspace add` will fail if the target directory is not empty. Choose a different path or clean up the existing directory.
- **Uncommitted changes:** jj workspaces share the same underlying repo. Changes in one workspace are visible in others — be mindful when switching between workspaces.
