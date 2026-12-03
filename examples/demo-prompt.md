# Demo prompt

Start a new Claude Code session in a Rex tab, start your screen recording, then paste this. Replace the three folders with folders from your own repo.

```text
Demo the Rex side column. Start 3 read-only Explore agents one right after another: agent 1 surveys <folder 1> in about 5 tool calls, agent 2 surveys <folder 2> in about 10, agent 3 surveys <folder 3> in about 15. Right after each spawn, run: AGENT_FEED_LINGER=10 rex-side --agent <agentId> "<n>: <topic>". No sleep. Say nothing until all three finish, then reply with one line.
```

Each agent's pane opens as it starts and closes 10 seconds after it finishes. To see all three panes stacked at once, give the agents bigger tasks so they overlap.
