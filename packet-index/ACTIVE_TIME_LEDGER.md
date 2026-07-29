# Active Time Ledger

This ledger records only the primary researcher's active wall-clock research.
Parallel-agent time, idle waits, outages, rate-limit stalls, and opaque
unpolled solver time are excluded.

## Run start

- Local timestamp: `2026-07-27T21:24:14-07:00`
- Time zone: `America/Los_Angeles`
- Active-time total: `00:00`
- Current work: custody preflight, archive hashing, manifest verification,
  separate extraction, and machine/solver inventory.
- Exact completed scope:
  - Located both supplied archives.
  - Resolver packet SHA-256 matches the prompt:
    `d4bf2ebe7adf152785f824a8f17a4c52bd46b70b2645e7617efa0e02530638a4`.
  - Closure-support outer SHA-256 recorded:
    `0545b19d6ef793101f10e272bd7557a1d41c55eebc91a489471d8d481af49498`.
- Exact next residue: extract each archive into its own directory, locate and
  verify each embedded manifest without modifying the source archives.
- Newly frozen artifacts:
  - `ACTIVE_TIME_LEDGER.md` (hash to be recorded at the next checkpoint,
    because this append-only file necessarily changes during the run).

## Checkpoint 1

- Local timestamp: `2026-07-27T21:39:42-07:00`
- Active-time total: `00:15:28`
- Current command or process:
  - Primary: compiling and calibrating a new exact-three-joker clique
    decision engine; next bounded target is a 24-clique.
  - Independent clean resolver replay: running in the packet-preflight
    worker's isolated directory, with live CPU/output polling.
- Exact completed scope:
  - Extracted the two archives into separate directories and verified all
    `15/15` support-manifest records and all `1276/1276` resolver-manifest
    records with zero failures.
  - Recorded that the resolver reconstruction narrative has a count/timestamp
    inconsistency even though its delivered cryptographic manifest is valid;
    a clean replay of the delivered tree is therefore mandatory.
  - Replayed the closure support: regenerated all 635 profiles byte-for-byte,
    independently obtained `11+346+273+5`, checked the conditional
    `n(2,8)<=35` and `80<=J<=88` arithmetic, and rejected all four supplied
    table mutations.
  - Machine baseline: Windows 11 build 26200, x64, 14 logical processors,
    68,192,501,760 physical-memory bytes, and 1,396,397,821,952 free disk
    bytes at inventory time.  Python 3.14.4, Clang 19.1.5, GCC 6.3.0 on the
    default path, Rust 1.89.0, and Node 24.15.0 are present; no general SAT
    solver or standard DRAT/LRAT checker was initially found.
  - A copied GRASP formulation restricted to exactly three jokers reached a
    best clique of 21 in 60 seconds.  This is diagnostic only.
  - The new exact engine recovered a literal exact-three-joker 20-clique.
    Two independent pair checkers accepted all 190 pairs (`d1=92,d2=98`).
  - A tempting packet file named `...MAXJ3_BEST24...` was checked and is
    **not** an exact-three-joker core: its histogram is
    `h0=1,h1=3,h2=5,h3=15`.  It is excluded from the lane-A premise.
- Exact next residue:
  - Run bounded target-24 exact searches across the eight audited
    second-row orbits.
  - In parallel, extend the NBCLQ1 trace format/checkers to the exact-joker
    layer and construct the graph-selection CNF/proof lane.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `39efeb935b88f86b62da9b8bacabce1b52ddfaae789c22c5d5c187c5eaef3684`
  - `work/closure_support/strengthened_profiles.tsv`:
    `629ed7f3fe988b9133b5d59c540e43103a49c4614ddae18277bf75907d46c081`
  - `work/gate_run/f5_j3_target20_witness.txt`:
    `dfbd59dbaa7ce0a8d5213acb61eb4184ca3cfc25adf92ae77e7dc563298532e3`
  - `work/gate_run/f5_j3_decision.cpp`:
    `3e8628e442fc13256fee0b0dafdba0c60d78eedc4ce2faec58679d53a7458283`
  - `work/gate_run/f5_j3_decision.exe`:
    `a4bb9f3c05e1d0d614ef540b52bae8d8b29492eee3f88dbceacb9ec16ede35e8`

## Checkpoint 2

- Local timestamp: `2026-07-27T21:55:43-07:00`
- Active-time total: `00:31:29`
- Current command or process:
  - No opaque solver remains alive.
  - Primary is changing the proof-producing SAT toolchain after two bounded
    CaDiCaL-on-Windows compilation failures.
  - Independent exact-trace worker is adding an exact-three-joker NBCLQ1
    mode and two checkers.
- Exact completed scope:
  - The independently extracted **delivered** resolver tree replayed all 34
    phases successfully in 404.373 seconds, with 268 `PASS`/`ACCEPT` lines,
    no failure marker, and empty stderr.  This validates the delivered tree
    despite the earlier provisional/final narrative discrepancy.
  - A frozen `n(2,7)` audit now contains a literal 21-family accepted by two
    independent checkers over all 210 pairs (`d1=90,d2=120`) and rejects six
    mutation classes in both checkers.  It also establishes that supplied
    target-22 traces `f=1..6` are incomplete stubs and only `f=7` is
    complete.  Therefore equality `n(2,7)=21` is still literature-dependent;
    locally the interval remains `21<=n(2,7)<=23`.
  - Split the exact-three-joker target-24 search across all eight audited
    second-row orbits.  Discovery engine results:
    - closed: orbit 0 (5 nodes), 1 (1), 2 (56,696), 5 (1), 7 (1);
    - timed out, no conclusion: orbit 3 (2,605,056 nodes), orbit 4
      (2,908,160), orbit 6 (2,715,648), each at 180 seconds.
    These logs are diagnostic until trace/SAT proof replay.
  - Cloned pinned official sources:
    - CaDiCaL `rel-2.1.3`, commit
      `f13d74439a5b5c963ac5b02d05ce93a8098018b8`;
    - DRAT-trim commit
      `2e3b2dc0ecf938addbd779d42877b6ed69d9a985`.
  - CaDiCaL build attempt 1 failed on MinGW unlocked-I/O symbols.  Attempt 2
    failed because the MSVC-target Clang environment lacks `unistd.h`.
    Attempt 3, with explicit MinGW, `NUNLOCKED`, and `psapi`, exceeded its
    300-second cap and left no executable.  None is used as evidence.
- Exact next residue:
  - Compile the small DRAT checker and obtain/build a smaller DRAT-emitting
    CDCL solver; generate graph-selection CNFs for the eight exact-j3 orbits.
  - Benchmark the three hard orbits and validate easy-orbit UNSAT proofs plus
    the 20-clique SAT calibration before interpreting open-case results.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `aad207f7bfa04c078a09185eb426adaad582975f78d1d20b993ce312aca29be0`
  - `work/agent_packet_replay/packet_preflight/REPLAY_REPORT.md`:
    `9c0777ae8b83e6e7f02b30cee0e4425ec34cc13103c1db4838e1cd416f105a09`
  - `work/gate_run/agent_n21_audit/MANIFEST.sha256`:
    `e3bc7fb722ec38fa7717b2443ef10890f651c3eb8d10a938037d3369bfcb76a7`
  - Updated `work/gate_run/f5_j3_decision.cpp`:
    `2c0b949377773ad79f316100e7a48aebb7b70866ce9b225ce74271c2781b2b7a`

## Checkpoint 3

- Local timestamp: `2026-07-27T22:12:38-07:00`
- Active-time total: `00:48:24`
- Current command or process:
  - Primary: independently checking the graph-CNF semantics and preparing
    complete-model calibration; no unpolled solver is running.
  - Exact-trace lane: five orbit traces are frozen and independently
    replayed; hard-tail traces are bounded research only.
- Exact completed scope:
  - Built CaDiCaL 2.1.3 from pinned source after a successful Git-Bash
    configure and parallel MinGW build; the final static link required an
    explicit archive index.  Built DRAT-trim from pinned source with the
    Windows `getc_unlocked=getc` portability definition.
  - Toolchain controls passed:
    - a one-variable SAT formula returned exit 10 and model `1`;
    - a contradictory one-variable formula returned exit 20, emitted a
      non-binary DRAT proof, and DRAT-trim returned `s VERIFIED`.
  - The self-contained exact-j3 trace lane independently reconstructed:
    1,792 vertices, 1,142,400 compatibility edges, the full 5,760-element
    anchor stabilizer, and eight transitive second-row key classes.
  - Both independent trace checkers accept complete target-24 UNSAT traces
    for orbits 0, 1, 2, 5, and 7 (node counts 9, 1, 31,663, 1, 1).
    Certified symmetry-weighted coverage is
    `675/1275 = 52.94%`.  Orbits 3, 4, and 6 remain open.  Both checkers
    reject a 60-second capped orbit-4 trace and reject eight trace plus six
    witness mutations.
  - A materially different graph-selection CNF for target 24, orbit 0 was
    generated (`4415` variables, `24289` clauses).  CaDiCaL proved it UNSAT
    in 30.58 wall seconds, producing a 25,427,210-byte DRAT proof.
    Independent DRAT-trim replay verified the proof in 35.371 seconds using
    11,401,795 resolution steps.
  - Mandatory calibration warning: on the initial DP-cardinality CNF for
    the known target-20 orbit-2 SAT case, CaDiCaL did not recover a model
    within 90 seconds.  The capped output is not evidence against SAT; the
    encoding must be strengthened or calibrated by a complete translated
    model before open-case timings are interpreted.
- Exact next residue:
  - Add an independent generator/CNF semantic checker and construct a
    complete satisfying model from the replayed target-20 witness.
  - Run SAT/UNSAT mutation failures and benchmark proof-checked orbit 1/2
    CNFs; use binary proofs for hard cases after checking equivalence.
  - Start profile-aware `f=2` generation only after the same stack passes
    its calibration gates.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `3b2d4b67c2267daeabeffec7b621267178dbdbe04da7088101c46bfb1d224f14`
  - `work/tools/cadical-rel-2.1.3/build/cadical.exe`:
    `78e685ab33113fbd45ab11d9926841152bc38a2b0faf92468ba0098271889898`
  - `work/tools/drat-trim/drat-trim.exe`:
    `6b4ad02e0aa6bf476d4905d06f11e909b20d4619caf942faed1079e4c8db0291`
  - `work/gate_run/agent_f5_trace/MANIFEST.sha256`:
    `15497426f360ebae87c045608060c879b2a7ec090b2d0171e4e46476d9d01d41`
  - `work/gate_run/f5_j3_target24_orbit0.cnf`:
    `9f8147ffe3c65016b88a6f19102dff0fc9519e06f826906447beaac7b47b711c`
  - `work/gate_run/f5_j3_target24_orbit0.drat`:
    `74ed426dc4beeb7a367ab82bcd6c4f47ed91ddfc9561db6ef825cc10feabe257`

## Checkpoint 4

- Local timestamp: `2026-07-27T22:29:49-07:00`
- Active-time total: `01:05:35`
- Current command or process:
  - No solver is alive after the most recent 180-second cap.
  - Primary is redirecting hard `f=2` cubes to a stabilizer-orbit split and
    stronger structural encoding; independent workers continue CNF audit,
    `f=5` hard-tail measurement, and dimension-seven calibration.
- Exact completed scope:
  - Implemented a profile-aware `f=2` graph-CNF formulation with the unique
    anchor `00******`, exact profile counts, a three-cube guaranteed-row
    cover, all incompatibility clauses, exact total 27 after the anchor, and
    all sixteen coordinate-side lower bounds.
  - Profile 1 cube AC generated with 2,064 selection candidates, 727,896
    nonedge clauses, 163,042 total variables, and 1,306,697 clauses.
    CaDiCaL returned UNSAT in 5.82 real seconds (770 conflicts, 9,355
    decisions, peak 156.06 MB).  The 4,808,739-byte binary DRAT proof is
    independently verified: 1,409 proof lemmas in the core and 52,506
    resolution steps, 6.916-second check time.
  - Identified and repaired a checker portability defect: upstream
    DRAT-trim opens a binary proof with text mode on Windows, so byte `0x1a`
    truncated the stream at 2,691 bytes.  A two-line source derivative opens
    the proof as `rb`; it reads all 4,808,739 bytes and verifies.  The
    original pinned source remains untouched beside the derivative.
  - Profile 1 cubes BD and E did **not** close under 120-second default
    CaDiCaL caps.  Incomplete proof streams are 44,650,496 and 29,696,000
    bytes respectively and support no claim.  A separate 180-second
    `--unsat` run on BD also timed out.  This establishes a real hard-tail
    split inside one profile and rules out interpreting the easy AC cube as
    representative.
  - The initial target-20 graph-CNF positive calibration also timed out at
    90 seconds; complete translated-model checking is still required before
    the CNF lane is trusted broadly.
- Exact next residue:
  - Split BD/E on a complete set of anchor-plus-designated-row stabilizer
    orbits and audit coverage independently.
  - Add exact head-section consequences (and, if economical, the endpoint
    `e2` interval) before another hard-cube benchmark.
  - Generate representative cubes for profiles 2--5 only after measuring
    whether the new split changes the hard tail materially.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `76d5cb46db7b7182053ea457e787a237479810a0b8485cb5918f9e08144495ef`
  - `work/gate_run/f2_profile_cnf.py`:
    `b0cb314c0a953787513b1959845c9995879bd401d3c83a87ca47e9c6c014661c`
  - `work/gate_run/f2_profile1_cube0.cnf`:
    `82c7ca26d39720488c79b5154fee3792eda051d9ee8596ce96956f0fcdeb6b33`
  - `work/gate_run/f2_profile1_cube0.dratb`:
    `60e51fd818829009769d4e360a61ed00c0c776066f9467a2b33b5e66ee2afdba`
  - `work/tools/drat-trim/drat-trim-win.c`:
    `1f5f5b2896ff6f27a81d323bd0bdbb97d5b722baaeed64596c56f8a533f8a403`
  - `work/tools/drat-trim/drat-trim-win.exe`:
    `daaafae7d7b1d33e0c081b8061494fe42f1cc5f7f947aacc5a78961ddb7a8b08`

## Checkpoint 5

- Local timestamp: `2026-07-27T22:42:04-07:00`
- Active-time total: `01:17:50`
- Current command or process:
  - No primary solver is alive after a 180-second cap on the profile-1 BD
    formula with a single third-row orbit-representative disjunction.
  - Primary is replacing that weak disjunction by separately bounded,
    proof-producing third-row orbit cubes.  Independent workers are auditing
    the complete `f=2` symmetry and CNF semantics, measuring the `f=5` hard
    orbits, and testing a bounded dimension-seven SAT lane.
- Exact completed scope:
  - The coarse profile-1 BD orbit-break formula retained 163,042 variables
    and 1,306,698 clauses.  It timed out after 180.134 wall seconds; its
    34,975,744-byte partial binary proof is incomplete and supports no UNSAT
    claim.  The corresponding E formula and the earlier unsplit BD/E runs
    remain unresolved.
  - Exact anchor-plus-designated stabilizer enumeration gives 20 third-row
    orbits covering all 675 remaining compatible two-joker candidates in the
    BD cube, and 16 orbits covering all 732 in the E cube.  The intended
    next split fixes one representative in each separate cube; the orbit
    lists are not yet promoted to certified coverage pending a checker that
    does not import the generator.
  - The independent `f=5` CNF audit is complete.  It independently rebuilt
    1,792 vertices, 1,142,400 edges, all 5,760 anchor-stabilizer actions, and
    the eight second-row orbits.  It matched every one of the target-24
    orbit-0 formula's 24,289 clauses, replayed the 25.4 MB DRAT proof, and
    verified a distinct target-20 family as a complete satisfying assignment
    of its 68,220-clause calibration formula.  Nine malformed model/CNF/map
    cases and two bad proofs were rejected.  This certifies only target-24
    orbit 0, not all of `f=5`.
- Exact next residue:
  - Generate explicit profile-1 BD third-row orbit cubes and benchmark
    small-, medium-, and large-weight representatives before expanding the
    cover.
  - Add independently justified head-section constraints if the explicit
    orbit split leaves a flat hard tail.
  - Incorporate the independent `f=2` audit only after its fresh replay and
    manifest pass.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `7591dfb6a5f5c4e575ba8fc93de4041ffcb9690268410c61183b6041e0c0bff3`
  - `work/gate_run/f2_profile1_cube1_orbitbreak.cnf`:
    `bcb5ca7cc12a8b6fa49b99b160901fa31ab257991414fa2b334b8385ebdd8ed1`
  - `work/gate_run/f2_profile1_cube1_orbitbreak.dratb`:
    `beaeb86ff29a3017ef9b4f0d9b3f01000cba868b0f0ed350e185f2ecc53df6cf`
  - `work/gate_run/f2_profile1_cube1_orbitbreak.cadical.run.json`:
    `d30c961172353ff4b752f7478012357aafe289a5caad863f54784419314805ef`
  - `work/gate_run/agent_f5_cnf_audit/MANIFEST.sha256`:
    `0eea829b33dfd57faa74975a9c03176bf0d548cff31a8c78534e94ffb817ecbb`

## Checkpoint 6

- Local timestamp: `2026-07-27T22:59:31-07:00`
- Active-time total: `01:35:17`
- Current command or process:
  - No primary solver is alive at the checkpoint boundary.  The next bounded
    batch will test the final two profile-1 BD third-row orbits while four
    newly completed proofs are independently replayed.
  - Independent workers are auditing the `f=2` formula and orbit cover,
    measuring the three open `f=5` hard orbits, and building proof-producing
    `f=6,7,8` endpoint calibrations.
- Exact completed scope:
  - Materially strengthened the hard profile-1 BD residue from one
    representative disjunction to 20 separate point-stabilizer orbit cubes.
    Each cube is a standard DIMACS formula obtained by adding one audited
    positive selection unit to the same frozen parent formula.
  - Eighteen of the 20 cubes have been measured at a 90-second cap.  Thirteen
    returned UNSAT, with wall times from 5.87 to 88.36 seconds; five
    (orbits 1, 7, 9, 11, 17) timed out.  The two final orbits are not yet
    measured.  Thus the solver-completed symmetry weight is `430/675 =
    63.70%` of the BD third-row cover.  This is partial coverage, not a
    profile exclusion.
  - Nine of the thirteen completed cube proofs (orbits 0, 2, 3, 4, 5, 6,
    8, 10, 12; weight 370) have already passed fresh DRAT-trim replay.
    Four completed proofs await replay.  The capped proof streams from the
    five timeouts are explicitly incomplete.
  - The dimension-seven SAT lane is frozen and replayed: a literal
    21-family satisfies a 1,108,180-clause calibration formula, and complete
    checked covers exclude target 22 for maximum joker counts zero and one.
    Maximum joker counts 2 through 6 remain open after 30-second sample
    timeouts, so `n(2,7)=21` is still not certified.
- Exact next residue:
  - Measure BD orbits 18 and 19, replay all completed proofs, then subdivide
    the five hard orbits under a third-row stabilizer or add exact
    head-section consequences.
  - Generate and measure the analogous 16-orbit E cover only after the BD
    hard-tail model is updated.
  - Incorporate the independent `f=2` audit and endpoint calibrations after
    their self-contained replays pass.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `c5c8cf13d75d55ae29d9a189cbebf1146a7a032da36c9800cdc9d02500479254`
  - `work/gate_run/f2_profile1_cube1_third_orbits.json`:
    `6efdecbaa6746620b6ed2b1ce066e91e9694dd0534bd0eb3f17fd10f8ca5d8a8`
  - `work/gate_run/f2_p1_bd_o10.dratb`:
    `188ceb61d02079af4c3501b0ae4b9a1f93a0b89eb502c5984b9e5bd4c729e076`
  - `work/gate_run/f2_p1_bd_o10.dratcheck.run.json`:
    `01719f4dd01e89f6b8f220b56d3851c102f80bc809d9acd985ae788cf0d8ceb9`
  - `work/gate_run/agent_n21_sat/MANIFEST.sha256`:
    `b225d016b453753e7d9f321406b077ab90632c0c7d2e341c2ed0bad4e5a91c4e`

## Checkpoint 7

- Local timestamp: `2026-07-27T23:18:06-07:00`
- Active-time total: `01:53:52`
- Current command or process:
  - The primary incremental benchmark has stopped at its 180-second wrapper
    cap.  Two independent calibration workers currently have CaDiCaL
    processes alive, so the primary is pausing further concurrent hard
    solves long enough to audit output and avoid treating CPU contention as
    mathematical hardness.
  - The `f=2` semantic/coverage audit, `f=5` hard-tail audit, and `f=6,7,8`
    endpoint calibration remain active and are being polled through their
    workers.
- Exact completed scope:
  - All 20 first-level profile-1 BD orbit cubes have now been measured.
    Fourteen are UNSAT and all fourteen proof objects pass independent
    DRAT-trim replay.  Their symmetry weight is `460/675 = 68.15%`.
    Orbits 1, 7, 9, 11, 17, and 19 timed out at 90 seconds and remain open.
  - Replaced those six first-level hard residues by complete fourth-row
    orbit covers under the pointwise stabilizer of anchor, designated row,
    and fixed third row.  The covers contain respectively 127, 170, 157,
    36, 83, and 90 cubes, with candidate-size sums 444, 448, 432, 481, 472,
    and 435.  These are generated covers pending independent coverage audit.
  - For hard first-level orbit 11, a shared-parent INCCNF benchmark of its 36
    fourth-row cubes was generated.  At a nominal 20,000 conflicts per cube,
    the solver logged the first 23 cubes UNSAT before the 300-second wrapper
    cap.  This is exploratory incremental evidence only: no standard-CNF
    proof was emitted, and cubes 24--36 remain unmeasured in that run.
  - A lower 5,000-conflict rerun logged cube 1 inconclusive and then reached
    its 180-second wrapper cap before a second status.  Concurrent solver
    load makes that wall-time comparison non-calibrated; it supplies no
    theorem and is not used as a tail projection.
- Exact next residue:
  - Let the independent endpoint jobs clear, then benchmark a sparse,
    stratified sample of standard fourth-row cubes with per-process resource
    logs and no competing primary jobs.
  - Prefer a mathematical/head-section strengthening over scheduling all
    663 refined cubes unless the sample predicts high closure.
  - Generate the profile-1 E first-level cover only after the current
    representation is independently audited.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `cb120adb82b1c428518d676775bd5eaddd6a6985105d5c8f7fd3613b4a191e1a`
  - `work/gate_run/f2_p1_bd_o11_fourth_orbits.json`:
    `568adcb6585ba19f728d377b48162262103e580bebbb5687aee7504dbf41b598`
  - `work/gate_run/f2_p1_bd_o11_fourth.inccnf`:
    `c8bcad05d46022be81a2e2e609be812cdef66e14eac481e048918f2de4bc0784`
  - `work/gate_run/f2_p1_bd_o11_fourth_c20k.cadical.run.json`:
    `e45a28c31e0d17a64bdecde1a9cbe50578a2f573b4bc64faa6708d095a56d0b1`
  - `work/gate_run/f2_p1_bd_o18.dratcheck.run.json`:
    `d3df044e45e6964273dd80579e42b6b73b52a86f88712df0fe8b0e6c8917453f`

## Checkpoint 8

- Local timestamp: `2026-07-27T23:36:02-07:00`
- Active-time total: `02:11:48`
- Current command or process:
  - The profile-1 BD spectral benchmark has stopped at its 180-second cap;
    no primary solver remains alive from that run.  An independent worker is
    reconstructing the spectral formula without importing its generator.
  - Parallel workers continue the `f=5` hard-tail freeze and the certified
    endpoint calibration.  Their output is not counted until replayed.
- Exact completed scope:
  - The independent profile-1 `f=2` audit is complete and artifact-only
    replayed.  It reconstructed every one of the cube-0 formula's 1,306,697
    clauses, proved the exact profile and margin semantics, verified the
    binary DRAT proof with two checker builds, and independently proved the
    AC/BD/E and 20-/16-orbit covers.  It explicitly certifies only AC cube
    UNSAT, not BD, E, or the whole profile.
  - Implemented a materially different profile-specific spectral encoding.
    Full unary count networks determine each `(l_i,r_i)` pair, and a layered
    deterministic automaton enforces
    `609 <= sum_i l_i*r_i <= 621`, equivalently `231<=e2<=243` for profile 1
    (`J=81`).  The resulting BD formula has 422,640 variables and 2,773,850
    clauses.
  - On hard BD orbit 11 the spectral formula timed out at 180.128 wall
    seconds.  It reached only about 72.6 solver-process seconds and 7,005
    conflicts; the unstrengthened formula had reached about 30.2 process
    seconds and 16,280 conflicts in a 90.117-second wall cap.  The larger
    encoding is therefore not yet a material improvement and its 36 MB
    partial proof supports no claim.
  - The `f=5` trace lane reports six of eight second-row orbits closed,
    symmetry weight `1035/1275 = 81.176%`; orbits 3 and 6 remain open.
    Orbit 4's new complete trace passed native C++ and independent Rust
    verification.  Final bundle replay is still pending.
  - Endpoint calibration has complete proof-producing `f=7` and `f=8`
    results in the worker lane; `f=6` remains hard and one infrastructure-
    interrupted run is correctly excluded.
- Exact next residue:
  - Await the independent spectral equivalence audit before using even the
    formula semantics as evidence; do not extend its timeout without a
    stronger propagation design.
  - Measure a stratified standard-CNF sample from the exact fourth-row
    covers, then choose between selective cube proof production and a pivot.
  - Start the bounded 27-row invariant sidecar once the current solver load
    clears, keeping it below roughly 20 percent of the gate effort.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `25682496ea6ad1d52a5ed3640b8561bc3159974bf5616be5ce23053719e8ac93`
  - `work/gate_run/f2_profile1_cube1_spectral.cnf`:
    `4adee014ed93fcb7ca2cb954ae24c7c7e746e94e35337a2f9bdab08a516ccbe2`
  - `work/gate_run/f2_profile1_cube1_spectral.map.json`:
    `6f45e476729077a493696830329f853f46dd7d0b16b952b129e6fe5c18621a77`
  - `work/gate_run/f2_p1_bd_o11_spectral.cadical.run.json`:
    `34b61fdd03a81382002f4083b17f3ffc701f330bb3dabf381e325eed89eac0aa`
  - `work/gate_run/agent_f2_audit/MANIFEST.sha256`:
    `860d0ef140133d5b73fd6f73727742d2008460649d3220a29b76ebde9ac02d5f`

## Checkpoint 9

- Local timestamp: `2026-07-27T23:56:26-07:00`
- Active-time total: `02:32:12`
- Checkpoint cadence note:
  - This checkpoint is 20 minutes 24 seconds after Checkpoint 8, exceeding
    the requested 20-minute cadence by 24 seconds while the just-completed
    two-formula result and hashes were captured.  Both solvers were polled
    at 60-second intervals and stopped at their 120-second caps; there was no
    opaque or idle interval.  Subsequent checkpoints will target 18 minutes
    to restore margin.
- Current command or process:
  - No primary solver remains live.  The next lane-C action is a
    structurally varied profile/orbit sample, not an extension of the two
    timeouts.
  - Independent workers are freezing the spectral semantic audit, refining
    the two open `f=5` orbits, and completing endpoint calibration.
- Exact completed scope:
  - Completed all 16 profile-1 E first-level orbit benchmarks at 90 seconds.
    Six orbits (1, 3, 7, 9, 12, 13) are UNSAT with independently replayed
    DRAT proofs; they carry local cover weight `282/732 = 38.52%`.  Ten
    orbits timed out.  Together with AC and the partially closed BD cover,
    profile 1 remains unresolved and shows a substantial hard tail.
  - Independently audited second-row covers for lane C have 5 orbits over
    1,200 exact-three-joker candidates for `f=3`, and 7 orbits over 1,296
    candidates for `f=4`.
  - Implemented the packet's previously unrun labeled-row route with exact
    profile counts, `l_i,r_i>=7`, a fixed audited second-row orbit, and safe
    lexicographic sorting of rows 2--27 only.  Representative rank-0
    formulas have 9,118 variables / 70,066 clauses (`f=3`) and 9,021 /
    69,789 (`f=4`).
  - Both representative labeled formulas timed out at 120 seconds.  The
    `f=3` run reached about 65.2 process seconds and 258,342 conflicts; the
    `f=4` run reached about 68.2 process seconds and 255,006 conflicts.
    Their partial proof streams are incomplete and support no claim.  The
    compact new representation is therefore calibrated as nontrivial, not
    presumed easy.
- Exact next residue:
  - Generate the small- and high-head second-row orbits for the same two
    profiles and compare capped conflict rates to determine whether hardness
    is orbit- or profile-driven.
  - Independently audit the labeled formula and symmetry clauses before any
    completed leaf is promoted.
  - Begin a bounded formulation of the 27-row `e2<=215` / `e2>=217`
    sidecar after one lane-C comparison batch.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `824843511878a7bbd0934be9c70b72f815cbc91a72c5e9249d4fe860e223bc74`
  - `work/gate_run/f3_j3_second_orbits.json`:
    `6e2f5359e04e2adf6b173bee3323983e11763a1b9027bfcaab02782285e49ba8`
  - `work/gate_run/f4_j3_second_orbits.json`:
    `54765b0b705392dd7d9c519ed030aa5c66743bc0015ee3bc184d37b375c856f2`
  - `work/gate_run/f3_profile000_o1_labeled.cnf`:
    `2d2fa370413b6d18a1b1a4db09156d4fcc36d4a0e72ed31563fdd90337b0e628`
  - `work/gate_run/f4_profile000_o1_labeled.cnf`:
    `0acc68752c779518b4335c3814bac9d338930f124d85713a0521c893b36f560f`
  - `work/gate_run/f3_profile000_o1_labeled.cadical.run.json`:
    `8ca7a7d7db04eb6c2f75ac8e359bd0ebf6ca3962dffb0d2225c16df582460018`
  - `work/gate_run/f4_profile000_o1_labeled.cadical.run.json`:
    `9840cf178e78b3b7225069cde2f888f641a1bcc5252d79f72f018ffaea04bf4c`

## Checkpoint 10

- Local timestamp: `2026-07-28T00:12:43-07:00`
- Active-time total: `02:48:29`
- Current command or process:
  - No primary solver remains live.  The 27-row sidecar is paused after its
    second representative anchor pair failed the material-ease test.
  - The three-hour internal manager gate is due at active time 03:00:00;
    before it, primary is consolidating symmetry-weighted closure,
    hard-tail, CPU-hour, and proof-size evidence.
- Exact completed scope:
  - Lane-C labeled-row hardness is flat across six samples: rank-0 and
    last-rank profiles, small and large second-row orbits, and both `f=3`
    and `f=4` all reached 60- or 120-second caps without a verdict.  No
    partial proof supports a claim.  This makes a direct 619-profile
    expansion unjustified on current evidence.
  - Implemented a separate 27-row invariant formulation.  For each of 351
    row pairs an exact unary threshold reifies distance two; global
    cardinalities encode `e2<=215`, `e2>=217`, or the positive calibration
    `e2=216`.  Remaining rows are safely lexicographically sorted after one
    normalized anchor.
  - The supplied 27-family canonicalizes at `f=6` with exactly `d1=135`,
    `d2=216`.  Its pinned `e2=216` formula solved SAT in 1.938 seconds, and
    the standalone DIMACS checker accepted all 137,092 assignments against
    427,179 clauses.
  - Both unpinned boundary queries timed out at 120 seconds for `f=6`.
    Repeating the two queries for the structurally simpler `f=8` anchor also
    produced two 120-second timeouts.  Thus the sidecar has positive
    calibration but is not materially easier than endpoint work; the four
    partial proof streams are incomplete and no invariant claim is made.
  - The independent spectral audit is sealed and replayed.  It reconstructs
    all 2,773,850 clauses and proves two-way equivalence of the product
    automaton to `231<=e2<=243`; it also independently rejects the timed
    orbit-11 proof stream.
- Exact next residue:
  - Perform the three-hour manager gate with literal closure percentages and
    conservative proof-generation/replay projections.
  - If the gate enters pivot mode, preserve one bounded post-gate
    representation change in each of the `f=5`, `f=2`, and lane-C/invariant
    directions rather than extending the current caps.
  - Await the independent invariant semantic audit and endpoint calibration
    packages.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `a0c8abf743d7633795e6fe1c7b47a062d5924be91adf19a9b7a5599092727f98`
  - `work/gate_run/invariant27_f6_eq216.cnf`:
    `67a02fe0c75f3ca2f810b36be139da785391b3a82a1a8820d8a249a6db5c6b0f`
  - `work/gate_run/invariant27_f6_eq216_known27_pinned.cnf`:
    `dafd78e2dcbc78e05e6936b6503baf14185793bac9058defb180f1993518799a`
  - `work/gate_run/invariant27_f6_eq216_known27_pinned.cadical.run.json`:
    `84fa4d4fa90cd8b935e93689d9f9df7442da309ccd8923a109ff958d53436f22`
  - `work/gate_run/invariant27_f6_le215.cadical.run.json`:
    `f87fa7e8a831f5cd561f31adae7d97c162a229b574fdc030043c3ea4f25dfd79`
  - `work/gate_run/invariant27_f8_ge217.cadical.run.json`:
    `22ce8b3ae31b7f332091edf2d7d5c6f70bca1e36e3ba173094dce83ae1720e96`
  - `work/gate_run/agent_f2_spectral_audit/MANIFEST.sha256`:
    `c0f5e4db72490dc54107f8bfc463db4e8f67909cdd441cf9c72a30b1e95e624a`

## Checkpoint 11 — three-hour internal manager gate

- Local timestamp: `2026-07-28T00:24:14-07:00`
- Active-time total: `03:00:00`
- Gate decision: **PIVOT**
- Current command or process:
  - The primary has no solver alive.  The `f=5` deep worker is beginning a
    separately preserved 500,000-node tier on exactly the 35 leaves capped
    by its clean 50,000-node sweep.
  - Independent invariant and endpoint bundles are in final freeze/replay.
- Exact completed scope at the gate:
  - No 28-family, complete open endpoint exclusion, universal 27-row
    invariant proof, or local proof of `n(2,7)=21` exists.
  - `f=5` first-level closure is `1035/1275 = 81.176%`; two second-row
    orbits remain.  Their complete third-row covers contain 120 leaves.  A
    clean 50,000-node sweep closes 85 leaves of local weight
    `1404/1774 = 79.14%`; independent replay accepts all 85 traces in
    189.004 seconds.  Thirty-five leaves of weight 370 remain capped.
  - Profile-1 `f=2` AC is closed.  BD closes local weight `460/675 =
    68.15%`; E closes `282/732 = 38.52%`.  The remainder of profile 1 and
    all of profiles 2--5 are open.
  - Eight lane-C labeled samples spanning `f=3`, `f=4`, profile extremes,
    and second-row orbit extremes close zero leaves.  All 619 profiles
    remain open.
  - The invariant sidecar has a complete positive `e2=216` calibration and
    independent semantic audit, but all four `f=6,8` boundary-query samples
    time out.
  - New-stack endpoint calibration closes `f=7,8`.  In `f=6`, checked
    residues close stabilizer weight `669/1509 = 44.33%`; the three hard
    residues retain `840/1509 = 55.67%` and split into 281 nontrivial
    third-row subcases.
- Numerical gate basis:
  - Continuation condition 1 fails: no witness or complete endpoint proof.
  - Condition 2 fails: no whole open `f` case is closed.
  - Condition 3 fails: although the first `f=5` split exceeds 80%, its
    remaining total proof/replay projection is not yet established below
    72 CPU-hours; other lanes have flat tails.
  - Pivot triggers hold after multiple formulations: E closes less than
    half its local weight; lane C and invariant boundary samples close zero;
    the `f=2`, lane-C, invariant, and `f=6` hard tails are flat or
    non-predictive; and strengthened profile/margin/spectral/lex encodings
    do not materially simplify representative hard residues.
  - The 3,787 current lane-C profile/orbit combinations would produce about
    71.1 GB of partial proofs at the observed mean capped size alone, before
    complete proofs, CNFs, deeper splits, checkers, or replay output.
- Post-gate redirections:
  1. finish the bounded deep `f=5` stabilizer tiers, including the already
     required SAT/DRAT hard-leaf benchmark;
  2. attack `f=2` with a labeled-row/profile formulation rather than the
     current graph-selection CNF; and
  3. test lane C or the invariant through a graph/cube representation
     distinct from the timed labeled formulas, then run the dedicated stop
     auditor.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `2aa66f160b6ca3f3dcab16ec8cbddb61bf8f3a2a7ae3e734ee24dd214caa3408`
  - `work/gate_run/THREE_HOUR_GATE_REVIEW.md`:
    `ea0a5a07a25d926b8bb44f3add8bf4f47cb5c7f0d2844a7172ca96bbd9539c3b`
  - `work/gate_run/HARD_TAIL_RESOURCE_LEDGER.tsv`:
    `bc0e592487ea231c6d7ce53e9ee0cda94c9d3683cf8aaa1edb0afbf2a6e17874`
  - `work/gate_run/agent_f5_deep/native_sweep_50k.json`:
    `9a27be25b121f148baf9cd744d6a9fcd75154152fa4b7e0bd3c2a95b0aa0db84`
  - `work/gate_run/agent_f5_deep/native_complete_replay.json`:
    `b26d3479468d9a6d99d057424de74fa9bf3217abc7ec28cb1cf448792f2f4acd`

## Checkpoint 12 — post-gate labeled-row breakthrough

- Local timestamp: `2026-07-28T00:41:35-07:00`
- Active-time total: `03:17:21`
- Current command or process:
  - The profile-4, orbit-2 labeled-row solver has just returned UNSAT in
    94.339 seconds; its proof check is the immediate next command.
  - An independent worker is reconstructing the new `f=2` formulas without
    importing the generator.  A separate worker has started the required
    lane-C graph-selection representation change.  The `f=5` worker
    continues its bounded 500,000-node tier on the 35 hard leaves.
- Exact completed scope:
  - Generated an exact three-orbit cover for a designated two-joker second
    row under the `00******` anchor: orbit representatives `*1*00000`,
    `10**0000`, and `11**0000`, with weights 384, 480, and 240 summing to
    all 1,104 candidates.
  - Extended the structurally distinct labeled-row formula to `f=2`.
    Every instance has 28 one-hot ternary rows, exact pair distances in
    `{1,2}`, the selected exact profile, maximum six jokers, both coordinate
    margins at least seven, the fixed anchor and second orbit, and safe
    lexicographic sorting only of otherwise undistinguished rows 2--27.
  - In profile 1, labeled orbits 1 and 2 returned UNSAT in 1.667 and 26.613
    seconds and both DRAT proofs independently verified.  Orbit 0 reached
    the 120-second cap in this formulation, but that same orbit is already
    closed by the separately audited graph-selection formula.
  - All three profile-2 orbits returned UNSAT in 22.946, 0.735, and 15.129
    seconds; all three DRAT proofs independently verified.
  - All three profile-3 orbits returned UNSAT in 47.633, 1.276, and 33.951
    seconds; all three DRAT proofs independently verified.
  - Profile-4 orbits 0 and 1 returned UNSAT and their DRAT proofs verified.
    Orbit 2 has returned UNSAT but is not counted as checked until its proof
    replay completes.
  - The independent 27-row invariant audit is frozen and fresh-unpack
    replayed: five formulas match clause-for-clause, the complete pinned
    137,092-variable model is accepted with `d1=135,d2=216`, six mutations
    are rejected, and the four boundary queries remain explicit timeouts.
  - The endpoint-calibration packet is frozen and fresh-unpack replayed.
    It completely checks `f=7,8`; `f=6` remains open on orbits 0--2 with
    unresolved symmetry weight `840/1509`.
- Exact next residue:
  - Verify profile-4 orbit 2, solve all three profile-5 orbits, and obtain an
    independent semantic/cover audit before promoting any `f=2` exclusion.
  - Freeze the lane-C graph-selection redirection and the tier-2 `f=5`
    hard-tail results.
  - Continue to the dedicated stop audit and final custody work; the gate
    decision remains PIVOT unless complete checked evidence changes it.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `705721860cb76aa254f131eb85a209c894571c8c26ec73d117c0d0560c7eced2`
  - `work/gate_run/f2_j2_second_orbits_labeled.json`:
    `5222359795c5984c3c4d81bb4726c3a29a2d30372c0208d5574c11b4c91d8608`
  - `work/gate_run/postgate_f2_labeled/profile1_orbit1.dratb`:
    `c8bd46b59769524b19c0c06628a5fa701c316880dfa05d4745aecb918dbfa5b2`
  - `work/gate_run/postgate_f2_labeled/profile1_orbit2.dratb`:
    `15d6319f9a04690fb6b450b95346a20db81338a3fcfe7d06909d748a63116bc0`
  - `work/gate_run/postgate_f2_labeled/profile2_orbit0.dratb`:
    `1fa557c0d439b5db19def8291255e03494bb00a162dfed0fcf5a164b5ce3f816`
  - `work/gate_run/postgate_f2_labeled/profile3_orbit0.dratb`:
    `a2f894e40a739f9c3f7037bb44e9fee36229f298716a862e5f8a59b6c059b953`
  - `work/gate_run/postgate_f2_labeled/profile4_orbit0.dratb`:
    `bc25a5afb0c8cefd80e90fab9a99af86d297b5a6a36b3b2a91398b8afe7f98eb`
  - `work/gate_run/agent_invariant27_audit/MANIFEST.sha256`:
    `159a6fbfa6405220c989bcdf00e29192c19faafc147c8dab0dac3717848ea9e3`
  - `work/gate_run/agent_endpoint_calibration_packet.zip`:
    `e29be022959800729fbb4854544ae3f08d827e3f6e744ed979874061d81a2e07`

## Checkpoint 13 — complete conditional `f=2` solver coverage

- Local timestamp: `2026-07-28T01:04:19-07:00`
- Active-time total: `03:40:05`
- Cadence note: this checkpoint is `00:02:44` beyond the 20-minute target.
  The interval contained continuous proof generation/replay, the final
  150.834-second proof check was separately launched and polled, and a new
  dimension-seven formulation was generated and calibrated; no idle or
  opaque wait is counted.  The next checkpoint target is shortened to
  `01:22:00-07:00`.
- Current command or process:
  - Four 90-second labeled-row dimension-seven benchmarks (`j=3,4,5,6`)
    are live as separately bounded jobs and are being polled.
  - The `f=5` worker is running a separately preserved 2,000,000-node /
    30-second tier on the final eleven orbit-6 leaves.
  - The independent `f=2` clause/cover/proof audit is fresh-unpack
    replaying; the lane-C graph worker is freezing its two timed residues.
- Exact completed scope:
  - Profile-4 orbit 2 and all three profile-5 orbits now have verified DRAT
    proofs.  Mechanical coverage is 14 checked labeled-row UNSAT instances
    plus one labeled timeout (profile 1, orbit 0).
  - The previously frozen and independently audited graph-selection proof
    closes exactly that remaining profile-1/orbit-0 residue.  Thus the
    solver/proof artifacts cover all 15 combinations of five strengthened
    profiles and three exact second-row orbits.  The integrated exclusion is
    not yet promoted until the fresh audit completes, and in any event is
    conditional on the literature-dependent `n(2,7)=21` strengthening.
  - The independent audit has already reconstructed all 15 CNFs and maps
    clause-for-clause without importing the generator, enumerated the exact
    92,160-action anchor stabilizer and the 384+480+240=1,104 orbit cover,
    replayed all 14 labeled proofs, rejected the partial profile-1/orbit-0
    trace, and passed cover/CNF/map/truncated-proof mutations.  Its literal
    fresh-unpack replay is still running.
  - The lane-C graph-selection representation change produced much larger
    `f=3` and `f=4` formulas on the same two representative residues and
    timed out at 120 seconds.  Independent semantic reconstruction and
    seven mutations per formula pass; both partial proofs are rejected.
  - `f=5` second orbit 3 is now completely closed: all 70 third-row leaves,
    total local weight 834, have exact native traces.  The last leaf required
    3,017,965 nodes / 54.756 seconds and independently replayed in 49.948
    seconds.  Only eleven orbit-6 leaves of local weight 134 remain open.
  - A new dimension-seven labeled-row/weighted-volume formulation is
    calibrated on the already certified `j=1` orbit-0 exclusion: solver
    UNSAT in 7.650 seconds and independent DRAT replay in 7.013 seconds.
    Its first open `j=2` representative remains a literal 120-second
    timeout, so no `n(2,7)=21` conclusion is made.
  - The recursive hard-tail ledger now records 116 bounded solver/checker
    runs, including nested post-gate directories.
- Exact next residue:
  - Freeze the conditional `f=2` integration audit after its literal
    fresh-unpack replay and write a manuscript-ready conditional theorem.
  - Classify the four live dimension-seven representation-change samples;
    expand only if closure rate supports it.
  - Freeze the final bounded `f=5` tail and lane-C graph packets, then
    perform the dedicated stop audit.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `0e9861381beb8d7f9d0636d17c9ed71614582b79d4e211ddc60486df447d83fa`
  - `work/gate_run/postgate_f2_labeled/RUN_SUMMARY.json`:
    `d44ceb24dd62c0ec3b6a613a57571656fdcb66167f5d52c6a8d97950412db5e2`
  - `work/gate_run/postgate_f2_labeled/profile5_orbit2.dratb`:
    `718fa7f5150dc5de8088ffce7c07fe470c9a61d43725f889713c405ff5ecfd44`
  - `work/gate_run/postgate_n21_labeled/j2_o0.cnf`:
    `9d66aa1da800a5a0b3738211ab7c8abb0bc3a97eb303e63c58e39bae96ad0ed2`
  - `work/gate_run/postgate_n21_labeled/calibration_j1_o0_v2.dratb`:
    `832aa341f8533ef0ca224d7c2ec6747c8769379fb3cad1bde60d396031b89582`
  - `work/gate_run/HARD_TAIL_RESOURCE_LEDGER.tsv`:
    `e63749892c457a42c5805428fb6eccf44fbd0329a3f0979053ecb0cabad5eb23`

### Correction to Checkpoint 13 — orbit-label integration mismatch

- Local timestamp: `2026-07-28T01:08:47-07:00`
- Active-time total: `03:44:33`
- The statement in Checkpoint 13 that the graph-selection proof closes the
  lone labeled-row timeout is **withdrawn**.  The independent integration
  audit compared literal orbit members rather than human labels and found:
  - labeled orbit 0, representative `*1*00000`, size 384, member hash
    `8084598a...`, is the graph **BD/cube-1** orbit and is the timeout;
  - labeled orbit 1, representative `10**0000`, size 480, member hash
    `f3a98cfa...`, is the graph **AC/cube-0** orbit and already has both the
    graph proof and a labeled proof.
- Therefore AC is proved twice, E is proved by the labeled formula, but
  profile-1 BD remains unresolved.  There is coverage of only 14 of the 15
  profile/orbit combinations, not 15 of 15.  No profile-1 or `f=2`
  exclusion is certified, conditional or otherwise.
- Immediate exact residue: profile 1 / BD, represented by
  `work/gate_run/postgate_f2_labeled/profile1_orbit0.cnf` and
  `work/gate_run/f2_profile1_cube1.cnf`.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `2b1ef0eb782e723d20b679569ddf08901d3bf2cc4516cafeb5b71ee04c32d196`
  - Graph BD formula `work/gate_run/f2_profile1_cube1.cnf`:
    `3acc7138076c1fcf203c9b5853576d18984d4ee1ef7d62e6d475af176e04bb24`
  - Graph BD map `work/gate_run/f2_profile1_cube1.map.json`:
    `7717d253f59c6d71b60504b577a27e51187f59282180abc93cb3e79cb549d08e`

## Checkpoint 14 — resumed session; BD candidate closure frozen

- Local timestamp: `2026-07-28T06:30:44-07:00`
- Active-time total: `03:55:47`
- Inactive-gap accounting:
  - The desktop/session was not actively advancing the primary run for the
    long wall-clock interval after the last bounded launches.  That interval
    is excluded in full.  The product's authoritative active-goal counter is
    14,147 seconds at this checkpoint, only 15 minutes 42 seconds beyond
    Checkpoint 13 despite the later civil time.
  - No checkpoint cadence breach is charged to the inactive interval; this
    checkpoint remains within 20 minutes of counted active research.
- Current command or process:
  - No solver, proof checker, or worker process is live.  Bounded jobs left
    in custody completed and their literal metadata/output is now being
    inspected before any new work starts.
- Exact completed scope:
  - The audit-discovered profile-1 BD gap was split by its complete,
    previously independently checked 20-orbit third-row cover.
  - A labeled-row subformula fixes the normalized anchor, the graph-BD
    second representative `1*00000*`, and one third-orbit representative;
    only rows 3--27 are lexicographically sorted.  The other profile,
    maximum-joker, distance, and margin constraints are unchanged.
  - All 20 subformulas returned UNSAT, each in 0.77--13.88 seconds.
  - All 20 binary DRAT proofs independently returned checker exit 0 and
    `s VERIFIED`; aggregate proof size is 48,076,240 bytes.
  - This is a candidate completion of profile-1 BD and hence a candidate
    conditional `f=2` exclusion.  It is not promoted until the separately
    implemented formula/cover audit and fresh-unpack replay are inspected.
  - The lane-C graph redirection packet is frozen with a 52-entry manifest,
    fresh artifact-only replay PASS, zero of two residues closed, and an
    explicit NULL closure projection.
- Exact next residue:
  - Inspect and replay the independent BD audit, final `f=5` tail packet, and
    dedicated stop-auditor packet that completed during the inactive gap.
  - If BD semantics and coverage replay, freeze the conditional `f=2`
    theorem and adversarially test its dependency boundary.
  - Continue active research to the full eight-hour floor before final
    packaging; no inactive wall time will be substituted.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `2b11ff3cfcc7134e8abba627f1c363f39dc91907ef2d90f7da174972f878fbf3`
  - BD third-row cover
    `work/gate_run/f2_profile1_cube1_third_orbits.json`:
    `6efdecbaa6746620b6ed2b1ce066e91e9694dd0534bd0eb3f17fd10f8ca5d8a8`
  - BD orbit-0 proof
    `work/gate_run/postgate_f2_bd_labeled/bd_o00.dratb`:
    `c281f668c2ca3cde4234d92b67473e520d37a2ca647e7db34ab4480fbf7394d3`
  - BD orbit-19 proof
    `work/gate_run/postgate_f2_bd_labeled/bd_o19.dratb`:
    `1d174e095ec8942d1aed4e1ca69417ef57653d36438821504f510b3c6494ac25`
  - `work/gate_run/agent_lane_c_graph/MANIFEST.sha256`:
    `7ce502efe73a3831c6d0ea11d13a80e1e2a1e52571a868f88c8406af3ab71192`

## Checkpoint 15 — final audits and packet construction

- Local timestamp: `2026-07-28T06:46:23-07:00`
- Active-time total: `04:11:33`
- Current command or process:
  - Three independent workers are active: the 20-suborbit BD semantic/proof
    audit, the final `f=5` full-trace/fresh-unpack replay, and the dedicated
    stop audit.
  - The primary is drafting the status-separated final documents and a
    ZIP64 manifest/build/verify pipeline.  No primary solver is live.
- Exact completed scope:
  - The recursive hard-tail ledger now contains 262 bounded solver/checker
    records, including all 20 BD solvers and 20 successful proof checks.
  - The independent base labeled audit is frozen and fresh-replayed:
    14/15 coarse `f=2` formulas are checked, and it correctly maps the
    unresolved coarse residue to BD rather than the already duplicated AC
    proof.
  - The final `f=5` literal status is 118/120 checked third-row leaves and
    1769/1774 local weight.  Orbit 3 is 70/70; orbit 6 is 48/50 and
    935/940.  The only unresolved leaves are orbit-6/leaf-0
    `00001***` (weight 2) and orbit-6/leaf-2 `00100***` (weight 3), each
    capped at 5,000,000 nodes / 90 seconds.  A full 118-trace replay is
    running; no whole-`f=5` claim is made.
  - The final packet now has drafted `README.md`, `CLAIMS.md`,
    `GATE_DECISION.md`, `N21_CERTIFICATION.md`, manuscript patch, unresolved
    and failed-formulation ledgers, provenance, and a root artifact-only
    replay entry point.
  - A fail-closed ZIP64 builder selects the source archives, separately
    extracted inputs, full raw gate artifacts (including partial proofs),
    audit bundles, tools, ledgers, and final documents; it creates both a
    member inventory and SHA-256 manifest and streams post-build archive
    verification.
- Audit defect under exact diagnosis:
  - The manually derived BD-oriented second-cover JSON has a one-character
    typo in the unused orbit-2 member hash: `...386f013...` instead of the
    independently recomputed canonical `...386b013...`.
  - The selected BD/orbit-0 record is exact (size 384, hash `8084598a...`);
    the typo changes no CNF clause but is hash-linked by the maps.  The
    auditor is preserving the flawed file verbatim, generating a corrected
    derived cover, and will certify only the selected BD record plus its own
    full partition.  No theorem is promoted until this boundary replays.
- Exact next residue:
  - Finish the independent BD audit and, if it passes, revise the claims from
    14/15 to a conditional full `f=2` exclusion with the defect disclosed.
  - Finish the 118-trace `f=5` replay and stop audit.
  - Freeze final packet documentation, build the archive, extract it into a
    clean directory, and run the manifest plus claim-specific replays.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `ef2a186d8e173c298192c2985951a4063c125be87c3e721fa60c0b300c665bab`
  - `work/gate_run/HARD_TAIL_RESOURCE_LEDGER.tsv`:
    `1f3dc917409c1bc9c348e932b0fa431dce1b057df17d1ea7dd022bdaedcd9c15`
  - `work/build_closure_packet.py`:
    `8a774a576d1f325d339b340b144c2256db46c09c4d15501f98b7732c139fc984`
  - Root artifact replay `work/final_packet_docs/replay.ps1`:
    `3b652a6767c20248cea621c3ce1b9d9f74f31f9c43b3fd6893680c942a659d49`
  - Independent base labeled audit manifest:
    `d0c33e981ac7b44ca74923053dfaf772cca25a7322c745760d7594cc8ae414eb`

## Checkpoint 16 — dimension-seven hard-tail split and final audit boundary

- Local timestamp: `2026-07-28T07:05:22-07:00`
- Active-time total: `04:30:32`
- Current command or process:
  - The `f=5` finalizer has frozen a 651,938,495-byte deep archive and is
    performing a clean extraction plus the complete 118-trace semantic
    replay.
  - The independent `f=2` BD auditor is freezing its corrected second-row
    partition, 20 checked third-orbit proofs, and fresh replay.
  - The dedicated stop auditor is completing the numerical PIVOT assessment.
  - The primary has completed the bounded dimension-seven labeled-CNF split
    and is integrating independently replayed results into the final packet.
- Exact completed scope:
  - The new target-22 labeled formulation calibrated UNSAT on one
    maximum-joker-one second-row residue; its CaDiCaL proof independently
    replayed with `drat-trim`.
  - One unsplit representative for each maximum joker count 2 through 6
    timed out at 90–120 seconds.
  - For the `j=2`, second-orbit-0 residue, an exact point-stabilizer cover
    partitions 470 admissible third rows into 112 disjoint orbits.
  - Six spread-out third orbits were measured.  Orbit 0 closed UNSAT in
    80.727 seconds and its 33,759,444-byte binary DRAT proof independently
    verified in 65.434 seconds; orbits 25, 50, 77, 110, and 111 all reached
    their 120-second bounds.
  - An independent checker reconstructed all 112 third-row orbits and
    accepted the literal run/proof custody data.  Only 1/112 third orbits of
    this one second-row residue is closed; target 22 remains open and
    `n(2,7)=21` remains literature-dependent.
  - The BD auditor has stated a provisional conditional close of all five
    `f=2` profiles, based on the independently corrected three-orbit
    second-row partition, the 20 new verified BD proofs, and the 14
    previously checked labeled residues.  This will not be promoted until
    its frozen fresh replay finishes.
- Exact next residue:
  - Receive and verify the final BD audit manifest/archive/fresh-replay
    outputs, then promote only the conditional `f=2` endpoint exclusion.
  - Receive the final `f=5` and stop-audit packets; preserve the exact two
    unresolved `f=5` leaves.
  - Regenerate the recursive hard-tail ledger, finalize status-separated
    documents, and exercise the root replay before final archive assembly.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `5d4400afe37d45be297474f8a1ecb90d7538f904c85fd975e4fcfbbd757815af`
  - Exact dimension-seven third-row cover:
    `065df4b0e064a62c70a86aa684a64afbab2f56167212c1c7145df9a525b38525`
  - Orbit-0 target-22 CNF:
    `ccf9f28d094aedfb02e49f69e58a2d878a33503ece5edbd9d2f71eb664ce740d`
  - Orbit-0 target-22 binary DRAT proof:
    `2cecc930308b13346b642569f5bd9db39b220eea45846cb586bc0da0c1dace85`
  - Independent `drat-trim` output:
    `4bf2f20e14e7aa3109b7d8816c6b35327682045f2e193e64764398d009232186`
  - `work/gate_run/postgate_n21_labeled/POSTGATE_N21_REPORT.md`:
    `f285bde8058e49b93978f03e11316ae638922c1e4e57e8b100836702e29c2cbd`
  - Independent orbit/custody checker:
    `d1548e59e7af98b738c0fc7cbb797501226806ed422c42d896dcf8452ac58603`

## Checkpoint 17 — exact fourth-row split breaks the f=5 hard tail

- Local timestamp: `2026-07-28T07:24:02-07:00`
- Active-time total: `04:49:01`
- Current command or process:
  - The first bounded fourth-row sweep has completed. No primary solver is
    currently live; its exact 12-case capped tail is the next tier.
  - The proof-producing SAT cross-check is independently running both
    residual root CNFs, while the superseding `f=2` audit and the stop audit
    remain active.
- Exact completed scope:
  - The final `f=5` deep archive passed clean extraction and a complete
    independent replay of exactly 118 traces / 28,163,528 nodes / weight
    1769. Its frozen archive SHA-256 is
    `b86d2aec4e0b8be54e42ece3f72cac54fc4c869cef2e252fb63805baa78338d7`.
  - A new exact fourth-row point-stabilizer cover was generated for the two
    residual triples and independently reconstructed, including every
    candidate-ID list and every greedy coloring:
    leaf 0 has 59 orbits of total weight 719; leaf 2 has 74 orbits of total
    weight 732.
  - Greedy color certificates immediately exclude 23 leaf-0 orbits of
    weight 196 and 33 leaf-2 orbits of weight 288.
  - The remaining 77 fourth-row cubes were searched with a 200,000-node /
    5-second cap using target-23 branch/color traces (equivalent to seeking
    the remaining 20 rows after the externally fixed fourth row).
    Sixty-five cubes of total weight 904 completed UNSAT in 1,822,146
    replay events; 12 cubes of weight 63 capped at 2,400,000 aggregate
    events. No SAT case was found.
  - Thus 121/133 fourth-row orbits and weight 1388/1451 are now excluded
    at this new split. The 65 complete traces still require the new
    fourth-row semantic checker before theorem use.
  - The independent BD auditor caught and disclosed that three initial
    mutation records compared altered objects without invoking the full
    validators. It superseded its preliminary archive and is rerunning
    stronger executable attacks; the conditional `f=2` theorem is still
    withheld pending that clean replay.
- Exact next residue:
  - Build and run the independent fourth-row trace replay, reject all capped
    traces as proofs, and mutation-test the new candidate restriction.
  - Run a deeper bounded tier only on the exact 12 fourth-row survivors and
    preserve a predictive or non-predictive tail ledger.
  - Receive the superseding BD audit and the SAT/stop-audit results, then
    update the gate documents without promoting any provisional claim.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `50961e206d4753a72e496dcd9c0c8b67438f5e8afc12a9b15b4b86863a4db100`
  - Fourth-row cover TSV:
    `21b8631b275a85d63ebadc8fda068e2d4883193401124f0daf541617927ae932`
  - Tier-1 fourth-row sweep ledger:
    `7864b3cfbfacf814d75d220062b62ca1de693ab077b2a992ffac0125b4017bcf`
  - Final `f=5` deep manifest:
    `7de84e5248d2200ffccff49907afce7786a9fbd18e3bfe471efb8d1a9ab61c8d`
  - Final `f=5` clean replay result:
    `c28f1991438b350f5c63b73e758c1534a14758ab9fda75fa7cd7993ff19d281d`

## Checkpoint 18 — hardened f=2 close and fourth-lane checker failure

- Local timestamp: `2026-07-28T07:49:50-07:00`
- Active-time total: `05:14:45`
- Checkpoint-interval disclosure:
  - This checkpoint is 5 minutes 44 seconds past the 20-active-minute
    interval from checkpoint 17. The primary incorrectly launched the
    independent Python trace replay through a shell call that remained
    blocked for its full 900-second bound. The process was not unpolled for
    20 minutes, but the blocked call prevented the scheduled checkpoint.
    This is recorded as a custody/process failure; no mathematical credit is
    taken from the timed-out replay.
- Current command or process:
  - The primary fourth-trace Python replay is stopped after its exact
    900.048-second cap and produced no acceptance output.
  - The `f=5` SAT-tail auditor is running one predeclared complete
    four-worker, 30-second-per-cube color-occupancy tier and proof replay.
  - The stop auditor is waiting to freeze against that terminal evidence.
- Exact completed scope:
  - The superseding hardened `f=2` BD audit passed fresh unpack and replay:
    20/20 BD formulas and proofs, third-row symmetry weight 675/675, six
    actual-validator mutation attacks, and the 15-residue dependency union
    (14 complete dependency proofs) all passed.
  - This closes all five `f=2` profiles **conditionally** on the
    strengthening/profile ledger and the locally uncertified equality
    `n(2,7)=21`. It is not an unconditional endpoint theorem.
  - The corrected derived three-orbit second-row partition is verified. The
    preserved historical orientation file still has its disclosed
    one-character error only in the unused E digest.
  - The direct proof-producing CNFs for both residual `f=5` root leaves were
    independently audited and both timed out at 300.04 seconds; their
    partial proof logs are not proofs.
  - The independent `f=5` SAT auditor calibrated its stack on a known UNSAT
    leaf with checked DRAT plus SAT and truncated-proof mutations. Its
    direct 133-cube tier initially yielded 61 UNSAT and 72 timeouts, with
    no SAT model; proof replay is still required.
  - A materially different color-class occupancy encoding has now been
    independently checked. It dramatically accelerates medium cubes but
    the top cubes still cap; its complete bounded tier is the current
    terminal experiment.
- Exact next residue:
  - Do not rerun the slow Python trace replay. Either use a fast independent
    compiled checker or keep the 65 native traces explicitly provisional.
  - Finish and fresh-replay the bounded color-occupancy SAT tier; freeze the
    exact remaining fourth-orbit list without extending caps.
  - Integrate the hardened conditional `f=2` close and terminal `f=5` tail
    into the final status-separated documents and stop audit.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `1321b8521f936575c7f11fb9f703ec5984b5882abd04ca1f0eed3b0d0e3661c7`
  - Hardened `f=2` archive:
    `6b906096e5e1d8b215a7b0e27cabdaeb3e1bd046c2d39811ab6b8ad9e452eeb9`
  - Hardened `f=2` manifest:
    `810fd78985fc805d887a7cb02f675c535282787d0d5ce3924eb579df66e07d45`
  - Hardened `f=2` audit report:
    `ac3e04bfbd86700cfb2796c1203f8b755455a6a63872a84f072057b19ba9c341`
  - Hardened `f=2` fresh replay:
    `38ba203bff0335e5afc2e9950b5740d4d2de797ada540f45108b8158453fa3ba`
  - Timed-out fourth-trace replay metadata:
    `work/gate_run/postgate_f5_fourth/tier1_replay.json` records
    `timed_out=true`, wall `900.0475836999831`, and empty output.

## Checkpoint 19 — complete exact-three-joker target-24 closure

- Local timestamp: `2026-07-28T08:07:18-07:00`
- Active-time total: `05:32:29`
- Current command or process:
  - No primary solver is live. The newly complete graph theorem is being
    frozen into a manifest, standalone residual replay, combined proof-chain
    report, and fresh-unpack artifact.
  - The independent SAT/PB lane is finalizing its deliberately bounded,
    incomplete second-formulation packet (91/133 fourth cubes, 42 timeouts).
  - The stop auditor is revising its decision against the complete native
    graph theorem and the still-open `f=3,f=4` and dimension-seven lanes.
- Exact completed scope:
  - A compiled independent Rust checker replaced the capped Python replay.
    It reconstructs the graph and all three stabilizer levels rather than
    trusting candidate files.
  - It accepted all 65 tier-1 complete traces
    (1,822,146 events, fourth weight 904), explicitly rejected all 12
    tier-1 capped traces, and rejected four trace/orbit mutations.
  - One predeclared deeper tier was run on exactly those 12 survivors at
    2,000,000 nodes / 30 seconds per case. All 12 completed UNSAT in
    6,099,027 events and fourth weight 63; none reached its cap.
  - A separate compiled replay accepted all 12 tier-2 traces and rejected
    four further mutations.
  - The independently reconstructed greedy color certificates close 56
    fourth-row orbits of weight 484. The 77 complete traces close the other
    77 orbits of weight 967. Hence the last two third-row residues close at
    exactly 133/133 fourth orbits and weight 1451/1451.
  - Combining this with the fresh-replayed six base second-row orbits and the
    118 deep third-row traces proves the unconditional graph theorem:
    the 1,792-vertex exact-three-joker compatibility graph has no 24-clique.
  - Consequently, the whole `f=5` endpoint case is excluded **conditionally**
    on the strengthening ledger and the locally uncertified equality
    `n(2,7)=21`. No claim about `n(2,8)` itself is promoted.
- Exact next residue:
  - Freeze and fresh-unpack the residual and combined `f=5` certificate
    chain; rerun from only frozen files.
  - Attack the opposite conclusion through the independently audited SAT/PB
    packet and preserve its 42 timeouts as non-proofs.
  - Update final claims/manuscript/gate decision: conditional `f=2` and
    conditional `f=5` are closed; `f=3,f=4`, dimension-seven equality, and
    the universal 27-row invariant remain unresolved.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `f84a6d48520791210e20123a61c184a66172125c42f06d1891b4e83de751210a`
  - Fourth-cover JSON:
    `b2a3fa446160908ad3c7a5dc34ef7e14d12be68494abb86d781682b430e09f2`
  - Tier-1 sweep:
    `7864b3cfbfacf814d75d220062b62ca1de693ab077b2a992ffac0125b4017bcf`
  - Tier-2 sweep:
    `fac2dff3fe89ef0207313f34a4eae85a1ea479e6bf19787ad45623919c211eeb`
  - Tier-1 compiled replay:
    `08f8f5cca5287d358dd6faddfee66e28a3201607dd691324898ef6615340c24c`
  - Tier-2 compiled replay:
    `98ef88f198ba9737221a4ee596788346476f9232518d79f35663a45b3f6cc2a5`
  - Independent Rust checker source:
    `315f09071b8892af2c5ce599ac6234024b8e3ce04d499b0d97fb2067202bb4d0`
  - Compiled Rust checker:
    `22c82c2e44eaa13e1eed971053fff8f15c4d81e459f863abeaf546bba232c415`
  - Closure report:
    `8da0d7b782a32576fa3a6d1aea5a6c82d3186c2cd0ed9093a26b8bc48df89a71`

## Checkpoint 20 — fresh-unpack f=5 theorem custody

- Local timestamp: `2026-07-28T08:23:29-07:00`
- Active-time total: `05:48:34`
- Current command or process:
  - The independent SAT/PB lane is completing proof checks and a clean-copy
    replay of its bounded 91/133 fourth-cube scope.
  - The stop auditor is independently fresh-unpacking the final native
    fourth archive and recomputing the revised PIVOT inventory.
  - The primary is integrating the now-certified graph theorem and
    conditional `f=2,f=5` exclusions into the final claims, manuscript,
    replay, and unresolved-residue ledgers.
- Exact completed scope:
  - The final native fourth directory has a 432-file fail-closed manifest and
    was frozen as a 134,102,169-byte archive.
  - A clean directory was populated only by extracting that archive. Its
    replay verified the manifest, independently regenerated all 133
    fourth-row orbits and color bounds, accepted the 65 tier-1 and 12 tier-2
    complete traces, rejected the 12 capped tier-1 traces, and rejected all
    eight mutations.
  - The combined `F5_CLOSURE_CHAIN.json` hash-links the six base second-row
    traces, 118 deep traces, the final 133-orbit cover, all fresh-replay
    results, and the incomplete SAT second formulation.
  - Final-document drafts now state the unconditional no-24-clique graph
    theorem, the conditional whole `f=2` and `f=5` exclusions, and the exact
    remaining `f=3,f=4`, dimension-seven, and invariant gaps.
- Exact next residue:
  - Receive and integrate the SAT/PB and stop-auditor final archives and
    fresh-replay hashes.
  - Regenerate the recursive hard-tail ledger and run the root claim replay
    against the assembled source tree.
  - Continue active mathematical/adversarial work through the eight-hour
    floor before building and fresh-replaying the final gate archive.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `82289290500491d99267171316613e32d44070f495763dcf546c0e09f116d6fc`
  - Native fourth archive:
    `f0bcf108935a4b484459856d653c384bb630879584001c22dcf4dcd565e1a032`
  - Native fourth internal manifest:
    `3e101a60ffeb233fafa6b92e616f60795f5a3e3c64894ee598903800594b9c00`
  - Native fourth fresh-unpack result:
    `f37182de616365964dc45b8f6b4660f95e9e5db756ed0ab95cba40709f9a4ecf`
  - Combined `f=5` closure-chain index:
    `2be380864558dadd2f61578fc97ad420822d0275037defdf418b02aefca65d39`
  - Updated claims ledger:
    `1f9f4efaa0e4a998b6b5b2518ae5ed5b77d1290312a1daea1c3cd504bf1d3835`
  - Updated manuscript patch:
    `c7ace793a21437c612b890839b34c232c67f627c102601124789fe38972dbac8`

## Checkpoint 21 — new h3 profile reduction and lower-bound attack

- Local timestamp: `2026-07-28T08:40:45-07:00`
- Active-time total: `06:05:43`
- Current command or process:
  - The primary is attacking the opposite side of the exact-three-joker
    theorem by searching for a large literal clique and will independently
    verify any discovery.
  - The dedicated stop auditor is freezing its final independently
    recomputed PIVOT packet.
  - No endpoint solver is being credited from a timeout.
- Exact completed scope:
  - The independent SAT/PB `f=5` cross-formulation is frozen and
    archive-only replayed: 91/133 fourth cubes and weight 1072/1451 have
    checked DRAT proofs; 42 cubes and weight 379 remain explicit timeouts.
  - The unconditional graph inequality `h3 <= 23` was applied to the
    conditional 635-profile ledger. An independent partition checker and
    three mutations verify that 65 profiles are eliminated and 570 retained:
    `f=2: 0/5`, `f=3: 26/273`, `f=4: 28/346`, `f=5: 11/11` eliminated.
  - Combining this with the separate conditional `f=2` exclusion leaves
    exactly 565 open conditional profiles: 247 in `f=3` and 318 in `f=4`.
    The coarse lane-C count drops from 3,787 to 3,461 residues.
  - The recursive hard-tail ledger was regenerated with 865 run records.
  - A target-23 boundary sweep closed normalized second-row orbits
    0,1,2,5,7 in both orderings but capped in orbits 3,4,6; this is not a
    target-23 theorem.
  - A deterministic-seed randomized search found a literal 21-clique after
    5,000 trials. It is a candidate lower-bound artifact pending two direct
    checkers and mutations; failure to find 22 or 23 is not evidence of
    nonexistence.
- Exact next residue:
  - Independently validate and mutation-test the 21-clique; continue bounded
    multi-seed attacks for a 22- or 23-clique without weakening the certified
    upper bound.
  - Integrate the final stop-audit packet and revised 565-profile residue
    count into final documents and root replay.
  - Continue active research through the full eight-hour floor, then assemble
    and fresh-replay the final ZIP64 gate packet.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `a523438d8e810f0b81d712d7651c3f3f19badf6a59d0c41ff68c36697a89c545`
  - Profile consequence summary:
    `bedce19f94b7834ee32839acaf38c7b6badcb7a97dfe07ada97aef1bddd52ac2`
  - Profile mutation results:
    `7ca42ee268030487c7432a876daee6d0be9cab91b6931b3ff7f3b334e253011d`
  - Regenerated hard-tail ledger:
    `616ebdf76aac73cbfc1379c54b5b1f92f026e9f71b2d7797a000d50b0fd6082a`
  - Target-23 boundary sweep summary:
    `4bf701bdd8352bc5fef311eee052638c71d0abb80edb2d029dcc2ab45e54b589`
  - Candidate 21-clique:
    `8ba18525d97db0e7df74aa45c7163771527c0fb3184fa656fb7373d8247739d9`
  - Random-search report:
    `ef5ec48bd3682ff222d1a112ee543e480bd8e814c45cfb9689125f5dea277536`

## Checkpoint 22 — certified clique lower bound and independent stop decision

- Local timestamp: `2026-07-28T09:00:32-07:00`
- Active-time total: `06:25:44`
- Current command or process:
  - The primary is integrating the independently replayed stop audit and the
    certified exact-three-joker clique lower bound into the final claim and
    replay ledgers.
  - A bounded independent agent is testing a stronger constructive
    representation for a 22- or 23-clique.  No negative heuristic outcome
    will be promoted to an upper bound.
  - Final-packet selection has been dry-run and is being audited to retain
    every literal formula/proof/trace while omitting only redundant
    fresh-unpack directories and nested milestone ZIP copies.
- Exact completed scope:
  - The literal 21-clique now passes three direct implementations.  All 210
    pairs have distance one or two, split 70/140, and seven invalid-witness
    mutations are rejected.  Together with the complete no-24 trace theorem,
    this proves the unconditional finite-graph bracket
    `21 <= omega(G) <= 23`.
  - Four additional fixed seeds completed 80,000 trials, for 85,000 total;
    every run reached size 21 and none found size 22.  This bounded failure
    is recorded only as a heuristic benchmark.
  - The clique-lower-bound directory has an artifact-only replay and an
    exhaustive 76-file manifest.
  - The dedicated stop auditor independently returned PIVOT, checked a
    236-entry internal manifest, passed ZIP CRC on 250 members, and passed a
    fresh-unpack replay.  Its numerical basis agrees that 3,461 retained
    lane-C residues have a flat, non-predictive tail.
  - All 16 claim-specific paths named by the root replay currently resolve.
    Packet dry run selects 8,135 files and 7.952 GiB of canonical input.
- Exact next residue:
  - Complete the independent constructive-clique redirection and freeze its
    literal best witness or exact no-discovery ledger.
  - Run claim/document consistency checks, regenerate the recursive
    hard-tail ledger after all bounded work, and exercise the root replay in
    a packet-shaped staging tree.
  - Continue active mathematical and adversarial work through the full
    eight-hour floor; only then finalize documents, build the ZIP64 packet,
    and replay it from a clean extraction.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `29b45a8db1ea84d0fabc06d1ef58e6018ceb7ae19c5e52b1fe066aa8773f64bd`
  - Certified 21-clique witness:
    `8ba18525d97db0e7df74aa45c7163771527c0fb3184fa656fb7373d8247739d9`
  - Witness certification report:
    `9fdb82bc67c565a4a29e09c369da1358bd5569bc45232589bdcf772341565fad`
  - Five-run constructive-search aggregate:
    `94bd966174125881200f2cb3c406c49a36d6d4f268ca594b154a367ef373a706`
  - Clique-lower-bound internal manifest:
    `0d6e2cac19109428c73964d91ef553e85feb0028eb10cbd96c8b66f414722572`
  - Independent stop-audit packet:
    `1cf8e4c9fe5639239f4cd0cbef132e4ca40d98b08380521c1d31ef6d49deb71d`
  - Independent stop-audit fresh result:
    `c13c7325577d5932569a0a9932b4afcf820b197444f7c34c99cc0c12dc89d43e`
  - Updated claims ledger:
    `a4f39bb53815a29cd06c96af282e1bbc23f6e1116d43599acf473d640d37b17f`
  - Updated gate decision:
    `d54bc00205ef7f37d4dcb7c33925b9f243d9214b56071d4fda0309b00aa20841`

## Checkpoint 23 — exchange representation at the clique boundary

- Local timestamp: `2026-07-28T09:20:20-07:00`
- Active-time total: `06:45:45`
- Current command or process:
  - The primary has completed and replayed a second constructive
    representation at the exact-three-joker lower-bound boundary and is
    integrating its exact non-claim ledger.
  - The independent constructive agent remains bounded; any discovery will
    be checked literally, and any no-discovery result will remain heuristic.
  - Packet-document consistency and root replay preparation continue in
    parallel with active mathematical work.
- Exact completed scope:
  - The original randomized-greedy representation made 85,000 trials and
    certified a literal 21-clique but did not discover size 22.
  - A materially stronger compiled bitset representation reconstructed the
    full 1,792-vertex, 1,142,400-edge graph and exhaustively tested local
    `1 -> 2` and `2 -> 3` exchanges around five fixed-seed walks from
    independently found 21-cliques.
  - Across five fixed caps it visited 11,583 unique 21-clique local states
    in 1,709,691 loop iterations, tested 216,674 exact one-for-two groups and
    625,025 exact two-for-three pairs, and found no 22-clique.  All five best
    witnesses pass an independent direct 210-pair audit.  This bounded
    no-discovery result proves no upper bound.
  - The first Python exchange implementation was terminated after about two
    active minutes because its first exhaustive neighborhood emitted no
    progress or result.  The failure and representation change are explicit.
  - The v1 compiled producer's unescaped Windows path in five informational
    JSON reports is preserved byte-for-byte.  An independent aggregator
    verifies the raw hashes, repairs only that field in memory, rechecks all
    witnesses, and records the correction.
  - The enlarged lower-bound artifact replay passes and now has an
    exhaustive 92-file manifest.
- Exact next residue:
  - Receive the separately implemented bounded clique search and freeze any
    literal improvement or exact non-discovery scope.
  - Use the remaining active floor for one further high-value mathematical
    redirection on an unresolved primary lane, rather than enlarging current
    timeout grids.
  - Regenerate the global hard-tail ledger and final claim hashes, then stage
    and exercise the artifact-only root replay before the final clean build.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `7cd60863d8c0b7c48c2ebb19d177f1ee68aebb8f2f3986e0f7d5b611e0e69acb`
  - Exchange-search producer source:
    `c487a8b22566e5a6980739522ea222ec34a908e4dda421fc6be91d6eb526be2a`
  - Exchange-search producer executable:
    `89716b965a64cfc7e6672a7484a71b369be492359ea28f85bf4cdde6ad4b9747`
  - Audited exchange-search aggregate:
    `1773b89e0e960f6ddbcd26edb02fc24d8548cce90529c13194c21a52d3fc48de`
  - Enlarged clique-bound artifact manifest:
    `a7e54190ac51a306b72127b050c1a69b49e2900573b30bc1dde0771b32ee7dbb`

## Checkpoint 24 — retained-tail spectral test and second clique attack

- Local timestamp: `2026-07-28T09:40:26-07:00`
- Active-time total: `07:05:51`
- Current command or process:
  - The primary is finalizing the exact hard-tail/resource inventory and
    preparing a packet-shaped artifact-only replay after completing the last
    high-value retained-lane representation test.
  - All bounded solvers from this checkpoint are terminal and explicitly
    classified; no opaque solver is left unpolled.
  - Final build remains gated on the full eight-active-hour floor.
- Exact completed scope:
  - A second independent exact-three-joker constructive kernel completed 24
    seeded processes, 1,443 greedy constructions, 12,229,933 target-22 tabu
    moves, 1,007 seed-local distinct 21-cliques, 893 deficit-one repairs,
    855 feasible two-for-two perturbations, and 806 one-swap states.  Its
    best size is 21 and all terminal targets retain one conflict.  This is a
    bounded no-discovery result, not an upper bound.
  - Its canonical 21-clique passes a direct 210-pair checker with distance
    split 70/140, and its 132-file artifact-only replay passes.
  - On one live `J=81` profile in each of `f=3` and `f=4`, the labeled-row
    formula was extended by the exact window `231 <= e2 <= 243`.
    An independent checker compares every base clause, isolates the spectral
    extension, reconstructs the coordinate-product automaton, rejects three
    mutations, and rejects all four 100,000-conflict proof streams as
    incomplete.
  - All eight base/spectral runs at 10,000 and 100,000 conflicts are
    `UNKNOWN`. At 100,000 conflicts the spectral formulas take 36.61 versus
    20.55 process seconds in `f=3` and 38.56 versus 21.41 in `f=4`; peak
    memory rises from about 23 MB to 97 MB. The test closes no residue.
  - The recursive hard-tail ledger now contains 939 literal run records.
    The root replay names 18 claim-specific artifact paths, all present.
  - A final dry run selects 8,342 files and 8.049 GiB of canonical input
    after omitting only redundant fresh-unpack trees and nested milestone
    ZIP copies.
- Exact next residue:
  - Run final epistemic-status and path consistency audits, update the
    completion ledger at the eight-hour floor, and build the exact requested
    ZIP64 filename.
  - Verify the final archive byte manifest and CRC, extract it into a clean
    directory, and run manifest-only plus artifact-only replays.
  - Preserve any replay defect as a new checkpoint and repair from literal
    evidence; do not silently omit a failing artifact.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `6269bc0e0620a0c46eff8494a93b0c3c2e145b9001a63c15f6f6586331b6e095`
  - Independent tabu/repair aggregate:
    `63a4eeb5034df75d6dd2d9b5924c1d0eac962707c679b75eae520464d5571d0b`
  - Independent tabu/repair manifest:
    `a97a4fc1b1ad0a64ba4ea6b2d373122e8cdcec6ea60834ed981dd8c74e8ca8d3`
  - Retained lane-C spectral results:
    `42c94c072251d22b77532b52c385f4c4f63059c13fbe1d22d55337072dc12285`
  - Retained lane-C spectral manifest:
    `80358221bab9255bc1328efcd3eb17abdda6ac10d1974c4c6853af55e7e1e55b`
  - Updated 939-run hard-tail ledger:
    `c6d013535d6783159a15c42bc72a46034d32b23a6bbf86c28598553740bf2e0c`
  - Updated claims ledger:
    `f9c79ac306c7307316f5c3335905a3be20c8a8fadd0e8d01e9c0c3dc5e615119`
  - Updated gate decision:
    `4b7f7cfdffe0c2917910c8dbf8929e42d8aa63fdf9d41dbd7ea86abc8fe8b4f1`

## Checkpoint 25 — packet-shaped integration replay begins

- Local timestamp: `2026-07-28T09:47:40-07:00`
- Active-time total: `07:13:05`
- Current command or process:
  - A packet-shaped pre-build staging tree has passed its independent
    manifest-only root replay.
  - The next bounded integration command is the root artifact-only replay
    with the historical resolver replay skipped; it will still invoke all
    new claim-specific formula, proof, trace, cover, model, mutation, and
    stop-audit checkers.
  - A Windows environment-key collision prevented a hidden `Start-Process`
    wrapper from launching; no process was started and no evidence was lost.
    The replay will therefore run as a foreground polled command.
- Exact completed scope:
  - The exact final selector created a staging tree containing 8,344 files:
    8,340 hard links and two literal copies, plus generated inventory and
    manifest files.
  - The stage manifest contains 8,343 payload entries and independently
    rehashes every one successfully under the packet's own `replay.ps1`.
  - Staging proves the final path topology and manifest logic before final
    document/status freeze. It is not substituted for the required final
    clean-unpack replay.
- Exact next residue:
  - Run and poll the packet-relative `-SkipHistorical` root replay; freeze
    its exact stdout/stderr and repair any first failing claim checker.
  - If it passes, perform final status/hash consistency checks through the
    eight-hour floor, then build and independently extract the requested
    archive.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `c41e50f48956fd59c0ca10c754ea416b1a26fb77cae288cd6af66116c3967abf`
  - Packet-shaped staging manifest:
    `25cbe06dcd8a901bcc964e49bd0383c8b12c22b0db295405ec4a982547c14d2b`

## Checkpoint 26 — integration replay catches manifested bytecode omission

- Local timestamp: `2026-07-28T10:03:15-07:00`
- Active-time total: `07:28:14`
- Current command or process:
  - The first full packet-relative `-SkipHistorical` integration replay has
    terminated at a specific fail-closed custody defect.
  - The packet selector is being repaired and re-audited before replay
    resumes; no solver or proof checker is left running.
- Exact completed scope:
  - Before the defect, the root replay reverified the 8,345-entry refreshed
    staging manifest, all 635 strengthened profiles and mutations, the
    `h3<=23` profile consequence, the dimension-seven partial certification,
    the post-gate dimension-seven cover/sample ledger, all `f=2` graph and
    labeled proof bundles including the 20/20 BD split, and the coarse
    `f=5` trace packet.
  - The next `f=5` deep replay failed because its literal internal manifest
    includes `__pycache__/build_closure_index.cpython-314.pyc`, while the
    final selector had generically omitted all `__pycache__` files.
  - This is a packet-selection defect, not a mathematical or proof defect.
    The canonical deep source directory contains all six manifested bytecode
    files.  Its prior clean-archive replay remains valid.
  - The selector now retains bytecode because frozen subpacket manifests
    may make those bytes part of the literal artifact.  The updated dry run
    selects 8,405 files and 8.050 GiB.
  - A generic nested-manifest audit exposed many intentionally shallow
    stop-audit source snapshots, so that generic count is not used as a
    completion claim.  The authoritative test remains execution of the 18
    root-selected replay entry points.
- Exact next residue:
  - Rebuild or synchronize a packet-shaped stage under the corrected
    selector, regenerate its manifest, and resume the root replay.
  - Record the next exact failing label or a complete pass; do not bypass the
    deep replay or remove its manifest entries.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `d8248829665835bad0d301290030ec284c0084c596cfe3487c066a36cfb1b4b4`
  - Failed-stage refreshed manifest:
    `2553e766f3399c6ffce309b6fda95a5fe084282eb9684553e08326f4b2db5644`
  - Corrected final selector:
    `0dfeee5b2ea9f30533f7eef2f58d3b84f02c3e8bf541fb3d0bbd1a4895b714d0`

## Checkpoint 27 — selective bytecode custody and deep proof replay pass

- Local timestamp: `2026-07-28T10:22:20-07:00`
- Active-time total: `07:47:31`
- Current command or process:
  - The packet-relative replay is continuing in bounded claim-specific
    slices after the selector repair.
  - Native deep and fourth-row `f=5` proofs and the independent SAT/PB
    cross-formulation have all terminated successfully in the corrected
    staging tree.
- Exact completed scope:
  - Including every bytecode file was itself rejected because a later
    transient `check_leaf_trace.pyc` was absent from the exhaustive deep
    manifest.  The final selector now includes exactly the `.pyc` paths
    named by nested SHA manifests and excludes later transient bytecode.
  - A third packet-shaped stage contains 8,354 files under that rule.
  - The deep `f=5` replay accepts its 535-file manifest, all 118 complete
    traces and 28,163,528 nodes, and rejects the two capped traces; wall time
    was 261.234 seconds.
  - The final fourth-row replay independently rebuilds the 133-orbit cover,
    accepts 65 tier-1 and 12 tier-2 complete traces, rejects all eight
    mutations, and completes in 52.9 seconds.
  - The separate SAT/PB replay accepts its 2,628-file manifest, semantics,
    calibration, mutations, 49 direct proofs plus 12 trivial direct closes,
    and 35 occupancy proofs plus 56 trivial occupancy closes.  It honestly
    retains 42 bounded UNKNOWN representatives of weight 379 and completes
    in 339.5 seconds.
  - These staged results preserve the distinction between the complete
    native graph theorem and the incomplete independent SAT/PB corroboration.
- Exact next residue:
  - Replay the remaining lower-bound, spectral, invariant, endpoint,
    lane-C, and stop-audit packets from staging.
  - Reach and record the eight-active-hour floor, finalize the completion
    status, regenerate the final selector inventory/manifest, and build the
    immutable archive.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `ada16fc3ca8bdf888c5c1dd9968e48526796bf5bf6acb3d2cac22c25341ec039`
  - Third staging manifest:
    `e5a999e0a1a606d5d1174ae4921b31dd65d5cce2284712e21213ae5124093894`
  - Selective-bytecode final selector:
    `f4bd41a82555006eaa51b18690b730d44444017c0976276fcc5c97f91ec35907`

## Checkpoint 28 — eight-active-hour floor and final custody transition

- Local timestamp: `2026-07-28T10:35:32-07:00`
- Active-time total: `08:00:38`
- Current command or process:
  - The required eight elapsed hours of counted active research have been
    reached; no idle solver wait or parallel-agent time is included in this
    total.
  - Mathematical search is frozen at the evidence-based `PIVOT` decision.
    Final packet construction, clean extraction, and artifact-only replay are
    now the only active work.
- Exact completed scope:
  - All remaining root-selected packet-relative replay slices passed in the
    corrected staging tree: the primary and independent exact-three-joker
    lower-bound packets, the five-profile `f=2` spectral packet, invariant
    sidecar, endpoint calibration, lane-C graph packet, retained-profile
    spectral comparison, and independent stop-auditor packet.
  - Together with the earlier root prefix and the native/SAT `f=5` slices,
    every one of the 18 root-selected replay entry points has now been
    executed from a packet-shaped staging tree.
  - The final selector audit passes with 8,348 selected files,
    8,642,752,192 bytes, all 18 required artifact directories, no nested
    milestone ZIPs, no fresh-replay working directories, and exactly the five
    frozen bytecode files named by nested manifests.
  - The certified closure remains deliberately narrow: the graph theorem
    `h3<=23` is unconditional; the `f=2` and `f=5` endpoint consequences are
    conditional on the uncertified local use of `n(2,7)=21`; 3,461 lane-C
    residues and both universal-invariant queries remain unresolved.
- Exact next residue:
  - Build a candidate ZIP64 packet, verify its archive and packet manifest,
    extract it into a new clean directory, and execute the root artifact-only
    replay.
  - Freeze that literal replay transcript and result, include them in the
    requested final archive, then verify the final archive independently.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `9cf5d7d9da298d6fc3363fc4e72b8d18be5483b98cf9ffca5452c9f5cc57799f`
  - Final selection audit:
    `24c990755f8f4e797c5dab1a72f112d636f7a26aa204b87f9110f34d1a807c54`
  - Hard-tail/resource ledger:
    `c6d013535d6783159a15c42bc72a46034d32b23a6bbf86c28598553740bf2e0c`
  - Final selector:
    `ff01d08dfc03a4913647eed9b63b7be7c0aaad5f4d5e91c941867c6c3052c955`

## Checkpoint 29 — conservative time correction and candidate clean replay

- Local timestamp: `2026-07-28T10:53:00-07:00`
- Raw active-counter total: `08:18:32`
- Conservative qualifying-active total: `08:02:30`
- Current command or process:
  - Candidate clean replay process 14700 remains alive.  Its clean extraction
    and first root `-ManifestOnly` pass have completed; the bounded
    `-SkipHistorical` root replay is now running and its PowerShell child is
    being polled explicitly.
  - Independent read-only custody review is running concurrently with
    primary document correction and payload-identity checker construction.
    Parallel-agent time is not added to either total.
- Exact active-time correction:
  - A final adversarial audit found that the raw counter included the
    900-second blocked wrapper interval between checkpoints 17 and 18,
    although that interval had been denied mathematical credit but not
    subtracted from the displayed total.  This checkpoint subtracts all
    900 seconds.
  - The same audit found five one-second-resolution discrepancies whose
    active increments exceed their civil timestamp differences by a
    cumulative 62 seconds.  This checkpoint subtracts those 62 seconds too.
  - Thus `08:18:32 - 00:15:00 - 00:01:02 = 08:02:30`.  More than 18
    post-floor minutes consisted of primary archive building, clean
    extraction, replay polling, claim-boundary correction, and checker
    construction, so the eight-hour floor remains met after both conservative
    deductions.
  - The checkpoint cadence requirement was not literally perfect.  Six
    ledger intervals exceeded 20 counted-active minutes by 24 seconds, 2:44,
    5:44, 1 second, 1 second, and 6 seconds.  The completion audit now marks
    this requirement noncompliant rather than reporting a pass.
- Exact completed scope:
  - Candidate ZIP64 construction and builder-side verification passed:
    8,350 members, 8,645,753,737 uncompressed bytes, 6,899,103,740 archive
    bytes.
  - A clean directory was created solely by extracting that candidate.  ZIP
    CRC checking and extraction passed in 102.945 seconds.
  - The candidate root manifest replay hashed and accepted 8,349 manifested
    members in 276.867 seconds with empty standard error.
  - A final read-only claims audit identified and corrected an
    overgeneralization: both compatibility-graph lane-C samples were later
    removed by `h3<=23`, so they are not evidence about the retained tail.
    The final claims now state that only one retained `J=81` sample per lane
    was benchmarked and that those samples support no universal hardness
    inference.
- Exact next residue:
  - Finish the candidate `-SkipHistorical` root replay and record the exact
    first failing label or complete pass.
  - Freeze its transcript, compare every mathematical-payload hash with the
    final selection, regenerate the final inventory/manifest only after all
    documents and replay evidence stop changing, then build and independently
    verify the requested archive.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `ad93cdc129e91aa192e2c052ffbdbfb602df25c30e7816102fb224a51146e518`
  - Candidate ZIP64 packet:
    `60bb7d9340c1a3593db2bffe4939a7292f715602b5197071aebf5616147486c8`
  - Candidate manifest-only standard output:
    `158a6d9de8a18500d9caab44478e19095d2ea892be2ac00d051232d7465ead0b`
  - Candidate internal manifest:
    `18faf8c64410b515b0debe50f6e4b4ad489af41e3dc62cc093b331ad93b7103d`

## Checkpoint 30 — final time reconciliation and strict root custody

- Local timestamp: `2026-07-28T11:05:01-07:00`
- Raw active-counter total: `08:30:03`
- Conservative qualifying-active total: `08:14:05`
- Current command or process:
  - Candidate replay process 14700 remains alive.  It has passed the complete
    dimension-seven and `f=2` prefix and is now executing the native deep
    `f=5` checker from the clean extraction.
  - The active deep checker was observed directly with increasing CPU time;
    the root process is not being treated as alive merely because its wrapper
    exists.
- Exact active-time reconciliation:
  - Checkpoint 29's `08:02:30` omitted a newly observed 26-second
    raw-versus-civil discrepancy over checkpoint 28→29.  Its corrected value
    at that instant is `08:02:04`.
  - For a simpler conservative final calculation, checkpoint 28's raw
    `08:00:38` is first reduced by the full 900-second blocked wrapper and
    the earlier 62-second drift, giving `07:44:36`.
  - From checkpoint 28 at 10:35:32 through this checkpoint at 11:05:01,
    29:29 of continuous primary work was spent constructing/verifying the
    candidate, polling the replay, correcting epistemic language, auditing
    selection, and implementing standalone custody checks.  No idle wait or
    parallel-agent time is counted in that civil interval.
  - Therefore `07:44:36 + 00:29:29 = 08:14:05`.  This civil-time calculation
    supersedes checkpoint 29's displayed corrected total and leaves more than
    fourteen minutes of conservative floor margin.
- Exact completed scope:
  - The root replay now rejects duplicate manifest paths, path escapes,
    missing or changed members, and unmanifested extracted files.
  - A standalone checker compares every mathematical-payload hash in the
    clean-replayed candidate with the final packet while explicitly excluding
    only final assembly metadata.  It passes on 8,334 substantive files in
    two standalone invocations.
  - The final-selection audit now distinguishes top-level duplicate
    fresh/ZIP outputs from three deliberately retained nested stop-auditor
    artifacts: one compact audit ZIP and two fresh-replay trees named by the
    stop audit's exhaustive manifest.
  - This corrects checkpoint 28's overbroad “no nested” wording; the exact
    exceptions and the time/cadence corrections are frozen in
    `CUSTODY_CORRECTIONS.md`.
  - Independent final-document review found no remaining claim of
    `n(2,8)=27` or `n(2,8)>=28` and accepted the revised lane-C claim
    boundary.
- Exact next residue:
  - Complete the candidate root replay, freeze its result and transcripts,
    and re-run the independent selection audit after the evidence directory
    stops changing.
  - Finalize the completion/provenance documents, build the requested archive,
    and execute the strict root manifest/payload check from a second clean
    extraction.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `f44e72970f65dfa42c3f22073b4a6d94ce57462ca3f4fd2e6f112773d0ef0c1d`
  - Strict root replay entry point:
    `586e7c6c4fb5c67dc662899c7caf19dd38ffb67954f27fb5bd10a619df58174e`
  - Candidate/final payload-identity checker:
    `58dd36ef8dbc920ebc9b373e4771d8f8f42702101f632f9761527ddb90a9f51a`
  - Final selection-audit source:
    `0aecbee58af84963c073687b2f24f9f6733a12a5f0db5fbbac340d4cac2f2868`
  - Updated final packet builder:
    `cf01590546f037c98b844420c3be6401755647704a70989f0b52517ae97fb60f`

## Checkpoint 31 — clean native closure passes; SAT cross-check replay active

- Local timestamp: `2026-07-28T11:14:36-07:00`
- Raw active-counter total: `08:39:41`
- Conservative qualifying-active total: `08:23:40`
- Current command or process:
  - Candidate replay process 14700 remains alive and is executing the
    independent `f=5` SAT/PB packet.  Repeated `drat-trim-win` children have
    been observed with increasing CPU, so the bounded replay is progressing.
- Exact completed scope:
  - Starting from checkpoint 28's corrected base `07:44:36`, the continuous
    primary-work civil interval is now 39:04, yielding
    `07:44:36 + 00:39:04 = 08:23:40`.
  - The clean candidate replay has completed the entire dimension-seven and
    `f=2` prefix, the coarse `f=5` packet, the 118-trace native deep replay,
    and the independently checked 133/133 fourth-row closure.
  - The deep replay froze its clean-extraction result at 118/118 complete
    traces; the root sequence could not have entered the SAT/PB packet unless
    both native replay entry points returned zero.
  - Candidate build facts and their transcription boundary are frozen in
    `candidate_replay_evidence/CANDIDATE_BUILD_REPORT.json`.  The clean
    runner now supports a manifest-only mode for the stricter pre-final
    custody pass.
- Exact next residue:
  - Finish the `f=5` SAT/PB proof checks and all remaining lightweight root
    audits.  Freeze `RESULT.json` plus both transcripts.
  - Then build a pre-final packet containing the complete candidate evidence,
    exercise the hardened root manifest and payload-identity checks from a
    new clean extraction, and retain that result for the final archive.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `03185758f1d8525e06115129db2675c7cf8ba19a87f5312f3ad4869d11c6b97d`
  - Candidate build report:
    `c1bf53e29165612381e3ef6d242626eb3f3015f6b1f9037689a4710092f6e563`
  - Generalized clean-replay recorder:
    `552b7758af02ac28c0b2598bb8584ba1f3b02833348ff320c9a241ac5b6ae6cd`

## Checkpoint 32 — candidate full pass and verified pre-final build

- Local timestamp: `2026-07-28T11:30:52-07:00`
- Raw active-counter total: `08:56:12`
- Conservative qualifying-active total: `08:39:56`
- Current command or process:
  - The candidate clean replay and pre-final ZIP64 build have both terminated
    successfully.  No solver or archive process is left running.
  - The next bounded process is a manifest-only clean extraction/replay of
    the hardened pre-final entry point.
- Exact completed scope:
  - From checkpoint 28's corrected base `07:44:36`, the continuously active
    civil interval through this checkpoint is 55:20, giving
    `07:44:36 + 00:55:20 = 08:39:56`.
  - Candidate `-SkipHistorical` replay returned zero in 1,854.578 seconds.
    Its output ends with `ARTIFACT_ONLY_REPLAY_PASS full`; the sole standard-
    error line is the deliberately rejected incomplete-model mutation named
    as a pass in standard output.
  - `RESULT.json`, both complete transcripts, progress log, candidate
    manifest/inventory, build report, recorder source, identity checker, and
    explanatory claim boundary are frozen together.
  - The stable pre-final selector contains 8,361 source files and
    8,645,831,226 bytes.  It pins the one nested stop-audit ZIP and two
    stop-audit fresh-replay trees instead of repeating checkpoint 28's
    overbroad exclusion claim.
  - The pre-final archive builder wrote 8,363 members,
    8,648,833,347 uncompressed bytes, and 6,900,192,152 archive bytes.  Its
    internal hash/CRC/member verification passed.
- Exact next residue:
  - Cleanly extract the pre-final archive and run only the hardened root
    `-ManifestOnly` path, which now includes the candidate/final
    mathematical-payload identity checker.
  - Freeze that strict result, make the completion audit final, regenerate
    selection/inventory one last time, and build the exact requested archive.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `9067be33d5b9e73f0429f9453becfdb0fc3a6f2640f04fa8fbeb29e318392438`
  - Candidate full replay result:
    `dd382da8e43648f2367b3fcfd5a77f46bc575dc2bd53eff226f5671a6b9dd99f`
  - Stable pre-final selection audit:
    `e2a5be74926b082c1aa357597c03cbe932d7861ebe6fca2426bf43ac99d740f1`
  - Verified pre-final ZIP64 archive:
    `e70207a9be4d3fb0e326c0ef50264631e8887ce3d6a7de73d20936aa58740a3e`

## Checkpoint 33 — hardened clean replay pass and final source freeze

- Local timestamp: `2026-07-28T11:43:22-07:00`
- Raw active-counter total: `09:08:26`
- Conservative qualifying-active total: `08:52:26`
- Current command or process:
  - No solver, proof checker, or archive process is running.
  - All selected source files are frozen.  The only next write is the
    fail-closed final builder's generated root inventory/manifest and the
    exact requested ZIP64 output.
- Exact completed scope:
  - From checkpoint 28's corrected base `07:44:36`, the continuous primary-
    work civil interval through this checkpoint is 1:07:50, giving
    `07:44:36 + 01:07:50 = 08:52:26`.
  - The pre-final archive passed CRC and clean extraction for 8,363 members.
    Its hardened root accepted 8,362 manifest entries, found no duplicate,
    escaped, missing, changed, or extra file, and passed exact identity for
    8,334 mathematical-payload files.  Standard error is empty.
  - The strict machine-readable result and literal stdout, manifest, and
    inventory are frozen under `prefinal_replay_evidence/`.
  - Completion, provenance, README, and custody-correction documents now
    record the candidate full pass, strict pre-final pass, conservative time
    correction, and deliberately retained nested stop-audit exceptions.
  - The final selection audit is stable across repeated runs: 8,368 selected
    source files, 8,648,841,162 bytes, 20 required artifact directories, the
    two canonical source-archive hashes, and the exact five gate bytecode
    paths named by nested manifests.
  - A final standalone candidate/current payload comparison again passes on
    all 8,334 substantive path/hash pairs.
- Exact next residue:
  - Build `outputs/neighborly_boxes_closure_gate_packet.zip`; require the
    builder's internal member/hash/CRC verification to pass.
  - Cleanly extract that exact final archive and run the hardened root
    manifest/payload check once more.  Return only after both pass and the
    final external archive SHA-256 is frozen.
- Newly frozen artifact hashes (SHA-256):
  - Pre-append `ACTIVE_TIME_LEDGER.md`:
    `a670f9af0133acad255b3f8d5bc8afb79bba0ba2fc39c725e95a84e3c8681f0d`
  - Final selection audit:
    `edbbe41f6042b79779db4cb25896c3c4dd54d24e27789154b290c64f9761e160`
  - Hardened pre-final clean-replay result:
    `2785a652c0d5853b5564a1b5abee51ab7dca2b976cb87c4c4b4e7eebc8ce7043`
  - Final completion audit:
    `7382a41fa575ad320e35eb951bd5961a33dfd2be8aaa2f3688d14011ac882140`
