# rex-extras

Unofficial extras for the [Rex](https://www.superlogical.com/rex/docs/what-is-rex) terminal, mostly for running Claude Code inside it.

Not affiliated with or endorsed by Superlogical.

![Three Claude Code subagents open panes in a right-hand side column in Rex, show their tool calls live, and close one after another as they finish](docs/media/side-panes-demo.gif)

## Tools

| Tool | What it does | Docs |
|------|--------------|------|
| Side panes (`rex-side`, `agent-feed`) | Watch Claude Code's subagents, test runs, CI checks and dev servers live in a right-hand 20% column, stacked automatically, while you keep chatting | [docs/side-panes.md](docs/side-panes.md) |

## Built on Rex

Rex made this easy. Everything here goes through Rex's own control API, using the `rex` CLI. There is no screen scraping and no patching of the app.

| Rex feature | What these tools use it for |
|-------------|-----------------------------|
| `REX_BLOCK` | Each pane knows its own ID, so the column opens beside the pane Claude runs in |
| `rex session inspect --json` | Reads the window layout to find the side column |
| `rex split` with `--ratio` and `--focus=false` | Opens each pane at 20%, or stacked below the last, without taking focus from your chat |
| Program Status Protocol | Shows a spinner while an agent works and a done mark after |
| `rex capture`, `rex block close` | Reads a pane's output and closes it |
| `rex skill setup` | Teaches Claude Code how to drive Rex |

Run `rex api list` to see every method the control API offers.

## Install

Clone this repo, then:

```bash
./install.sh            # copies everything in bin/ into ~/.local/bin
./install.sh /some/bin  # or into another directory on your PATH
```

Then follow each tool's setup steps in its docs page.

### Requirements

- Rex (tested with the Rex CLI 1.0.1)
- Claude Code, for the agent tools
- `bash` (3.2 or later), `jq` and `base64`
- macOS or Linux

## Adding a tool

- Put scripts in `bin/`. They must pass `shellcheck` and run on macOS's bash 3.2.
- Add a docs page in `docs/` and a row to the table above.
- Put prompts, snippets and sample configs in `examples/`.

## License

MIT. See [LICENSE](LICENSE).
