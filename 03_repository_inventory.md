# Repository inventory

`repository_inventory.csv` and `.json` are canonical machine-readable inventory: remote, branch, HEAD, commits, files/bytes, tests/manifests, and worktree state for all 28 roots.

| Class | Count | Finding |
|---|---:|---|
| Local Git roots | 28 | 100% inventoried |
| Initialized with HEAD | 26 | Content/commit inspected |
| Unborn shells | 2 | `dataset`, `vm` |
| Damaged checkout | 1 | `Aphelion-Research--WSL`: 3,297 staged deletions |
| Exact duplicate | 2 | `Website` = `bmd`, HEAD `044037c1...` |
| GitHub-only | 4 | Outside local scope |

Groups: selective donors (DataPipeline, FROM, VORTEX, Future-engine, cpp-cooker, wsl); historical duplicated platforms (dominion, GIGA-NI, Aphelion-Reasearch, Aphelion-nueral, merger); legacy FROM pair; non-platform/educational/site/stub repositories. Every directory also appears in `repository_scores.csv`.
