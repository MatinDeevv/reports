# Migration sequence

```mermaid
flowchart LR
  A[Freeze evidence] --> B[Spine/contracts]
  B --> C[Canonical data]
  C --> D[Golden simulator]
  D --> E[Research governance]
  E --> F[Risk gateway]
  F --> G[Paper OMS/shadow]
  G --> H[Live readiness review]
  H --> I[Archive legacy]
```
