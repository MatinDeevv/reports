# Target architecture

```mermaid
flowchart LR
  RAW[Immutable raw capture] --> CAT[Catalog/quality/manifests]
  CAT --> R[Research features labels experiments]
  R --> S[Canonical simulator]
  S --> A[Independent approval/risk]
  A --> P[Paper OMS]
  P --> L[Live OMS]
  P --> REC[Reconciliation/monitoring]
  L --> REC
  REC --> REP[Attribution/reporting]
```
