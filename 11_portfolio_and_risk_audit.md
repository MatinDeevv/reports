# Portfolio and risk audit

No reviewed risk implementation permits capital. Risk features are incomplete, unintegrated, or backtest-only.

| Severity | Evidence | Finding |
|---|---|---|
| P1 | FROM `systems\sys078_risk.hpp:44-95`, `terminal\daemon\main.cpp:904-918` | Closed-deal-only PnL percentages; no unrealized loss, margin, exposure, stop, or pre-trade check. |
| P1 | VORTEX `risk\kill_switch.py:14-30`, `mt5\execution.py:148-162` | Kill switch has no call site; close/flatten never closes. |
| P1 | VORTEX `live\state.py:9-43`, `execution_cycle.py:198-208` | Local JSON state can understate broker risk after restart/corruption. |
| P1 | Dominion `risk\sentinel\core.py:142-153` | Halt event has no observed flatten subscriber. |
| P1 | Nacktester risk defaults disabled / no margin model | Backtest risk cannot prove capital survival. |
| P1 | cpp-cooker replay/execution | Best simulator safety pattern: session loss/DD/trade kill and flatten, but optional disable flag makes it research-only. |

Winner patterns: cpp-cooker account/execution/replay for simulated accounting; VORTEX demo gate/risk manager; DataPipeline broker telemetry. Build one broker-reconciled canonical state with peak equity, free margin, open positions/orders, realized/unrealized PnL, correlation/notional, synchronous pre-trade gate, and asynchronous mandatory flatten. Fail closed on stale state.
