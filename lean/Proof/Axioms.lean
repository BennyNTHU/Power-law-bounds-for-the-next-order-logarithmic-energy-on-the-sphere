import Proof.Main

/-!
Prints the axioms of Theorem 1.1 and of the theorems that prove it. Not part of the default target; run
`lake env lean Proof/Axioms.lean` after `lake build`.
-/

#print axioms Paper2.theorem_1_1
#print axioms SphericalLogEnergy.Strain.dN_lower_K6_K40
#print axioms SphericalLogEnergy.QuadGain.perBoxGain_40
#print axioms Paper2.upper_all_70
