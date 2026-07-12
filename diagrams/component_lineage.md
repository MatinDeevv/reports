# Component lineage

```mermaid
flowchart TD
  DP[Standalone DataPipeline] -->|canonical donor| DATA[platform/packages/data]
  DP --> GIGA[Copied mt5pipe]
  DP --> DOM[Copied mt5pipe]
  FROMNEW[Aphelion-Research FROM] -->|near-copy| FROMOLD[MatinDeevv FROM]
  FE[Future-engine] -->|near-copy| DOMFE[Dominion feature engines]
  APH[Aphelion engines] --> GIGA
  APH --> DOM
  APH --> MERGER[Merger extracts]
  GIGA --> PRESERVE[Preserve; no runtime imports]
  DOM --> PRESERVE
  MERGER --> PRESERVE
```
