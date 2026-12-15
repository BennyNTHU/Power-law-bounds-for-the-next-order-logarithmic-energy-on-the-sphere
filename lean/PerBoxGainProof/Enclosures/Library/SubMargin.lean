import PerBoxGainProof.Enclosures.Library.SubHull
/-! `BoxMargin` of a box from `BoxMargin` of its two halves. -/
namespace BoxTrial
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile

theorem boxMargin_join {b : Box} (a : Fin 3) (c : ℚ)
    (hl : BoxMargin (cutBox b a c false)) (hr : BoxMargin (cutBox b a c true)) : BoxMargin b := by
  intro d m w hx
  rcases contains_cut a c hx with h | h
  · exact hl h
  · exact hr h

end BoxTrial
