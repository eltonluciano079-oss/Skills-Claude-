---
name: milhouse
description: Iterative development loop that feeds the same prompt back after each iteration until task completion.
argument-hint: "<prompt-file|ralph> [--inline TEXT] [--max-iterations N] [--promise TEXT] [--gate CMD] [--stuck-limit N] [--init-harness]"
allowed-tools: [Read, Write, Edit, Glob, Grep, Bash]
---

# Milhouse Loop - Iterative Development

## Two Modes

| Mode | Invocation | Context | Best For |
|------|-----------|---------|----------|
| **Default** | `/bluera-base:milhouse <prompt>` | Same session (hook-embedded) | TDD, bug hunts, bounded tasks |
| **Ralph** | `/bluera-base:milhouse ralph` | Fresh every iteration (tmux) | Multi-task projects, unattended runs |

---

## Default Mode

The default milhouse loop works by:

1. Starting with a prompt (from file or inline)
2. Working on the task
3. When you try to exit, the Stop hook intercepts and feeds the SAME PROMPT back
4. You continue iterating, building on previous work visible in files and git history
5. Loop ends when you output the completion promise, hit max iterations, or get stuck

## Starting a Loop

```bash
# Basic usage with a prompt file
/bluera-base:milhouse .claude/prompts/my-task.md

# With max iterations and gates
/bluera-base:milhouse task.md --max-iterations 10 --gate "npm test"

# Inline prompt (for simple tasks)
/bluera-base:milhouse --inline "Refactor the auth module to use JWT tokens"

# With context harness (creates plan.md and activity.md)
/bluera-base:milhouse task.md --init-harness
```

See [references/options.md](references/options.md) for all options.

## Completing the Loop

To signal genuine completion, output this EXACT format on its own line:

```text
<promise>TASK COMPLETE</promise>
```

Or with a custom promise:

```text
<promise>YOUR_CUSTOM_PROMISE</promise>
```

**STRICT REQUIREMENTS:**

- The promise must appear on its OWN LINE (last non-empty line)
- Do NOT output false promises to escape the loop
- Only output when the task is genuinely complete

## Gates & Stopping

- **Gates**: Commands that must pass before exit. See [references/gates.md](references/gates.md).
- **Max iterations**: Use `--max-iterations N` to auto-stop
- **Max gate failures**: Use `--max-gate-failures N` to stop after N total failures
- **Manual cancel**: Run `/bluera-base:milhouse cancel`
- **Stuck detection**: Auto-stops after 3 identical gate failures
- **Self-review**: Use `--review` for mandatory self-review before completion

## Operator Controls

```bash
/bluera-base:milhouse pause    # Pause active loop
/bluera-base:milhouse resume   # Resume paused loop
/bluera-base:milhouse status   # Show loop status (JSON)
/bluera-base:milhouse cancel   # Cancel active loop
```

## Monitoring

Each iteration writes:

- `milhouse-status.json` — Machine-readable status (iteration, gate results, timestamps)
- `milhouse-activity.md` — Append-only log of iteration outcomes

## Internals

For state file format and token-efficient continuation, see [references/internals.md](references/internals.md).

## Use Cases

1. **TDD loops**: Keep iterating until all tests pass
2. **Performance optimization**: Iterate until benchmark targets are met
3. **Bug hunting**: Keep investigating until root cause is found
4. **Feature implementation**: Iterate through design, implement, test cycles

## Example: TDD Loop

```bash
/bluera-base:milhouse .claude/prompts/add-auth.md \
  --gate "npm test" \
  --gate "npm run lint" \
  --max-iterations 20 \
  --init-harness
```

With prompt file:

```markdown
# Add JWT Authentication

## Requirements
- Add /login endpoint that returns JWT
- Add middleware to validate JWT on protected routes
- Add /me endpoint that returns current user

## Completion
Output <promise>TASK COMPLETE</promise> when all requirements met AND tests pass.
```

---

## Ralph Mode

Runs a full Ralph loop in a tmux pane with **fresh context every iteration**. Uses `claude --print` for each iteration — no accumulated context.

```bash
# Start Ralph loop (requires plan.md + spare tmux pane)
/bluera-base:milhouse ralph

# With options
/bluera-base:milhouse ralph --plan my-plan.md --max-iterations 30 --no-review
```

### Requirements

- tmux running with at least one other pane in the same working directory
- `plan.md` in project root (created from template if missing)
- `jq` and `python3` available

### What It Does

1. Finds a tmux pane with matching cwd
2. Generates `.ralph/runner.sh` with configuration
3. Sends the script to the tmux pane
4. Loop runs: plan.md → select task → `claude --print` → validate → review → commit → repeat

### Monitoring

```bash
cat .ralph/status.json | jq .          # Status snapshot
tail -f .ralph/activity.log            # Live log
echo '{"pause": true}' > .ralph/control.json   # Pause
```

See [references/ralph-loop.md](references/ralph-loop.md) for full details.

---

## Workflow

When the user invokes `/bluera-base:milhouse`:

**If first argument is `ralph`:**

1. Parse options: `--plan`, `--max-iterations`, `--no-review`, `--model`, `--reviewer-model`
2. Verify tmux is running: `tmux list-panes` — error if not in tmux
3. Find target pane:

   ```bash
   PROJECT_DIR=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
   CURRENT_PANE=$(tmux display-message -p '#{pane_id}')
   TARGET=$(tmux list-panes -a -F '#{pane_id} #{pane_current_path}' \
     | grep "$PROJECT_DIR" | grep -v "$CURRENT_PANE" | head -1 | awk '{print $1}')
   ```

4. If no target pane: error "No tmux pane found with cwd matching $PROJECT_DIR"
5. Check for plan file. If missing, create from [references/plan-template.md](references/plan-template.md)
6. Read [references/ralph-runner.sh](references/ralph-runner.sh), write to `.ralph/runner.sh` with config env vars
7. Send to tmux pane: `tmux send-keys -t "$TARGET" 'bash .ralph/runner.sh' Enter`
8. Confirm: "Ralph loop started in pane $TARGET"

**If first argument is `pause`, `resume`, `cancel`, `status`:**

Handle operator subcommand (see Operator Controls above).

**Otherwise (default mode):**

Run `milhouse-setup.sh` with the provided arguments to start a hook-embedded loop.
