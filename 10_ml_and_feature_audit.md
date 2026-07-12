# ML and feature audit

- P0: Dominion `gold_feature_pack.py:11-21` makes each day’s final Asian range available earlier via `transform("last")`; rebuild causally.
- P1: VORTEX label `shift(-horizon)` is not purged at WF boundary (`labels\labeling.py:44-61`, `validation\walk_forward.py:280-294`).
- P1: Aphelion-nueral hard-codes dataset ID/trust/baseline with no tracked output (`machinelearning\training\train.py:31-34`).
- P1: Future-engine says 99-D in docs but builds 107-D; missing fields default to zero. Bind schema/hash and hard-fail.
- P1: Dominion Hydra unsafe load/truncation-padding; all model artifacts untrusted until signed/typed.

Keep DataPipeline compiler contracts, Future-engine feature/replay patterns, FROM validation discipline, and VORTEX approval-gate pattern. No model artifact is promotable.
