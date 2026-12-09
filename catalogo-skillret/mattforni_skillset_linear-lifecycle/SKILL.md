---
name: linear-lifecycle
description: Use when working with Linear issues, issue tracking, or project management. Uses Linearis CLI for zero-context issue management as a CLI alternative to MCP.
---

# Linear Lifecycle Management with Linearis CLI

## Table of Contents

- [Overview](#overview)
- [Setup](#setup)
- [When to Use](#when-to-use)
- [Token Check](#token-check)
- [Quick Reference](#quick-reference)
- [Reference Files](#reference-files)

## Overview

**Core principle:** Use Linearis CLI for all Linear operations instead of loading the 20k token Linear MCP. CLI returns structured JSON for parsing without context overhead.

**Tool:** [Linearis](https://github.com/czottmann/linearis) - Linear CLI built for LLM agents with ~1000 token footprint vs 13k+ for MCP.

**Context savings:** 100% at session start. No MCP loaded, just bash commands with JSON output. See [advanced.md](reference/advanced.md) for the full comparison table.

## Setup

**One-time install:** Use `/linear-setup` to install Linearis CLI (required for this skill to work).

**Token:** Automatic on first use. Claude checks for `~/.linear_api_token`, prompts if missing, saves with secure permissions, and verifies the connection. See [troubleshooting.md](reference/troubleshooting.md) for token issues.

**Get your token:** Linear Settings > Security & Access > Personal API keys

## When to Use

**Use this skill when:**

- Starting work on a Linear issue (need issue details)
- Creating new issues from bugs or features discovered
- Updating issue status during development
- Adding comments or progress updates
- Searching for issues across teams/projects

**Don't use when:**

- Issue tracking not needed for current work
- Working on non-Linear projects

## Token Check

**IMPORTANT: Always check for token on first Linear operation in a skill invocation:**

```bash
if [ ! -f ~/.linear_api_token ]; then
  echo "Linear API token not found."
  echo ""
  echo "Get your token from: Linear Settings > Security & Access > Personal API keys"
fi
```

If the file is missing, use AskUserQuestion to prompt for the token, save it to `~/.linear_api_token`, set permissions with `chmod 600`, and verify with `linearis issues list -l 1`.

After the token is confirmed, proceed with Linear operations. Linearis automatically reads from `~/.linear_api_token`.

## Quick Reference

| Operation | Command Pattern |
|-----------|----------------|
| List recent issues | `linearis issues list -l 10` |
| Get issue details | `linearis issues read ABC-123` |
| Create issue | `linearis issues create "Title" --team TEAM_KEY --description "Desc"` |
| Update status | `linearis issues update ABC-123 --state "In Progress"` |
| Add comment | `linearis comments create ABC-123 --body "Comment text"` |
| Search issues | `linearis issues search "query"` |

**Key rules for issue creation:**

- Use `--team TEAM_KEY` (e.g. BET, ENG)
- NEVER use `--labels` (causes errors)
- NEVER use `--priority` (unnecessary)

## Reference Files

Detailed walkthroughs, troubleshooting, and advanced usage are in reference files that load on demand:

- [Command Examples](reference/examples.md) - Step-by-step walkthroughs for each operation with JSON response samples and `jq` extraction patterns
- [Troubleshooting](reference/troubleshooting.md) - Common mistakes, error handling patterns, and token setup issues
- [Advanced Usage](reference/advanced.md) - Multi-team operations and context budget comparison table
