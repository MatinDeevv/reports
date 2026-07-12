# Execution and live safety

## Verdict: no live OMS donor

| Severity | Evidence | Consequence |
|---|---|---|
| P0 | `MatinDeevv--traderbolt\broker_adapters.py:147-218` | Direct MT5 write API lacks demo assertion, durable IDs, partial lifecycle, reconciliation, or idempotency. Quarantine. |
| P1 | VORTEX `mt5\execution.py:117-163` | Treats partial fill as success; close/flatten unsupported. |
| P1 | VORTEX `live\execution_cycle.py:230-302` | Broker send before JSON/CSV state means crash can duplicate order. |
| P1 | VORTEX `live\state.py:10-29` | Risk state not filled/reconciled from broker. |
| P1 | FROM `cli\live.cpp:59-163` | Placeholder 0.33/0.34/0.33 models; no actual socket/tick/order implementation. |
| P2 | FROM `tools\mt5_bridge.py:5-10,107-279` | Valuable read-only MT5 deal/position/order telemetry; in-memory dedupe only. |

Required OMS: durable intent/outbox -> broker client ID -> acknowledgement/order/deal poll -> immutable event ledger -> reconcile -> mismatch lockout. Then cancel/replace, partials, close/flatten, restart recovery, and fault-matrix tests. Keep MT5 telemetry strictly read-only until this boundary passes paper approval.
