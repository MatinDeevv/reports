# Security and supply chain

No confirmed non-placeholder credential value is included in this audit. Paths/types only were reviewed.

| Severity | Finding | Evidence |
|---|---|---|
| P0/P1 | Generated strategy executes in host interpreter | Dominion/GIGA/Aphelion copies `hephaestus\validator.py:317-326` uses `exec`. |
| P1 | Claimed sandbox is blacklist-only; inherits environment/network | `hephaestus\sandbox.py:48-112,163`. |
| P1 | Nacktester raw strategy execution | `aphelion_lab\strategy_runtime.py:161`. |
| P1 | Archived AGI accepts Python and `shell=True` | `archive_runners\overnight_runner.py:152,168`. |
| P1 | Runtime unpinned install | Dominion `scripts\fetch_cross_asset.py:40`. |
| P1 | Root CI absent in 26/28 repos; nested workflows inert | Git root inspection. |
| P2 | Tracked `k8s\secret.yaml` with placeholder credential names | `MatinDeevv--dominion\dominion\k8s\secret.yaml`. |
| P2 | Unsafe artifact deserialization | Dominion `machinelearning\regime\detector.py:227-247`; VORTEX `models\registry.py`. |

Containment: deny all Hephaestus/Nacktester/AGI execution; use OS/container sandbox with allowlisted dependencies and no secrets/network; remove runtime installs; pin actions/images/vcpkg/Python hashes; activate root CI; sign artifact manifests; rotate any real credential if later history scan finds it.
