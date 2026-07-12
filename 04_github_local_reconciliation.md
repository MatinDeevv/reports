# GitHub/local reconciliation

Observed 2026-07-11 using connected GitHub metadata and live read-only `git ls-remote` HEAD checks.

## Counts

| Surface | Count | Notes |
|---|---:|---|
| Local directories | 28 | All contain `.git` |
| Connected `MatinDeevv` repositories | 24 | Public + private visible to authenticated account |
| Connected `Aphelion-Research` repositories | 8 | Public + private visible to authenticated account |
| Remote portfolio total | 32 | Across two owners |
| Local/remote identity matches | 28 | Includes two empty repositories |
| Nonempty local HEAD = live remote HEAD | 26/26 | Exact SHA match |
| Local-only | 0 | None observed |
| GitHub-only | 4 | Source not audited locally |

## GitHub-only repositories

| ID | Repository | Visibility | Default branch | Remote size (KiB) | Audit disposition |
|---|---|---|---|---:|---|
| G001 | `MatinDeevv/fatimaphotography` | private | `main` | 225,108 | Out of supplied local perimeter; reconcile separately before any firm-wide archive decision |
| G002 | `MatinDeevv/voiceapp` | public | `main` | 73 | Non-trading application; source absent locally; remote-only classification |
| G003 | `MatinDeevv/bot` | private | `agents/mass-emailer-bot-integration` | 10,947 | Non-trading automation; unusual default branch; security review required before firm-wide disposition |
| G004 | `MatinDeevv/massemakierl` | private | `main` | 10,947 | Likely related to `bot` by identical reported size; source comparison required |

## Material discrepancies

1. `R008 Aphelion-Research/WSL`: live/local HEAD SHA agrees (`1cabddbd...`), but working tree records 3,297 tracked deletions and contains no checked-out files. Treat as evidence-preservation failure, not an empty repository.
2. `R018 MatinDeevv/dataset` and `R027 MatinDeevv/vm`: both local and remote shells have no commit/HEAD.
3. `R007 Aphelion-Research/Website` and `R014 MatinDeevv/bmd` share exact HEAD `044037c1...`, file counts, and bytes despite different remotes. They are repository-level duplicates pending remote history comparison.
4. `R003 Aphelion-Research/from` is five commits ahead in lineage relative to `R020 MatinDeevv/from` and has a different current SHA; component-level diff determines donor status.

Remote branches, issues, PRs, and CI histories were not mutated. Branch depth beyond available clone refs and connected repository metadata is recorded as a confidence limitation where material.
