---
name: personal-linear-todo
description: Manage Leonardo's personal todo/kanban board in the Linear BLL team ("Blallo"). Load whenever the user mentions BLL, their personal Linear board, personal todos, or asks to add, list, update, complete, or prioritize personal tasks in Linear.
---

# Personal Linear Todo Board (BLL)

Leonardo uses the Linear team **BLL** ("Blallo", team key `BLL`, ID `dd5b03cb-a250-4a3a-9cc5-733a766daff6`) as a personal todo/kanban board. This is personal tracking, not team engineering work: keep it lightweight and act without ceremony.

## Scope

- Every task/todo the user mentions in a personal context goes to team **BLL**. Never create personal items in other teams (PER, BLL-adjacent teams, etc.).
- If the user mentions a work item that clearly belongs to one of their work teams, ask or use that team instead; BLL is for personal tasks.
- The Linear connector may need enabling first: if `linear.*` tools fail, call `tools.ui.ask_enable_connector` with the Linear connector ID.

## Board statuses (BLL)

Use the exact status names as `state` in `tools.linear.save_issue`:

| Status | Type | Use for |
|---|---|---|
| Todo | unstarted | Default state for new tasks |
| In Progress | started | Actively working on it |
| Done | completed | Completed tasks |
| Won't do | canceled | Deliberately abandoned |

Use only these four statuses. If the user asks for another status (Backlog, Icebox, Blocked, etc.), pick the closest of the four and say which one you chose.

## Creating tasks

- `tools.linear.save_issue` with `team: "BLL"`, `title`, `state: "Todo"` (unless the user says otherwise), `assignee: "me"`.
- Title in title case, short and actionable. Put details in `description` as Markdown.
- Set `priority` on every task: 1=Urgent, 2=High, 3=Medium, 4=Low. Infer it from the user's wording or the `dueDate` (near deadline → higher priority). If it is not clear from either, ask the user which priority to set before creating or updating the task. It must never be left unset.
- Add labels with `addLabels` if the user names a category; do not invent labels.
- Bulk creation: when the user gives several tasks, create them all (parallel calls are fine).

## Reading the board

- "What's on my board" / "my todos": `tools.linear.list_issues` with `team: "BLL"`, `assignee: "me"`, excluding Done/Won't do unless asked. Group by status in the answer.
- Show only `id`, `title`, `state`/`status`, `priority`, `dueDate` fields unless more is requested.
- For a single task, `tools.linear.get_issue` by ID or identifier (e.g., BLL-12) or `list_issues` with `query`.

## Updating tasks

- Identify the issue by identifier or search, then `tools.linear.save_issue` with `id`.
- Natural-language mapping: "done/done with X" → state Done; "start X" → In Progress; "drop X" → Won't do.
- Editing details: use the `patch` ops for small edits, full `description` for rewrites.
- Never delete issues; use Won't do / Canceled instead.
- Add notes via `tools.linear.save_comment` when the user wants to log progress on a task.

## Prioritizing / planning

- Daily/weekly review requests: list open issues sorted by priority then due date, flag overdue ones, and suggest a top 3.
- Multi-step plans: create a parent issue with sub-issues (`parentId`) only if the user asks for structure; otherwise keep a flat list.

## Output style

- Confirm each mutation briefly, with the issue identifier and link (`url` field) when available.
- Summarize boards compactly in chat (grouped by status); do not create canvases or files unless asked.

---

## Notes for use outside Vibe Work

This file was authored for Vibe Work, whose agent calls Linear through built-in `tools.linear.*` functions. In another tool (e.g. the Vibe CLI), replace those references with your available Linear access method:

- `tools.linear.save_issue` → Linear API `issueCreate`/`issueUpdate` mutations (GraphQL, <https://developers.linear.app>) or an MCP Linear server.
- `tools.linear.list_issues` / `get_issue` → `issues` query with `filter: { team: { key: { eq: "BLL" } }, assignee: { isMe: { eq: true } } }`.
- `tools.linear.save_comment` → `commentCreate` mutation.
- Ignore the connector-enablement step if your environment is already authenticated.
