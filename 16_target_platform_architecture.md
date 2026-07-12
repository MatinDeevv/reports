# Target platform architecture

Recommendation: clean integration spine, Python-first research/data/control plane plus isolated C++ performance packages only behind deterministic contracts. No broker SDK outside adapters.

```text
raw immutable capture -> data catalog/quality -> versioned datasets
  -> features/labels -> research experiments -> canonical simulator
  -> approval/risk -> paper OMS adapter -> live OMS adapter
  -> reconciliation/monitoring -> attribution/reporting
```

Proposed tree:

```text
platform/
  packages/domain/        # immutable events, instruments, orders, ledgers
  packages/data/          # capture, catalog, quality, dataset manifests
  packages/research/      # features, labels, experiments, validation
  packages/simulation/    # event replay and golden ledgers
  packages/risk/          # independent pre/post-trade controls
  services/oms/           # durable intent/outbox/reconciliation
  adapters/mt5/           # isolated broker-specific implementation
  apps/terminal/          # read-only operator UI
  infra/ docs/ tests/
```

Rules: domain imports nothing; research cannot import OMS/broker; simulator and paper consume same event/order contracts; adapter implements contracts only; reports consume immutable ledgers; notebooks call versioned packages; live image contains approved signed artifacts only; CI enforces dependency graph and separate credential/network policy for research/simulation/paper/live.
