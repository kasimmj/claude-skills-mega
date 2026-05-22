# Contributing to claude-skills-mega

Thank you for considering a contribution! This project has a **strict quality bar** because every skill in the collection should be production-ready.

## How to submit a new skill

1. Fork the repo.
2. Scaffold: `./scripts/scaffold.sh my-skill-name`
3. Edit `skills/my-skill-name/SKILL.md`.
4. Lint: `./scripts/lint.sh skills/my-skill-name`
5. Test it manually in Claude Code. Take a screenshot.
6. Open a PR with:
   - The new skill folder
   - A row added to the README catalog
   - A description of when it triggers
   - The screenshot of it working

## What gets accepted

✅ Skills that solve a **repeatable, well-defined problem**
✅ Skills with **5+ specific triggers** (not generic phrases)
✅ Skills with **clear failure modes** documented
✅ Skills that **respect Claude Code's lazy-loading conventions**

## What gets rejected

❌ "Improve code quality" — too vague
❌ "Write better tests" — already implicit in Claude's training
❌ Wrappers around `npm test` or `git status` — not a skill, just a shell command
❌ Anything that requires a specific paid API key without a clear fallback

## Review process

- Two maintainer reviews required
- Lint must pass in CI
- Author must respond to feedback within 14 days or the PR closes

## Questions?

Open a Discussion before starting work on something ambitious.
