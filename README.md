# Skills Repository

A collection of reusable [Agent Skills](https://agentskills.io) for AI coding agents.

## Structure

Each skill is a directory under `skills/` following the [Agent Skills specification](https://agentskills.io/specification):

```
skills/
└── skill-name/
    ├── SKILL.md          # Required: metadata + instructions
    ├── scripts/          # Optional: executable code
    ├── references/       # Optional: documentation
    └── assets/           # Optional: templates, resources
```

## How Skills Work

1. **Discovery** -- Agents load only `name` and `description` from each `SKILL.md` frontmatter.
2. **Activation** -- When a task matches, the agent reads the full `SKILL.md` instructions.
3. **Execution** -- The agent follows instructions, loading referenced files or running scripts as needed.

## Adding a New Skill

1. Create a directory under `skills/` (kebab-case, e.g. `my-skill`).
2. Add a `SKILL.md` with YAML frontmatter (`name` and `description` required).
3. Optionally add `scripts/`, `references/`, and `assets/` directories.
4. The `name` field must match the directory name.

See the [specification](https://agentskills.io/specification) for full details on frontmatter fields and conventions.
