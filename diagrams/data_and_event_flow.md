# Data and event flow

```mermaid
sequenceDiagram
  participant B as Broker/data source
  participant C as Immutable capture
  participant Q as Quality/catalog
  participant X as Research/simulator
  participant O as OMS
  participant R as Reconciler
  B->>C: ticks/bars/snapshots
  C->>Q: checksum + schema + calendar evidence
  Q->>X: versioned dataset only
  X->>O: approved signed intent only
  O->>B: paper/live order with client ID
  B->>R: order/deal/position events
  R->>O: match or lockout
```
