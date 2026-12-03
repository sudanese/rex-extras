## Rex side column

When `REX_BLOCK` is set, you are running in a Rex pane. Use the right-hand side column so the user can watch work live:

- Right after you start a background subagent, run `rex-side --agent <agentId> "<n>: <short task>"`.
- Run long test runs, CI watches and dev servers in the column with `rex-side --keep "<label>" -- <command>`, then read the result with `rex capture -b <block> --trim`.
- Use `--no-pager` (or `GIT_PAGER=cat`) for git commands in a pane, or the pane stops at a pager.
- Close panes you opened with `--keep` when you are done: `rex block close <block>`.
