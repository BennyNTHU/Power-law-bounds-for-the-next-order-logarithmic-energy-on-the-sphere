import CheckedArchiveLines
import PhysicalPartitionCore
/-! Assembly of `OriginalNumericalCertificate` from a list of checked archive lines. -/
namespace BoxTrial
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast

theorem numericalClaims_of_forall {P : ℕ → Box → Prop} :
    ∀ {t : Tree}, (∀ n b, t.HasNumeric n b → P n b) → numericalClaims P t
  | .numeric n b, h => h n b (.here n b)
  | .excluded, _ => trivial
  | .localRef, _ => trivial
  | .split _ _ l r, h =>
    ⟨numericalClaims_of_forall fun n b hb => h n b (.left hb),
     numericalClaims_of_forall fun n b hb => h n b (.right hb)⟩

theorem certificate_of_lines (a : CheckedArchiveLines)
    (complete : numericalLines Archive.branch1 = a.rows.mergeSort (· ≤ ·)) :
    OriginalNumericalCertificate :=
  numericalClaims_of_forall fun _ _ hb d m w hx => a.allMargins complete hb hx

end BoxTrial
