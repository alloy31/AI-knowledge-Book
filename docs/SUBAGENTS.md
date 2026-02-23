# Subagent Delegation Setup (codex-specialized-subagents)

This project can delegate work to isolated Codex subagents using the
`codex-specialized-subagents` MCP server.

Source repo:
- https://github.com/leonardsellem/codex-specialized-subagents

## What this enables
- Parallel or specialized subagent runs via `delegate_autopilot`.
- Artifacts written per run for traceability.
- Clear separation of roles (reviewer, editor, verifier, etc.).

## Install (local)

1) Clone and build the MCP server:

```powershell
# Choose a location for tools
mkdir -p $HOME\tools
cd $HOME\tools

git clone https://github.com/leonardsellem/codex-specialized-subagents.git
cd codex-specialized-subagents

npm ci
npm run build
```

2) Configure Codex tool timeout (recommended):

Edit `${CODEX_HOME:-$HOME/.codex}/config.toml` and add:

```toml
[mcp_servers.codex-specialized-subagents]
tool_timeout_sec = 1200
```

3) Register the MCP server with Codex:

```powershell
codex mcp add codex-specialized-subagents `
  --env CODEX_AUTOPILOT_REASONING_EFFORT_LOW=low `
  --env CODEX_AUTOPILOT_REASONING_EFFORT_MEDIUM=medium `
  --env CODEX_AUTOPILOT_REASONING_EFFORT_HIGH=high `
  -- node "$HOME\tools\codex-specialized-subagents\dist\cli.js"
```

4) Install the delegation-autopilot skill (recommended):

```powershell
$env:CODEX_HOME = $env:CODEX_HOME ? $env:CODEX_HOME : "$HOME\.codex"
$skillSrc = "C:\Users\User\Desktop\junhyun\AI-knowledge-Book\.codex\skills\delegation-autopilot"
$skillDst = Join-Path $env:CODEX_HOME "skills\delegation-autopilot"

New-Item -ItemType Directory -Force -Path $skillDst | Out-Null
Copy-Item -Recurse -Force $skillSrc\* $skillDst
```

## How to use (in Codex)

- Interactive: ask Codex to call `delegate_autopilot` for multi-step work.
- Manual: call `delegate_run` for a single subagent task.

Example:

"Use delegate_autopilot to expand Part B chapters with textbook depth."

## Notes
- Subagents must not call `delegate_*` tools (avoid recursion).
- Run artifacts are saved under `${CODEX_HOME:-$HOME/.codex}/delegator/runs/<run_id>/`.
- Keep secrets out of prompts and logs.

