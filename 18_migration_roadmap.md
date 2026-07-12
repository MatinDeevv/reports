# Migration roadmap

| Phase | Objective | Gate / do not proceed if |
|---|---|---|
| A Freeze | hash/record repos, artifacts, secrets plan, legacy archive | do not alter source or use damaged WSL checkout as truth |
| B Spine | domain contracts, CI, environment isolation, ADRs | do not import legacy runtime directly |
| C Data | DataPipeline extraction and immutable raw/catalog | stop if source/hash/gap lineage fails |
| D Simulation | canonical event simulator + golden ledgers | stop if legacy ledger cannot reproduce/explain delta |
| E Research | feature/label/artifact registry, holdout governance | stop on leakage, missing manifest, trial loss |
| F Risk | canonical broker-reconciled risk state | stop if stale state/flatten failure |
| G Paper | durable OMS, replay, reconciliation, shadow | stop on intent/fill mismatch or restart duplicate |
| H Live readiness | security/canary/runbooks/disaster drills | stop unless independent approval grants capital |
| I Archive | replace consumers, preserve tags/evidence | do not delete unique evidence |

First 30 actions are in `20_open_questions_and_required_experiments.md`; first ten reduce evidence/safety uncertainty before feature work.
