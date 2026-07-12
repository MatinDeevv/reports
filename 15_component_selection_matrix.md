# Component selection matrix

| Final component | Candidates | Winner/source | Defect to fix | Validation gate |
|---|---|---|---|---|
| Dataset contracts/catalog | DataPipeline, copied mt5pipe trees | `DataPipeline\mt5pipe\{contracts,catalog,compiler,truth}` | broken package/boundary; no production artifacts | immutable raw -> signed manifest -> independent rebuild |
| Market capture | DataPipeline, FROM bridge | DataPipeline capture + FROM read-only snapshots | concurrent append and durable offsets | resume/dedupe/gap/property tests |
| Feature contract | Future-engine, Dominion copies | `Future-engine\src\aphelion\feature_engine` | 99 vs 107 schema drift | schema hash/model compatibility/replay |
| Backtest | VORTEX, cpp-cooker, Aphelion, nacktester | VORTEX spec + cpp-cooker accounting | no current trusted golden ledger | canonical event-ledger fixture suite |
| Research validation | FROM, VORTEX | FROM negative evidence/validator + VORTEX approvals | contaminated selection/purge defect | preregistered untouched holdout |
| Risk | cpp-cooker, VORTEX, FROM/Dominion | cpp-cooker sim + VORTEX pretrade policy | no broker-reconciled live state | margin/partial/restart/flatten tests |
| OMS | VORTEX/FROM/Dominion/traderbolt | no winner; new implementation | every candidate lacks durability/reconciliation | paper fault matrix + independent approval |
| Terminal/telemetry | FROM, wsl | FROM daemon/client, read-only bridge | placeholder live code; memory dedupe | protocol/recovery contract test |
| Code intelligence | wsl | `wsl\dominion_{loader,ai}` | unauthenticated RAG bridge | local/authenticated service test |
