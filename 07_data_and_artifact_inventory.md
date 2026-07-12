# Data and artifact inventory

`artifact_inventory.csv` records 3,322 selectively inventoried tracked artifacts with path, Git blob, role/type/size, sensitivity indicator, and worktree anomaly. Census is not validation.

- FROM claim scripts reference absolute external master/forward datasets; no complete raw snapshot/config/commit linkage accompanies material performance claims.
- VORTEX `reports\clean_data_manifest_XAUUSD_H1.json` says `processed_data_written=false`; its referenced processed data is absent locally.
- DataPipeline has strong manifest/catalog code but no tracked completed primary dataset/model/experiment run.
- Aphelion-nueral stores hard-coded training metadata without tracked parquet/checkpoint/model output.
- WSL content lives in Git objects but checkout deletion makes its working tree invalid source evidence.

Required chain: immutable raw capture -> checksum -> schema/calendar/gap report -> canonical artifact -> feature/label version -> split manifest -> config/commit/environment -> prediction/trade/equity ledger. Missing link = `unverifiable`.
