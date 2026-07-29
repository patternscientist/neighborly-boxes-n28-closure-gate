# Failed and incomplete formulations

“Failed” here means no complete SAT model or UNSAT certificate for the stated
scope.  It does not mean the formula is semantically invalid.

## Dimension-seven target 22

- Compatibility-graph selection with exact volume: largest representative
  residues for maximum joker counts 2 through 6 all timed out at 30 seconds.
- Labeled ternary rows with exact pair opposition, maximum-joker anchor,
  second orbit, lex order, and weighted volume: calibrated successfully on a
  known UNSAT maximum-joker-one residue, then timed out on representative
  open residues at 90 or 120 seconds.

## \(f=2\)

- Broad profile-1 graph BD and E formulas timed out at 120 seconds.
- Third-row graph orbit splitting closed only 68.15% of BD weight and 38.52%
  of E weight at the first bounded tier.
- A spectral product-automaton refinement of a hard BD orbit timed out; an
  independent audit verifies its semantics but rejects the partial proof.
- The unsplit labeled profile-1 BD formula timed out at 120 seconds.  Its
  exact third-row stabilizer split subsequently closed all 20 suborbits and
  passed independent proof, cover, mutation, and fresh-unpack replay.

## \(f=3,f=4\)

- Eight labeled-row profile/orbit samples spanning profile extremes and
  orbit extremes timed out at 60 or 120 seconds.
- Two structurally distinct compatibility-graph profile/orbit samples timed
  out at both a 10,000-conflict cap and a 120-second cap.  Independent
  reconstruction passes, mutations pass, and every partial proof is rejected
  as incomplete.  Both sampled profiles were subsequently eliminated by the
  independently proved \(h_3\le23\) inequality, so these runs do not measure
  the retained post-pruning tail.

## \(f=5\)

- A post-gate Python exchange search for a 22-clique was stopped after about
  two active minutes because its first exact `2 -> 3` neighborhood scan had
  not completed or emitted a progress checkpoint.  It produced no result.
  A compiled bitset implementation replaced it and froze exact bounded
  coverage; its no-discovery result is still heuristic, not an upper bound.

- The two broad direct clique-selection CNFs for the final exact-three-joker
  leaves each timed out after 300 seconds; their partial proof logs are not
  certificates.
- A finer independently checked color-occupancy SAT formulation closes
  91/133 fourth-row cubes and times out on 42 at its fixed cap.  It is an
  incomplete second formulation.
- The native exact-clique formulation initially capped on 12 fourth-row
  traces at 200,000 nodes.  Those capped logs remain non-proofs, but a
  predeclared 2,000,000-node tier on exactly those 12 residues completed all
  of them and passed the independent semantic replay.  Thus the native lane
  itself is complete even though the SAT cross-check is not.

## Retained \(f=3,f=4\) spectral window

- The exact \(e_2\) coordinate-product extension was tested against paired
  base formulas on one live \(J=81\) profile in each lane.  All eight
  10k/100k runs remained UNKNOWN.  At 100k conflicts it increased process
  time by about 1.8x and peak memory by about 4.2x.  The independent checker
  verifies the exact extension and rejects all partial proofs; no profile is
  excluded.

## Universal 27-row invariant

- \(e_2\le215\) and \(e_2\ge217\) both timed out for normalized \(f=6\) and
  \(f=8\) anchors.
- The positive \(e_2=216\) known-family calibration is SAT and checked; it
  does not resolve either boundary query.

## Mutation failures intentionally induced

The packet retains rejected mutations of CNF headers/clauses, maps, orbit
covers, models, families, and truncated or malformed proof logs.  These are
checker tests, not failed research claims.
