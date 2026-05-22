<div align="center">

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=20,30,2,12&height=200&section=header&text=Claude%20Skills%20Mega&fontSize=58&fontColor=ffffff&animation=fadeIn&desc=The%20ultimate%20curated%20collection%20of%20Claude%20Code%20skills&descSize=17&descAlignY=70"/>

<br/>

<p>
<img src="https://img.shields.io/badge/Claude%20Code-D97757?style=for-the-badge&logo=anthropic&logoColor=white"/>
<img src="https://img.shields.io/badge/Awesome-FC60A8?style=for-the-badge&logo=awesomelists&logoColor=white"/>
<img src="https://img.shields.io/badge/MIT-000000?style=for-the-badge"/>
</p>

<p>
<img src="https://img.shields.io/github/stars/kasimmj/claude-skills-mega?style=social"/>
<img src="https://img.shields.io/github/forks/kasimmj/claude-skills-mega?style=social"/>
<img src="https://img.shields.io/github/contributors/kasimmj/claude-skills-mega"/>
</p>

**The largest curated, production-ready library of Claude Code Skills.**
Install in one command. Use anywhere Claude runs.

[What are Skills?](#-what-are-claude-skills) • [Install](#-installation) • [Skills Catalog](#-skills-catalog) • [Build Your Own](#-build-your-own)

</div>

---

## 🤖 What are Claude Skills?

**Claude Skills** are reusable instructions + scripts that extend what Claude Code can do. They are auto-discovered, lazy-loaded, and composable. Think of them as **plugins for your AI agent.**

A skill is a folder with:
- `SKILL.md` — frontmatter (name, description, triggers) + instructions
- Optional helper scripts/templates
- Optional reference files

When the user's request matches a skill's triggers, Claude loads it and follows its instructions.

---

## 🚀 Why This Repo?

There are skills scattered everywhere — gists, blogs, private repos. **This is the canonical, curated, tested collection.**

- ✅ **All skills follow the same standards** (clean frontmatter, real triggers, no LLM-fluff)
- ✅ **Production-ready** — used in real engineering workflows
- ✅ **One-line install** for the whole bundle or per-skill
- ✅ **Open for contributions** with a strict review checklist

---

## 📦 Installation

### Install the whole collection
```bash
curl -fsSL https://raw.githubusercontent.com/kasimmj/claude-skills-mega/main/scripts/install.sh | bash
```

### Install a single skill
```bash
./scripts/install.sh security-audit
```

### Manual install
```bash
git clone https://github.com/kasimmj/claude-skills-mega
cp -r claude-skills-mega/skills/<name> ~/.claude/skills/
```

---

## 📚 Skills Catalog

| Skill | Trigger phrase | What it does |
|-------|----------------|--------------|
| 🛡️ [`security-audit`](skills/security-audit) | "audit security", "find vulns" | OWASP-style security scan of the current diff or repo |
| 🗄️ [`db-migrate`](skills/db-migrate) | "create migration", "alter table" | Safe SQL migration generator with up/down + rollback checks |
| 🌐 [`api-mock`](skills/api-mock) | "mock this API", "create stub" | Generates an Express/FastAPI mock server from an OpenAPI spec |
| 🌍 [`i18n-translate`](skills/i18n-translate) | "translate strings", "add Arabic" | Extracts and translates UI strings across locale files |
| 📜 [`license-check`](skills/license-check) | "check licenses", "scan deps" | Inventories all dependency licenses; flags incompatible ones |
| 📝 [`changelog-gen`](skills/changelog-gen) | "generate changelog", "release notes" | Builds a clean CHANGELOG from conventional commits |

> 🎯 More coming. See [ROADMAP.md](ROADMAP.md) for the full pipeline.

---

## 🧱 Skill Format

Every skill is a folder containing a `SKILL.md` with frontmatter:

```markdown
---
name: security-audit
description: Run an OWASP-style security audit on changed files or the whole repo
triggers:
  - "audit security"
  - "find vulnerabilities"
  - "check for OWASP"
license: MIT
author: Kasim Mohammed
---

# Security Audit

When invoked, you should:
1. Identify the scope (current diff vs full repo)
2. Scan for the OWASP Top 10 patterns: ...
```

The frontmatter is parsed by Claude Code to register the skill. The body is the instructions Claude follows when the skill activates.

---

## 🧪 Build Your Own

```bash
./scripts/scaffold.sh my-new-skill
# Creates skills/my-new-skill/SKILL.md with a starter template
```

Then run the linter:
```bash
./scripts/lint.sh skills/my-new-skill
```

If it passes, open a PR — see [CONTRIBUTING.md](CONTRIBUTING.md) for the review checklist.

---

## ✅ Contribution Standards

We reject low-effort skills. To be merged, your skill must:

1. **Solve a real, repeatable problem** (not "make code better")
2. **Have specific triggers** (5+ unambiguous phrases)
3. **Be lazy-loaded** (no eager file reads unless triggered)
4. **Include at least one example** in the body
5. **Pass the linter** (`./scripts/lint.sh`)
6. **Document failure modes** (when NOT to use)
7. **Be tested manually** before submission

---

## 📜 License

[MIT](LICENSE) © 2026 [Kasim Mohammed](https://github.com/kasimmj) + contributors.

Individual skills may carry their own license — see `SKILL.md`.

---

<div align="center">

**Star ⭐ to follow the collection as it grows.**

<img src="https://capsule-render.vercel.app/api?type=waving&color=gradient&customColorList=20,30,2,12&height=100&section=footer"/>

</div>
