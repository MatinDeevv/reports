# Executive decision memo

## Decision

**PROCEED WITH CONDITIONS.** Build a clean integration spine. Do not evolve any legacy repository as company-platform root.

## Assets

1. `MatinDeevv--DataPipeline\mt5pipe`: credible contracts, catalog, lineage, temporal split, and truth-gate design.
2. `Aphelion-Research--from\from`: substantial C++ research/terminal donor and honest negative model-bank evidence.
3. `Aphelion-Research--VORTEX\src\vortex`: bounded XAUUSD simulation/risk/demo scaffold.
4. `Aphelion-Research--Future-engine\src\aphelion`: focused feature/replay donor.
5. `MatinDeevv--cpp-cooker\aphelion`: research-only C++ simulator/risk donor.
6. Dominion/Aphelion copies: preserve as historical evidence; never authoritative runtime.

## Quantitative result

No alpha/model/portfolio is verified for paper or live capital. FROM “true forward” portfolio language is contradicted: `from\tools\forward_holdout_search.py:140-161` ranks candidates on the alleged forward PnL; fixed-horizon close-to-close portfolio PnL is not executable-fills evidence. VORTEX correctly rejects its current candidates after cost/holdout gates, but its WF labels are not horizon-purged. Dominion leaks same-day Asian-session extrema at `dominion\aphelion\gold_feature_pack.py:11-21`.

## Component winners

| Capability | Winner | Gate |
|---|---|---|
| Data identity/lineage | `DataPipeline\mt5pipe\{contracts,catalog,compiler,truth}` | Repair packaging/boundary/locking; reproduce immutable raw snapshot. |
| Ingestion/telemetry | `DataPipeline\mt5pipe\{ingestion,merge,quality,bars}` | Idempotent resume, quality, and read-only-capture proof. |
| Features/replay | `Future-engine\src\aphelion\feature_engine` | Schema/hash binding and causal replay. |
| Simulation/risk | `VORTEX\src\vortex\{backtest,risk,validation}` + `cpp-cooker\aphelion\src\{account,execution,replay_engine}` | Golden ledgers: gaps, partials, margin, costs, restarts. |
| Native terminal | `Aphelion-Research--from\from\terminal\{daemon,client}` | Separate placeholder live code; contract test. |

## Top five blockers

1. P0: forward data used for FROM selection/tuning.
2. P0: Dominion same-day feature leakage.
3. P0/P1: in-process generated-code/strategy `exec` paths.
4. P1: no broker-reconciled risk/flatten/idempotent OMS path.
5. P1: incomplete dataset/checkpoint/config lineage for claims.

## 30/90/180 days

- 30: freeze evidence, contain secrets/code execution, create contracts/CI/raw catalog, prove golden ledgers.
- 90: reproduce one dataset and baseline with locked split/manifest; reconcile simulator versus paper shadow.
- 180: controlled demo/paper canary only after durable OMS, reconciliation, alerting, and flatten drill. Live capital is separate approval.
