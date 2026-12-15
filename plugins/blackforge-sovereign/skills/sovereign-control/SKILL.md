---
name: sovereign-control
description: Run local EU on-prem sovereign AI arbitration, Norwegian Bokmal financial extraction, fail-closed R12 reply classification, executable brand QA, Pack-3 creative direction, and PROPOSE-only Trinity outbox drafting via the 22-tool blackforge-evolution MCP server.
---

# sovereign-control

Connects Claude Code to your locally installed BlackForge Sovereign Intelligence runtime over stdio MCP (`blackforge-evolution`). No prompts, PII, or credentials are sent to third-party cloud APIs by this plugin.

## Requirements

- A local checkout of `blackforge_evolution` at `$BLACKFORGE_EVOLUTION_ROOT` (default: `~/.thundrillium/fleet-bridge/blackforge_evolution`).
- Python 3.11+ (uses `$BLACKFORGE_EVOLUTION_ROOT/.venv/bin/python` when present, otherwise `python3` on PATH).
- Optional: live specialist daemon on `http://127.0.0.1:11438` (otherwise tools fall back cleanly to offline deterministic CPU evaluation).

## Available Capabilities (22 Exact MCP Tools)

- **Arbitration, Routing & Continuity:** `bf_decide`, `bf_systemone`, `bf_arbitrate`, `bf_succession_drill`, `bf_watchdog_health`, `bf_shadow_status`, `bf_transfer_check`
- **Norwegian & Outbound Safety:** `bf_extract_nb` (MOD11 Org.nr, KID, NS-8405), `bf_classify_reply` (R12 fail-closed EN+NO opt-out), `bf_score_outreach` (R11 proof-first critic)
- **Creative & Brand Governance:** `bf_brand_qa`, `bf_list_constitutions`, `bf_creative_director` (13 isolated charters + PTMC hard-guard), `bf_audience_intel` (strictly read-only retention directives)
- **Trinity Pod & Portfolio Estate:** `bf_trinity_pod`, `bf_propose_outbox` (`PROPOSE`-only, structurally unable to execute live external sends), `bf_transfer_bus`, `bf_executive_pulse`, `bf_morning_brief`, `bf_corporate_genome`, `bf_estate_organs`, `bf_consumer_adoption`

## Hard Safety Boundaries

- `bf_propose_outbox` enforces `TRINITY_BOT_ROLE` RBAC and is strictly `PROPOSE`-only; live external sends remain disabled.
- `bf_audience_intel` is strictly read-only (`0` YouTube or social live writes).
- If the local runtime is missing, the MCP launcher exits with code `5` and a clear setup hint rather than falling back to a remote API.
