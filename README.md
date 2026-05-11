# Cursor Agent Skill: research-paper-reading

Structured reading notes for research papers (PDF/text): reader-first order (compress → motivate → insight → mechanism → evidence → evaluate → connect → reflect), not the paper’s writing order.

## Quick install (personal skills)

**Option A — install script (after clone):**

```bash
git clone https://github.com/Monthlyaway/cursor-skill-research-paper-reading.git
cd cursor-skill-research-paper-reading
chmod +x scripts/install.sh
./scripts/install.sh
```

**Option B — symlink manually:**

```bash
git clone https://github.com/Monthlyaway/cursor-skill-research-paper-reading.git
cd cursor-skill-research-paper-reading
mkdir -p ~/.cursor/skills
ln -sf "$(pwd)/research-paper-reading" ~/.cursor/skills/research-paper-reading
```

On Windows (PowerShell), copy `research-paper-reading` into `%USERPROFILE%\.cursor\skills\research-paper-reading`, or use WSL and the script above.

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

## Maintainer: publish to GitHub

This repo is ready to push; create the remote repository once (empty, no README), then:

```bash
cd cursor-skill-research-paper-reading
git remote add origin https://github.com/Monthlyaway/cursor-skill-research-paper-reading.git   # if not already added
git branch -M main
git push -u origin main
```

Use GitHub CLI (`gh auth login`), SSH keys, or HTTPS with a credential helper. **Do not** embed personal access tokens in the remote URL (they leak via `git remote -v` and shell history). If a token was ever committed or pasted into a URL, **revoke it** on GitHub and create a new token.

## License

MIT — see [LICENSE](LICENSE).
