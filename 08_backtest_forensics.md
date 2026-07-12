# Backtest forensics

No reviewed engine/result is capital-approval grade. Use VORTEX/cpp-cooker as specification donors, then prove a new canonical simulator against golden ledgers.

| Severity | Evidence | Consequence |
|---|---|---|
| P0 | FROM `tools\forward_holdout_search.py:140-161` | Forward ranking contaminates claimed OOS. |
| P1 | FROM `backtest_selected_model_portfolio.py:71-95,137-167` | Fixed-horizon close-to-close PnL; no executable fill/queue/margin/cash proof. |
| P1 | Aphelion `backtest\engine.py:210-261` | Full current bar visible then current-close fill. |
| P1 | Aphelion `broker_sim.py:147-176,274-303` | Gap/ambiguity economics unresolved. |
| P1 | Nacktester `backtest_engine.py:341-344,500-525,540-545` | Inclusive-bar close fills and incomplete commission semantics. |
| P1 | VORTEX `backtest\engine.py:21-235` | Strongest simulator pattern; current result still fails post-cost gates. |

Golden fixtures must cover market/limit/stop gaps, OHLC ambiguity, cost/swap, partial/reject, margin/stop-out, netting, restart/replay, duplicate event, calendar halt, and broker reconciliation.
