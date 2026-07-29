# Provenance

- Research date: 2026-07-27 through 2026-07-28, America/Los_Angeles.
- Canonical resolver archive expected and observed SHA-256:
  `d4bf2ebe7adf152785f824a8f17a4c52bd46b70b2645e7617efa0e02530638a4`.
- Closure-support archive observed SHA-256:
  `0545b19d6ef793101f10e272bd7557a1d41c55eebc91a489471d8d481af49498`.
- Both source manifests were checked after separate extraction.  The resolver
  manifest covered 1,276 entries; the support manifest covered 15 entries.
- `custody/REPLAY_REPORT.md` records the clean input-packet replay.
- `ACTIVE_TIME_LEDGER.md` records counted research time, commands, exact next
  residues, checkpoint corrections, and frozen hashes.  Inactive desktop
  gaps, solver-only waits, and wrapper stalls are excluded from the
  eight-hour floor.  Checkpoint 32 gives the conservative pre-final
  reconciliation: `08:39:56` qualifying primary work after subtracting the
  full blocked wrapper and timestamp drift.
- CaDiCaL 2.1.3 and the patched binary-mode `drat-trim` checker are frozen
  with sources, binaries, version output, commands, and hashes inside the
  relevant audit bundles.
- Every claim-specific audit identifies whether it imports or executes a
  production generator.  The principal formula/cover audits reconstruct
  their inputs independently and compare complete ordered clause streams.
- Internet citations and the Łuba repository are retained as provenance for
  the reported \(n(2,7)=21\), but are not converted into local proof.

- The independent stop-audit packet has SHA-256
  `1cf8e4c9fe5639239f4cd0cbef132e4ca40d98b08380521c1d31ef6d49deb71d`;
  its 236-entry internal manifest has SHA-256
  `960d5063b85d95f85a60723cc239f169e54f971bde9f4b264c8ca10c56ae8a38`,
  and its fresh-unpack replay passed.
- The primary post-gate exact-three-joker lower-bound artifact has a 92-entry
  manifest with SHA-256
  `a7e54190ac51a306b72127b050c1a69b49e2900573b30bc1dde0771b32ee7dbb`.
- The separately implemented tabu/repair clique search has a 132-entry
  manifest with SHA-256
  `a97a4fc1b1ad0a64ba4ea6b2d373122e8cdcec6ea60834ed981dd8c74e8ca8d3`.
- The retained lane-C spectral benchmark has a 59-entry manifest with
  SHA-256
  `80358221bab9255bc1328efcd3eb17abdda6ac10d1974c4c6853af55e7e1e55b`.
- The final pre-build recursive hard-tail ledger contains 939 literal run
  records and has SHA-256
  `c6d013535d6783159a15c42bc72a46034d32b23a6bbf86c28598553740bf2e0c`.
- The first complete candidate ZIP64 packet has SHA-256
  `60bb7d9340c1a3593db2bffe4939a7292f715602b5197071aebf5616147486c8`.
  A clean CRC/extraction accepted all 8,350 members; root manifest replay
  accepted 8,349 listed files; and the complete `-SkipHistorical` root replay
  returned zero in 1,854.578 seconds.  The machine-readable replay result has
  SHA-256
  `dd382da8e43648f2367b3fcfd5a77f46bc575dc2bd53eff226f5671a6b9dd99f`.
- The candidate and final mathematical payloads are compared by a standalone
  manifest checker over 8,334 exact path/hash pairs.  Final-only documents,
  replay evidence, and assembly metadata are outside that comparison; no
  formula, proof, trace, witness, input, or hard-tail record is.
- The hardened pre-final ZIP64 packet has SHA-256
  `e70207a9be4d3fb0e326c0ef50264631e8887ce3d6a7de73d20936aa58740a3e`.
  Its second clean extraction accepted 8,362 manifest entries, rejected
  extras and duplicate/path-escape conditions, and passed the 8,334-file
  payload-identity check with empty standard error.  The machine-readable
  result has SHA-256
  `2785a652c0d5853b5564a1b5abee51ab7dca2b976cb87c4c4b4e7eebc8ce7043`.

This archive was assembled only from hash-addressed files in the shared
workspace.  Missing source material was never silently reconstructed and
called original.
