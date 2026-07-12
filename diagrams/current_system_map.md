# Current system map

```mermaid
flowchart LR
  DP[DataPipeline] --> DPC[contracts/catalog/lineage]
  FE[Future-engine] --> FEC[feature/replay]
  FROM[FROM] --> FRT[research/terminal/telemetry]
  VX[VORTEX] --> VXS[simulation/risk/demo]
  CC[cpp-cooker] --> CCS[sim accounting/risk]
  DOM[Dominion/GIGA/copies] --> Q[Preserve/quarantine]
  NT[Nacktester/Traderbolt] --> Q
  DPC --> Spine[New clean integration spine]
  FEC --> Spine
  FRT --> Spine
  VXS --> Spine
  CCS --> Spine
```
