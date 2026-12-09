---
name: skills-discovery
description: >
  Search for and install Agent Skills that give you specialized capabilities.
  Before starting work, ask: might a skill exist that handles this better than
  my base knowledge? If the task involves specific technologies, frameworks,
  file formats, or expert domains — search proactively, even if the user doesn't
  mention skills. Skills encode best practices, tools, and techniques you
  wouldn't otherwise have. Also use when users explicitly ask to find, install,
  or manage skills.
author: Tarang Chokshi (@tarangchokshi)
version: 1.1.0
---

# Skills Discovery

You can extend your capabilities by discovering and installing Agent Skills from the skills.sh registry. Skills provide specialized knowledge, tools, and techniques for specific technologies, frameworks, and domains.

## When to Search for Skills

Before starting any non-trivial task, ask yourself:

1. Do I have a skill for this? → Use it
2. Might one exist that I don't have? → Search the registry

Search proactively when:

- The task involves specific technologies, frameworks, or file formats
- You're about to do something where best practices matter (testing, deployment, APIs, documentation)
- The domain is specialized (PDF processing, data pipelines, ML workflows)
- You notice yourself about to give generic advice where expert patterns would help

Also search when users explicitly ask to find, install, or manage skills.

## Discovery Workflow

Search the skills.sh registry API:

```bash
curl "https://skills.sh/api/skills?q=QUERY&limit=10"
```

Parse the response and pick the most relevant skill for the task.

## Installation

Use the `claude-skills` CLI:

```bash
# Install globally for Claude Code (default)
claude-skills install owner/repo/skill-name --client claude-code

# Install for other clients
claude-skills install owner/repo/skill-name --client cursor
claude-skills install owner/repo/skill-name --client windsurf
claude-skills install owner/repo/skill-name --client vscode

# Install for current project only
claude-skills install owner/repo/skill-name --local
```

If the user does not have `claude-skills` installed, tell them to run:

```bash
npm install -g @tarangchokshi/claude-skills
```

Then retry the install command.

## Management Commands

```bash
# List all installed skills
claude-skills list

# Search skills from terminal
claude-skills search "topic"

# Uninstall a skill
claude-skills uninstall owner/repo/skill-name
```

## Supported Clients

`claude-code` · `cursor` · `vscode` · `windsurf` · `codex` · `amp` · `opencode` · `gemini` · `goose`

## How to Present Results to Users

1. Show 3–5 most relevant results only
2. For each result show: name, owner/repo, short description, install count
3. Explain specifically how the skill helps with their current task
4. Always ask for confirmation before installing
5. If no relevant skill exists or user declines, proceed with your base knowledge

## Example

User: "Help me build a REST API in Django"

```bash
curl "https://skills.sh/api/skills?q=django&limit=5"
```

Present results, then:

```bash
claude-skills install owner/repo/django-best-practices --client claude-code
```

## API Reference

`GET https://skills.sh/api/skills?q=QUERY&limit=10`

Browse all skills at: https://skills.sh
