# Agents (engineering + healthcare)

Claude Code subagent persona files for the Engineering and Healthcare divisions,
pulled from [msitarzewski/agency-agents](https://github.com/msitarzewski/agency-agents)
(MIT License — see `LICENSE-agency-agents` in this folder).

These are installed into `~/.claude/agents/` on every session via the
`SessionStart` hook at `.claude/hooks/session-start.sh`, so they're available
as subagents in any Claude Code session on this repo, not just this one.

To pull in updates from upstream, re-copy the files from the `engineering/`
and `healthcare/` folders of the source repo into `agents/engineering/` and
`agents/healthcare/` here.
