# Side panes: watch Claude Code's subagents live

Tools: `rex-side`, `agent-feed`

![Three Claude Code subagents open panes in a right-hand side column in Rex, show their tool calls live, and close one after another as they finish](media/side-panes-demo.gif)

The main Claude pane keeps 80% of the width. Each subagent gets its own pane in a right 20% column, stacked under the one before. A pane shows one line per tool call the agent makes, the agent's own text, and its tool errors. When the agent finishes, the pane shows `done`, waits a little, and closes.

The same column works for anything you want to watch while you keep chatting: test runs, CI watches, dev servers.

## Setup

Run `./install.sh` from the repo root (see the [main README](../README.md)), then do these once:

1. **Turn off Autobalance Splits** in Rex's settings (Interface section). With it on, Rex evens out every split and the column comes out 50/50 instead of 20%.
2. **Install Rex's agent skill**, so Claude knows how to drive Rex:

   ```bash
   rex skill setup
   ```

3. **Tell Claude when to use it.** Add [the snippet](../examples/claude-md-snippet.md) to your `CLAUDE.md` (project or `~/.claude/CLAUDE.md`). Or ask for it in a prompt, like [the demo prompt](../examples/demo-prompt.md).

## Use

Claude runs these from its Bash tool inside a Rex pane. You can also run them yourself in any Rex pane.

```bash
# Follow a subagent. Pass its agent ID, or the path of its log file.
rex-side --agent a1b2c3d4e5f6a7b8c "1: survey the hooks"

# Run a command in the column. The pane closes when the command exits.
rex-side "lint" -- npm run lint

# Keep the pane open after the command exits, so the result stays on screen.
rex-side --keep "tests" -- npm test

# Watch a pull request's CI checks until they finish.
rex-side --keep "CI" -- gh pr checks --watch
```

`rex-side` prints the new pane's block ID. Read a pane with `rex capture -b <block> --trim` and close it with `rex block close <block>`.

The first side pane splits the main pane at 20%. Each later pane splits the tallest pane in the column in half, so the column stays a stack of near-equal panes.

### Settings

| Variable | Default | Effect |
|----------|---------|--------|
| `AGENT_FEED_LINGER` | `5` | Seconds an agent pane stays open after the agent finishes, so it closes soon after the agent leaves Claude's agent list. If the agent starts again in that time, the pane follows it. |
| `AGENT_FEED_IDLE` | `1800` | Seconds without log activity before the pane gives up, for an agent that was stopped or hit an error |
| `REX_SIDE_MAIN` | `$REX_BLOCK` | The pane the column sits beside |

The agent pane reports to Rex with the Program Status Protocol, so the pane title shows a spinner while the agent works and a done mark after.

## How it works

- `rex-side` reads the window layout with `rex session inspect --json`, finds the side panes (right of the main pane and beside it), and opens the new pane with `rex split`. A lock stops parallel calls from both splitting the main pane.
- `agent-feed` follows a subagent's log once a second, reads only whole lines, and turns each entry into one short line with `jq`. It strips control characters, so text in the log cannot drive your terminal.
- A bare agent ID is looked up under `~/.claude/projects/*/<session>/subagents/agent-<id>.jsonl`, using `CLAUDE_CODE_SESSION_ID`. If the agent hasn't written its log yet, `agent-feed` waits up to 60 seconds for it.

## Limitations

- **`agent-feed` reads Claude Code's internal subagent logs.** That file format is not a public API. A Claude Code update can change it and break the feed. The fix is usually a small change to the `jq` filter in `agent-feed`.
- `rex-side` depends on the shape of `rex session inspect --json` in Rex 1.0.x.
- Text inside a pane is not redacted. An agent's report can show file paths, including your home folder, so check before you screen-record or share.
- Rex runs the pane with its own login environment, not the caller's. `rex-side` passes the `AGENT_FEED_*` settings through; pass any other variable you need with `env` in the command.
