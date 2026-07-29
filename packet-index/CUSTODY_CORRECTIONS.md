# Custody corrections

Two transcription/integration defects were detected by fail-closed audits and
are preserved here rather than silently repaired.

## Support archive hash

The authoritative clean preflight report and a fresh hash of the delivered
22,049-byte archive give:

`0545b19d6ef793101f10e272bd7557a1d41c55eebc91a489471d8d481af49498`

An intermediate controller summary later transcribed a different suffix
(`0545b469...`).  The incorrect summary value was never an input-manifest
record and was caught by the packet builder's source-archive hash gate.
`PROVENANCE.md`, the builder, and the final manifest use the authoritative
`0545b19d...` value.

## BD-oriented second-cover derivative

To reuse the graph formulation's BD pair-stabilizer cover in the labeled
formulation, a derived copy of the exact three-orbit second-row cover changed
the orbit-0 representative to `1*00000*`.  Its unused orbit-2 member hash was
mistyped by one character:

- stored derivative: `bc3bd494ac386f013...`;
- canonical and independently recomputed: `bc3bd494ac386b013...`.

The selected BD/orbit-0 record is exact: size 384 and member hash
`8084598a...`.  The erroneous orbit-2 field changes no CNF clause, because
every BD subformula selects orbit 0, but the map files hash-link the literal
typo-bearing derivative.  The final independent BD audit therefore:

1. preserves the flawed source derivative verbatim;
2. recomputes the complete partition independently;
3. checks the selected BD record directly;
4. emits a corrected derived cover; and
5. states the precise dependency boundary in its report.

No claim relies on treating the flawed derivative as a correct full
three-orbit ledger.

## Manifested bytecode selection

The first packet-shaped integration replay found that a generic
`__pycache__` exclusion removed
`agent_f5_deep/__pycache__/build_closure_index.cpython-314.pyc`, even though
the exhaustive 535-file deep manifest names that literal producer-era file.
Including all bytecode then correctly failed in the opposite direction
because a later transient `check_leaf_trace.pyc` was not in the manifest.

The final selector therefore retains exactly the five gate-run bytecode paths
named by nested SHA manifests and excludes transient or fresh-unpack
bytecode.  The corrected packet-shaped replay accepts the deep manifest and
all 118 complete traces.  This changed custody only, not any formula, trace,
or theorem.

## Informational exchange-search JSON paths

The v1 compiled clique-exchange benchmark failed to escape Windows
backslashes in its informational `witness` field.  The five raw reports and
their hashes are preserved.  `aggregate_exchange.py` escapes only that field
in memory, verifies the fixed raw hashes, rechecks every 21-row witness
directly, and emits valid `EXCHANGE_AGGREGATE.json`.  No upper-bound claim
depends on those bounded search reports.

## Orbit-label mismatch caught earlier

The graph names AC/BD/E do not equal the integer orbit numbers used by the
labeled formulation.  Literal member-set hashes show:

- graph AC = labeled orbit 1, size 480;
- graph BD = labeled orbit 0, size 384; and
- graph E = labeled orbit 2, size 240.

This audit invalidated an attempted union that would have counted AC twice
and left BD open.  The withdrawal and exact correction are append-only in
`ACTIVE_TIME_LEDGER.md`.

## Conservative active-time and cadence audit

A final independent audit found that the displayed active total still
included a 900-second blocked wrapper interval and that five earlier
one-second-resolution comparisons accumulated 62 seconds in the
nonconservative direction.  Checkpoint 29 subtracts both.  A subsequent
checkpoint also accounts for the additional 26-second raw-versus-civil
difference between checkpoints 28 and 29.  The eight-hour floor is reported
only from the corrected total.

The audit also found six literal checkpoint-cadence overruns: 24 seconds,
2:44, 5:44, 1 second, 1 second, and 6 seconds.  The completion audit marks
the cadence requirement noncompliant; none is silently rounded down to a
pass.

## Nested stop-auditor custody

Checkpoint 28 used “no nested milestone ZIPs” and “no fresh-replay working
directories” too broadly.  The selector excludes such duplicates at the
gate root, but deliberately retains one compact independent-audit ZIP and
two fresh-replay trees *inside* `agent_stop_audit/`.  The latter are named by
that audit's exhaustive local manifest.  The final selection audit pins the
exact three exceptions so the rationale cannot admit later workspace debris.

## Root manifest hardening

The candidate root replay checked every listed member hash, while the packet
builder separately rejected archive extras.  Before final build, the root
entry point was strengthened to fail on duplicate manifest paths, path
escapes, missing or changed members, and extracted files absent from the
manifest.  A second clean pre-final extraction exercises this stricter
version and passes the candidate/final payload-identity comparison.
