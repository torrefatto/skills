---
name: gh-pr
description: Create pull requests with gh, including stacked PRs with --base.
---

# gh-pr

## When to Use This Skill

Use this skill when you need to create a pull request on GitHub using the `gh` CLI. This skill covers PR creation only — for repository setup (branches, bookmarks, worktrees), use the `git-repos` or `jj-repos` skills first.

## Inputs

- **title** (required): PR title. Convention: `[<TICKET>] <short description>` (e.g. `[KOYEB-1234] Add retry logic for webhook delivery`).
- **head** (required): The branch or bookmark name containing the changes (e.g. `blallo/KOYEB-1234/my-feature`).
- **body** (optional): PR description body. Include context, changes made, and any testing notes.
- **base** (optional): Target branch for the PR. Defaults to the repository's default branch (usually `main`). Required for stacked PRs.
- **draft** (optional): Whether to create the PR as a draft. Defaults to `true` — PRs should always be created as drafts unless explicitly told otherwise.

## Steps

### Create a PR targeting the default branch

```
gh pr create --title <PR_title> --head <branch_name/bookmark_name> --draft --body <PR_body>
```

### Create a stacked PR (targeting a non-default branch)

```
gh pr create --title <PR_title> --head <branch_name/bookmark_name> --base <target_branch> --draft --body <PR_body>
```

Always add `--base <target_branch>` when creating a stacked PR.

## Examples

```bash
# Simple PR to main
gh pr create --title "[KOYEB-1234] Add retry logic for webhook delivery" --head blallo/KOYEB-1234/retry-logic --draft --body "Adds exponential backoff retry for failed webhook deliveries."

# Stacked PR targeting another feature branch
gh pr create --title "[KOYEB-1235] Add metrics for retry logic" --head blallo/KOYEB-1235/retry-metrics --base blallo/KOYEB-1234/retry-logic --draft --body "Adds Prometheus metrics for webhook retry attempts."
```

## Edge Cases

- **PR already exists for the branch:** `gh pr create` will fail with a message indicating a PR already exists. Use `gh pr view <branch_name>` to see the existing PR, or `gh pr edit` to update it.
- **Not authenticated:** If `gh` is not authenticated, it will prompt for login. Run `gh auth login` first if needed.
- **Wrong repository:** Make sure you are running `gh pr create` from within the correct repository directory, or use `gh pr create --repo <owner>/<repo>` to target a specific repo.
- **Draft PRs:** Always create PRs as drafts (`--draft`) unless the user explicitly asks for a ready-for-review PR. The user will review and mark them ready.
