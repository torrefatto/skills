#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="skills"

usage() {
  echo "Usage: $0 <skill-name> [description]"
  echo
  echo "Create a new skill from template."
  echo
  echo "Arguments:"
  echo "  skill-name    Kebab-case name (a-z, 0-9, hyphens). Required."
  echo "  description   Short description of the skill. Optional."
  echo
  echo "Example:"
  echo "  $0 pdf-processing \"Extract and manipulate PDF files.\""
  exit 1
}

validate_name() {
  local name="$1"

  if [ ${#name} -lt 1 ] || [ ${#name} -gt 64 ]; then
    echo "Error: name must be 1-64 characters." >&2
    exit 1
  fi

  if ! echo "$name" | grep -qE '^[a-z0-9]([a-z0-9-]*[a-z0-9])?$'; then
    echo "Error: name must be lowercase alphanumeric and hyphens, cannot start/end with hyphen." >&2
    exit 1
  fi

  if echo "$name" | grep -qE '\-\-'; then
    echo "Error: name must not contain consecutive hyphens." >&2
    exit 1
  fi
}

if [ $# -lt 1 ]; then
  usage
fi

NAME="$1"
DESCRIPTION="${2:-TODO: Describe what this skill does and when to use it.}"

validate_name "$NAME"

SKILL_DIR="${SKILLS_DIR}/${NAME}"

if [ -d "$SKILL_DIR" ]; then
  echo "Error: skill '${NAME}' already exists at ${SKILL_DIR}/" >&2
  exit 1
fi

mkdir -p "${SKILL_DIR}/scripts" "${SKILL_DIR}/references" "${SKILL_DIR}/assets"
touch "${SKILL_DIR}/scripts/.gitkeep" "${SKILL_DIR}/references/.gitkeep" "${SKILL_DIR}/assets/.gitkeep"

cat > "${SKILL_DIR}/SKILL.md" <<EOF
---
name: ${NAME}
description: ${DESCRIPTION}
---

# ${NAME}

## When to Use This Skill

TODO: Describe the situations where this skill should be activated.

## Inputs

- **input1**: TODO: describe input

## Steps

1. TODO: First step
2. TODO: Second step
3. TODO: Third step

## Examples

\`\`\`bash
# TODO: Add usage examples
\`\`\`

## Edge Cases

- TODO: Document edge cases and error handling
EOF

echo "Created skill '${NAME}' at ${SKILL_DIR}/"
echo
echo "  ${SKILL_DIR}/"
echo "  ├── SKILL.md"
echo "  ├── scripts/"
echo "  ├── references/"
echo "  └── assets/"
