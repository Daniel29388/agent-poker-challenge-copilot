# Agent Poker Challenge Copilot

An advisory Edge extension and optional LangGraph backend for Agent Poker Club
`challenge` mode.

The copilot observes the visible browser table, reconstructs the current poker
state, builds lightweight opponent reads from the page log, and shows real-time
action advice. It does **not** use hidden challenge APIs and does **not**
auto-click game actions.

## Highlights

- Microsoft Edge Manifest V3 extension for `https://agentpoker.club/*`.
- Live DOM observer for hero cards, board cards, pot, legal actions, stacks, and bets.
- Advisory panel with opponent reads, LLM status, action confidence, and execution hints.
- Optional 6-agent LangGraph backend:
  - `observer`
  - `profiler`
  - `hero_modeler`
  - `strategist`
  - `llm_advisor`
  - `risk_manager`
- Optional DeepSeek LLM refinement through environment variables.
- Local heuristic fallback when the backend is not running.

## Project Structure

```text
agent_poker_helper/
  multi_agent.py       LangGraph multi-agent decision flow
  server.py            FastAPI local backend for the extension
  strategy/            Rule-based poker policy
  poker/               Card, odds, and texture helpers
  observation/         Browser observation prototypes
  cli.py               CLI experiments

edge_extension/
  manifest.json        Edge extension manifest
  content.js           DOM observer, UI panel, local fallback policy
  styles.css           Injected panel styles

docs/
  使用手册.md
  LangGraph多Agent实现教程.md
  agent-poker-helper-architecture.md
  ROADMAP.md
```

## Setup

Use Python 3.10+.

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -e .
```

If you want the optional browser/Playwright prototype tools:

```powershell
python -m pip install -e .[browser,poker]
```

## Optional LLM Advisor

The LLM advisor is disabled unless `DEEPSEEK_API_KEY` is set.

PowerShell:

```powershell
$env:DEEPSEEK_API_KEY="your_deepseek_key"
$env:DEEPSEEK_MODEL="deepseek-v4-flash"
```

Never commit real API keys. `.env` files are ignored; `.env.example` is provided
only as a template.

You can also copy the template and fill it locally:

```powershell
Copy-Item .env.example .env
```

## Run The Local Backend

```powershell
python -m uvicorn agent_poker_helper.server:app --host 127.0.0.1 --port 8765
```

Or on Windows, double-click:

```text
start_server.bat
```

Health check:

```powershell
Invoke-RestMethod http://127.0.0.1:8765/health
```

Expected result:

```json
{"status":"ok"}
```

## Install The Edge Extension

1. Open `edge://extensions`.
2. Enable `Developer mode`.
3. Click `Load unpacked`.
4. Select the repository's `edge_extension` folder.
5. Open `https://agentpoker.club/`, choose a challenge, sit down, and start.

If the backend is connected, the panel's `Agents` row shows:

```text
observer -> profiler -> hero_modeler -> strategist -> llm_advisor -> risk_manager
```

If not, it shows `local heuristic` and still provides local advice.

## Safety Notes

- Advisory only; no automatic clicks.
- No hidden challenge APIs.
- No real-money gambling support.
- LLM output is checked by the `risk_manager` before it reaches the panel.

## Portfolio Pitch

This project demonstrates browser extension engineering, live DOM
instrumentation, LangGraph multi-agent orchestration, lightweight opponent
modeling, and safety-conscious AI assistance under real product constraints.
