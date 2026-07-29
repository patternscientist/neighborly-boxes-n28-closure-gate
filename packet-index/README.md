# Neighborly Boxes \(n(2,8)\) closure-gate packet

This is a decision-grade **PIVOT** packet, not a resolution of \(n(2,8)\).
It preserves the literal inputs, formulas, models, traces, proof logs,
standalone checkers, mutations, resource measurements, and fresh-replay
records obtained during the closure gate.

The strongest safe headline is:

- the original self-contained interval remains
  \(27\le n(2,8)\le38\);
- the literature-reported but locally uncertified equality
  \(n(2,7)=21\) conditionally gives \(n(2,8)\le35\) and the 635 strengthened
  28-row profiles;
- the exact 1,792-vertex three-joker compatibility graph is now certified
  to satisfy \(21\le\omega(G)\le23\); its no-24-clique upper bound
  conditionally excludes the whole \(f=5\) endpoint case;
- all five strengthened \(f=2\) profiles are conditionally excluded by
  independently checked labeled CNFs and DRAT proofs;
- no 28-family was found and no unconditional exclusion of every 28-family
  was proved;
- the \(f=3,f=4\) lanes, the local proof of \(n(2,7)=21\), and the universal
  27-row invariant remain open.

`CLAIMS.md` is authoritative about epistemic status.  In particular, neither
a citation, a timeout, a partial proof stream, nor a conditional profile
reduction is promoted to an unconditional theorem.

## Replaying the packet

From a fresh extraction on Windows:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\replay.ps1
```

Use `-ManifestOnly` for the quick byte-custody check.  The default artifact-
only replay verifies the packet manifest, regenerates and independently
checks the 635 profiles, and invokes the frozen claim-specific replay entry
points.  It does not fetch packages or reconstruct missing files from the
research workspace.

`artifacts/gate_run/candidate_replay_evidence/` contains the complete clean
new-work replay.  `artifacts/gate_run/prefinal_replay_evidence/` contains the
second clean pass of the stricter duplicate/extra-file guard and the exact
candidate/final mathematical-payload comparison.

The full historical input packet is included under `inputs/resolver_packet/`;
the strengthening package is under `strengthening/`.  New work is grouped
under `artifacts/gate_run/`.  Independently frozen audit bundles carry local
manifests and claim boundaries; smaller consequence/checker directories are
covered by the exhaustive root manifest and replay orchestration.

## Reading order

1. `CLAIMS.md`
2. `GATE_DECISION.md`
3. `N21_CERTIFICATION.md`
4. `MANUSCRIPT_PATCH.md`
5. `UNRESOLVED_RESIDUES.md`
6. `FAILED_FORMULATIONS.md`
7. `HARD_TAIL_RESOURCE_LEDGER.tsv`
8. `CUSTODY_CORRECTIONS.md`
9. `COMPLETION_AUDIT.md`
10. `PROVENANCE.md`
11. `ACTIVE_TIME_LEDGER.md`

`MANIFEST.sha256` covers every archive member except itself.  The root replay
rejects duplicate manifest paths, path escapes, missing or changed members,
and unmanifested extracted files.
