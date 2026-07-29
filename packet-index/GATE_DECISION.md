# Gate decision: PIVOT

## Decision

**PIVOT**

The closure gate produced a complete certified no-24-clique theorem for the
exact-three-joker graph and conditionally closed the whole \(f=2\) and
\(f=5\) endpoint cases.  It nevertheless did not decide \(n(2,8)\), certify
the dimension-seven strengthening premise, or establish a bounded complete
projection for the remaining \(f=3,f=4\) endpoint space.

## Numerical basis

At the three-active-hour internal gate:

- no 28-family or complete open-endpoint proof existed;
- the first \(f=5\) split closed symmetry weight
  \(1035/1275=81.176\%\), but its remaining proof/replay projection was not
  yet established;
- the first \(f=2\) graph formulation closed BD weight
  \(460/675=68.15\%\) and E weight \(282/732=38.52\%\);
- eight \(f=3,f=4\) labeled samples closed zero residues;
- all four 27-row invariant boundary samples timed out; and
- the new \(f=6\) calibration closed only \(669/1509=44.33\%\) of symmetry
  weight.

Post-gate representation changes produced:

1. deeper exact \(f=5\) stabilizer traces that close all 133 final fourth-row
   orbits (weight 1451/1451), with 77 complete traces and all 7,921,173
   events independently replayed;
2. a labeled-row \(f=2\) formulation that checks all 15 coarse
   profile/orbit residues, including a fresh-replayed 20-proof split of the
   last BD residue; and
3. compatibility-graph \(f=3,f=4\) formulas structurally distinct from the
   labeled formulas, with close rate \(0/2\).

The materially different \(f=5\) SAT/PB formulation independently validates
its semantics, calibrations, mutations, and 91/133 UNSAT cubes, while 42
cubes time out.  It is adversarial corroboration rather than the proof used
to complete the graph theorem.

A separately checked literal 21-clique gives
\(21\le\omega(G)\le23\).  Five fixed-seed constructive runs made 85,000
trials without finding size 22.  That negative search is reported only as a
bounded heuristic benchmark and has no role in the upper bound.  Two further
representations likewise made no discovery: exact local exchanges covered
11,583 seed-local clique states, while an independent 24-process
tabu/repair kernel made 12,229,933 target-22 moves.  All retained witnesses
have size 21; these caps still prove no upper bound.

Before the graph theorem, the lane-C packet projected 3,787 coarse
profile/orbit residues.  The new unconditional \(h_3\le23\) consequence
removes 326 of those residues (26 five-orbit \(f=3\) profiles and 28
seven-orbit \(f=4\) profiles), leaving 3,461.  At the
measured 10,000-conflict cap, running them would consume about 36.8 CPU-hours
and 30.3 GB for the original 3,787 merely to reproduce UNKNOWN partial
traces; even proportional scaling gives roughly 33.6 CPU-hours and 27.7 GB
for 3,461.  At the measured
120-second cap, the corresponding incomplete streams project to about
126.6 serial wall-hours and 50.5 GB before the reduction, or roughly 115.7
hours and 46.2 GB after proportional scaling.  Because the observed close
rate is zero, none of these figures is a closure projection.

A final retained-tail redirection tested the strongest available exact
spectral window on one \(J=81\) profile per lane.  All eight paired
base/spectral runs remained UNKNOWN at 10,000 and 100,000 conflicts.  At the
larger cap, the spectral formulas took 36.61 versus 20.55 process seconds for
\(f=3\), and 38.56 versus 21.41 for \(f=4\), while peak memory rose from
about 23 MB to 97 MB.  This bounded two-sample result does not predict the
whole tail, but it gives no basis for expanding this encoding.

## Why this is not PASS

- The locally checkable graph theorem is unconditional, but its endpoint
  consequence and the complete \(f=2\) profile exclusion depend on the
  still-uncertified \(n(2,7)=21\) strengthening.
- Any strengthened \(f=2\) or \(f=5\) conclusion remains conditional on the
  locally uncertified equality \(n(2,7)=21\).
- No retained \(f=3,f=4\) sample closed.  The post-pruning benchmark covers
  only one \(J=81\) profile in each lane and supports no universal hardness
  inference or closure projection.
- The universal 27-row sidecar is not materially easier than direct endpoint
  work.
- Complete proof generation and replay for the remaining normalized space is
  not conservatively supported below 72 CPU-hours; the observed capped work
  does not predict closure at any finite multiple.

## Why this is not MANAGER REVIEW

The formal pivot triggers are met: fewer than half of representative
symmetry-weighted residues close in multiple primary lanes, the retained-tail
measurements are non-predictive, and neither retained \(f=3,f=4\) sample nor
any invariant-boundary sample closes.  The dedicated stop audit inventories
the remaining high-value routes and does not find a checked sub-72-CPU-hour
completion plan.  Its frozen packet has SHA-256
`1cf8e4c9fe5639239f4cd0cbef132e4ca40d98b08380521c1d31ef6d49deb71d`
and a fresh-unpack replay result with SHA-256
`c13c7325577d5932569a0a9932b4afcf820b197444f7c34c99cc0c12dc89d43e`.

The recommended next program is to certify \(n(2,7)=21\) independently, then
develop a stronger mathematical representation for \(f=3,f=4\) rather than
expanding current timeout grids.
