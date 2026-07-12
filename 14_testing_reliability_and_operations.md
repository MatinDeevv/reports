# Testing, reliability, and operations

Inventory finds tests but not adequate production proof. Root CI exists only in `Aphelion-Research--dominion` and `MatinDeevv--merger`; nested CI under copied subdirectories is inert. Dominion CI does not run full suite/coverage and native job is build-only. VORTEX/DataPipeline source has useful test surfaces but no audit-time execution occurred.

Required gates: deterministic unit/contract/property/golden/replay suites; no-write test harness; mandatory root CI; coverage trend not a substitute for assertions; package install smoke; dependency/SBOM/license/vulnerability check; production artifact provenance; fault injection for storage, duplication, broker timeout, restart, partials, stale state, and flatten; measurable SLOs and alert runbooks.

DataPipeline needs package-root repair (`pyproject.toml` points at nonexistent `data/mt5pipe`), boundary test repair, append locking, and corrupt-vs-empty distinction before CI credibility. WSL tooling is useful for audit/code-intel only after authenticated/local RAG bridge hardening.
