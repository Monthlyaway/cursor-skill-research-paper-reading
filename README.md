# Cursor Agent Skill: research-paper-reading

Structured reading notes for research papers (PDF/text): reader-first order (compress → motivate → insight → mechanism → evidence → evaluate → connect → reflect), not the paper’s writing order.

## Quick install (personal skills)

Clone this repo and link or copy the skill into your Cursor personal skills directory:

```bash
git clone https://github.com/Monthlyaway/cursor-skill-research-paper-reading.git
cd cursor-skill-research-paper-reading
mkdir -p ~/.cursor/skills
ln -sf "$(pwd)/research-paper-reading" ~/.cursor/skills/research-paper-reading
```

On Windows (PowerShell), use `Copy-Item` instead of `ln -sf`, or use WSL and the same `ln` command.

### Project-level install (share with the repo)

```bash
mkdir -p .cursor/skills
ln -sf "$(pwd)/research-paper-reading" .cursor/skills/research-paper-reading
```

Commit `.cursor/skills` only if your team wants the skill versioned in the project.

## Usage in Cursor

1. Ensure the skill folder exists as `.../research-paper-reading/SKILL.md` (see layout below).
2. In chat, attach the skill or reference it by name so the agent loads `research-paper-reading`.
3. Provide the paper file (PDF or text) and ask for reading notes.

The skill defines the note structure, three-pass reading workflow, and references under `references/`.

## Repository layout

```
research-paper-reading/
├── SKILL.md
└── references/
    ├── note-template.md
    ├── extraction-guide.md
    └── critical-reading.md
```

## Updating

```bash
cd cursor-skill-research-paper-reading && git pull
```

If you used a symlink, `~/.cursor/skills/research-paper-reading` points at the cloned skill and updates with `git pull`.

## License

MIT — see [LICENSE](LICENSE).
