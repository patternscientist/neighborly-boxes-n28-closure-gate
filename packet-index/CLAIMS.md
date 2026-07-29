# Claims ledger

The labels below are literal.  “Checked” means the cited artifact-only replay
or standalone verifier accepts the frozen witness/proof; it does not enlarge
the stated scope.

## Certified independently of \(n(2,7)=21\)

Replayed from the original resolver packet:

- the supplied literal 27-family is 2-neighborly, with 135 distance-one and
  216 distance-two pairs, so \(n(2,8)\ge27\);
- \(n(2,6)=16\);
- \(n(2,7)\le23\);
- the exact dimension-eight low-joker maximum is 12;
- \(27\le n(2,8)\le38\);
- endpoint anchor cases \(f=1,6,7,8\) are impossible;
- every hypothetical 28-family has \(e_2\le243\);
- the all-three-joker Johnson target is impossible; and
- only the finite branch/orbit closures explicitly accompanied by replayed
  traces or proofs in the source packet.

Newly checked in this gate:

- the 21-row dimension-seven witness is valid, hence \(n(2,7)\ge21\);
- the target-22 maximum-joker-zero and maximum-joker-one dimension-seven
  cases are impossible;
- the new labeled/PB stack recovers the known 27-family as SAT and replays
  complete \(f=7,8\) endpoint exclusions;
- the pinned 27-row invariant calibration has \(e_2=216\), and its complete
  DIMACS model satisfies all 137,092 variables and 427,179 clauses;
- the exact \(f=2\) anchor stabilizer has order 92,160 and partitions the
  1,104 compatible two-joker designated rows into orbits of sizes
  384, 480, and 240;
- fourteen of the fifteen strengthened \(f=2\) profile/second-orbit formulas
  have independently reconstructed CNFs and checked DRAT proofs;
- the remaining \(f=2\) BD residue has an independently reconstructed exact
  20-orbit third-row cover of weight 675/675 and 20 checked DRAT proofs;
- the 1,792-vertex graph induced by rows having exactly three jokers has no
  24-clique.  The proof exhausts all eight normalized second-row orbits,
  replays 118 deep third-row traces, then closes the final two third leaves
  through 133/133 independently checked fourth-row orbits: 56 exact color
  bounds and 77 complete traces containing 7,921,173 replayed events; hence
  every 2-neighborly family satisfies the unconditional inequality
  \(h_3\le23\);
- a literal 21-clique in the same graph passes three direct implementations
  on all 210 pairs (70 at distance one and 140 at distance two) and seven
  mutation tests.  Thus its locally certified clique-number bracket is
  \(21\le\omega(G)\le23\).  Failure to find size 22 in 85,000 bounded
  greedy trials, 11,583 exact local-exchange states, and a separately
  implemented 24-process tabu/repair search is not an upper bound.

## Literature-dependent

- \(n(2,7)=21\), attributed to Łuba's computation and reported by
  Grytczuk, Kisielewicz, and Przesławski.

The run validated a literal 21-family and locally excluded only two of the
seven maximum-joker target-22 anchor cases.  It did not obtain a complete
proof object for the remaining five cases.  Therefore the equality is not a
local theorem of this archive.

## Conditional on \(n(2,7)=21\)

The following deductions and their independent arithmetic/profile replays
are valid under the literature premise:

\[
n(2,8)\le35,\qquad
l_i,r_i\ge7,\qquad
e_2\ge798-7J,\qquad
80\le J\le88
\]

for a hypothetical 28-family, and exactly 635 strengthened profiles remain:

\[
635=11+346+273+5
\]

for maximum joker counts \(3,4,5,6\).

The hardened labeled packet and fresh-unpack replay certify all 15
\(f=2\) profile/second-orbit residues, including the final 20-suborbit BD
split.  Thus all five strengthened \(f=2\) profiles are excluded.

The independently certified no-24-clique graph theorem excludes the whole
\(f=5\) endpoint case, because the strengthened inequalities force at least
24 exact-three-joker rows in that case.

Applying the new \(h_3\le23\) inequality to the conditional 635-profile
ledger eliminates 65 profiles: all 11 \(f=5\) profiles, 26 of 273 \(f=3\)
profiles, and 28 of 346 \(f=4\) profiles.  It retains exactly

\[
570=5+247+318+0
\]

profiles for \(f=2,3,4,5\), respectively.  The reducer, independent
partition checker, and three mutations replay from frozen files.
Combining this partition with the separately certified conditional \(f=2\)
exclusion leaves 565 still-open conditional profiles, namely the 247
\(f=3\) and 318 \(f=4\) profiles.

Both endpoint exclusions in this section are conditional only because the
profile reduction and 24-row forcing use the locally uncertified equality
\(n(2,7)=21\).  Their underlying finite formulas, covers, proof logs, and
graph theorem are locally replayed.

## Computationally incomplete

- The \(f=3\) lane retains 247 strengthened profiles after 26 are excluded
  by \(h_3\le23\), with five coarse second-row orbits per retained profile.
  Bounded labeled-row samples timed out.  The separately tested
  graph-selection sample also timed out but was later eliminated by
  \(h_3\le23\), so it is not a benchmark of the retained tail.  No retained
  profile was completely excluded by these formulas.
- The \(f=4\) lane retains 318 strengthened profiles after 28 are excluded
  by \(h_3\le23\), with seven coarse second-row orbits per retained profile.
  Bounded labeled-row samples timed out.  The separately tested
  graph-selection sample also timed out but was later eliminated by the new
  inequality, so it likewise does not measure the retained tail.  No
  retained profile was completely excluded by these formulas.
- On one retained \(J=81\) profile in each of \(f=3\) and \(f=4\), an exact
  coordinate-product automaton imposed \(231\le e_2\le243\).  Its independent
  extension/semantics audit passes, but all base and spectral formulas remain
  UNKNOWN at both 10,000 and 100,000 conflicts.  The spectral variants use
  about 1.8 times the process time and 4.2 times the peak memory at 100,000
  conflicts.  These two samples close no residue and support no universal
  hardness inference.
- The independent \(f=5\) SAT/PB formulation closes 91/133 fourth-row cubes
  at its fixed cutoff and leaves 42 timeouts.  It remains an incomplete
  second formulation; the complete graph theorem instead uses the separately
  checked branch/color traces and exact color bounds.
- The 27-row queries \(e_2\le215\) and \(e_2\ge217\) timed out for both
  \(f=6\) and \(f=8\) calibration anchors.  Their partial proof streams are
  rejected as incomplete.
- The new-stack \(f=6\) calibration closes symmetry weight \(669/1509\);
  three hard second-row residues of total weight \(840/1509\) remain.  This
  does not weaken the original packet's already certified \(f=6\)
  exclusion; it only calibrates the new formulation.

## Empirical only

- Every member of the frozen 169-family sample has \(e_2=216\) and
  distance-one graph \(L(K_{3,3,3})\).

The sample statement is exact for that corpus but is not universal.

## Unresolved

- whether a 28-row 2-neighborly family exists;
- the exact value of \(n(2,8)\);
- the universal 27-row \(e_2=216\) invariant; and
- a local proof of \(n(2,7)=21\).

This packet does not claim \(n(2,8)=27\) or \(n(2,8)\ge28\).
