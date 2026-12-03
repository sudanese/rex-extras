# rex-extras

Unofficial extras for the [Rex](https://www.superlogical.com/rex/docs/what-is-rex) terminal, mostly for running Claude Code inside it.

Not affiliated with or endorsed by Superlogical.

![Three Claude Code subagents open panes in a right-hand side column in Rex, show their tool calls live, and close one after another as they finish](docs/media/side-panes-demo.gif)

## Tools

| Tool | What it does | Docs |
|------|--------------|------|
| Side panes (`rex-side`, `agent-feed`) | Watch Claude Code's subagents, test runs and dev servers live in a right-hand 20% column while you keep chatting | [docs/side-panes.md](docs/side-panes.md) |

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
