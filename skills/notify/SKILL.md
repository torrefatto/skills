---
name: notify
description: Send a native OS notification to alert the user that the agent needs interactive guidance. Use whenever you require user input and want to ensure they see the prompt, e.g. when asking a question with a tool like ask_user_question.
---

# Notify

## When to Use This Skill

Use this skill whenever you need the user's attention during an interactive terminal session -- for example, when you are about to ask a question or need approval to proceed. Trigger a notification **before** or **alongside** the interaction request so the user knows to return to the terminal.

## Inputs

- **message** (required): A short description of what the agent needs, e.g. "Clarification needed on database choice".
- **title** (optional): Notification title. Defaults to "Agent Notification".

## Steps

1. Detect the current operating system:
   - macOS: `uname -s` returns `Darwin`
   - Linux: `uname -s` returns `Linux`
   - Windows: `uname -s` returns `MINGW*`, `MSYS*`, or `CYGWIN*`, or the `OS` env var is `Windows_NT`
2. Run the matching script from this skill's `scripts/` directory:
   - macOS: `scripts/notify_macos.sh "<message>" "[title]"`
   - Linux: `scripts/notify_linux.sh "<message>" "[title]"`
   - Windows: `powershell -File scripts/notify_windows.ps1 "<message>" "[title]"`
3. If the script exits non-zero, inform the user that the notification could not be delivered and fall back to a visible terminal message.

## Examples

```bash
# macOS
scripts/notify_macos.sh "I need your input on the deployment target."

# Linux
scripts/notify_linux.sh "Please review the proposed schema changes." "Agent Request"

# Windows (from a shell that can invoke PowerShell)
powershell -File scripts/notify_windows.ps1 "Approval required for dependency upgrade."
```

## Edge Cases

- If the notification tool is not installed (e.g. `notify-send` missing on a headless Linux server), the script exits with a clear error. Fall back to printing a prominent message in the terminal.
- On Windows, PowerShell must be available. If running inside WSL, use the Linux script instead.
- Keep messages short -- OS notifications typically truncate beyond ~200 characters.
