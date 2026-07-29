# Dimension-seven certification status

## Result

The run did **not** obtain a complete local certificate of
\(n(2,7)=21\).  The equality therefore remains literature-dependent in this
packet, and every strengthened consequence that uses it is labeled
conditional.

## Literal positive witness

The supplied 21-row dimension-seven family is legal and 2-neighborly.  It is
accepted both semantically and as a complete satisfying assignment of the
new graph-selection calibration formula.  This certifies
\(n(2,7)\ge21\), not the matching upper bound.

## Locally closed target-22 anchor cases

For a hypothetical 22-family, normalize a maximum-joker row.  The independent
dimension-seven packet closes:

- maximum joker count \(0\) (`f=7`); and
- maximum joker count \(1\) (`f=6`), through a complete six-orbit second-row
  cover: three checked DRAT proofs and three exact candidate-count
  exclusions.

The formula generator, orbit cover, proof checker, semantic model checker,
mutations, commands, and fresh replay are frozen under
`artifacts/gate_run/agent_n21_sat/`.

## Still open

Maximum joker counts \(2,3,4,5,6\) remain open.  The first graph-selection
formulation timed out on representative largest-residual orbits.  A
structurally different labeled-row formulation was then calibrated against
the checked maximum-joker-one exclusion; it also timed out on representative
orbits for every open maximum-joker count.  These partial traces are retained
as incomplete artifacts and support no upper-bound claim.

The exact unclosed second-row cover contains 76 orbit cubes across the five
open maximum-joker cases.  No extrapolation from five timeouts is treated as
a proof or reliable complete-run projection.

A post-gate split then examined the maximum-joker-two, second-orbit-zero
residue.  Its exact point stabilizer partitions 470 admissible third rows
into 112 checked orbits.  Six spread-out representatives were run: one
completed UNSAT and its 33,759,444-byte binary DRAT proof independently
verified, while five reached their 120-second bounds.  Thus only 1/112
third-row orbits of that single second-row residue is locally closed by this
split.  The observed tail reinforces the incomplete status and supplies no
target-22 theorem.

## Consequence boundary

The following statements are conditional on the literature-reported equality
\(n(2,7)=21\):

\[
n(2,8)\le35,\qquad l_i,r_i\ge7,\qquad
e_2\ge798-7J,\qquad 80\le J\le88,
\]

and the claim that exactly 635 strengthened joker profiles remain.  The
packet independently verifies the deductions and enumeration, but not their
dimension-seven premise.
