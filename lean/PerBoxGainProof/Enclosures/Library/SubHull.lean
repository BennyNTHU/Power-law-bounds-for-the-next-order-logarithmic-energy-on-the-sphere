import FrozenPackets
/-! Hull of packet jets over the two halves of a box (any axis, any cut). -/
namespace BoxTrial
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen
open Smale7.Fast.Profile.Param (Jet)

/-- Cut a box along axis `a` (0 = d, 1 = m, 2 = w) at `c`; `side = false` is the lower part. -/
def cutBox (b : Box) (a : Fin 3) (c : ℚ) (side : Bool) : Box :=
  match a, side with
  | 0, false => ⟨b.dl, c, b.ml, b.mh, b.wl, b.wh⟩
  | 0, true  => ⟨c, b.dh, b.ml, b.mh, b.wl, b.wh⟩
  | 1, false => ⟨b.dl, b.dh, b.ml, c, b.wl, b.wh⟩
  | 1, true  => ⟨b.dl, b.dh, c, b.mh, b.wl, b.wh⟩
  | 2, false => ⟨b.dl, b.dh, b.ml, b.mh, b.wl, c⟩
  | 2, true  => ⟨b.dl, b.dh, b.ml, b.mh, c, b.wh⟩

theorem contains_cut {b : Box} (a : Fin 3) (c : ℚ) {d m w : ℝ} (h : b.Contains d m w) :
    (cutBox b a c false).Contains d m w ∨ (cutBox b a c true).Contains d m w := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  fin_cases a
  · rcases le_total d (c : ℝ) with hc | hc
    · exact Or.inl ⟨h1, hc, h3, h4, h5, h6⟩
    · exact Or.inr ⟨hc, h2, h3, h4, h5, h6⟩
  · rcases le_total m (c : ℝ) with hc | hc
    · exact Or.inl ⟨h1, h2, h3, hc, h5, h6⟩
    · exact Or.inr ⟨h1, h2, hc, h4, h5, h6⟩
  · rcases le_total w (c : ℝ) with hc | hc
    · exact Or.inl ⟨h1, h2, h3, h4, h5, hc⟩
    · exact Or.inr ⟨h1, h2, h3, h4, hc, h6⟩

theorem packetValid_join {b : Box} (a : Fin 3) (c : ℚ) {J K : Jet IntervalRat}
    (hJ : PacketValid (cutBox b a c false) J) (hK : PacketValid (cutBox b a c true) K) :
    PacketValid b (joinJet J K) := by
  intro p hp
  rcases contains_cut a c hp with h | h
  · obtain ⟨j, r⟩ := hJ p h; exact ⟨joinJet_left j, r⟩
  · obtain ⟨j, r⟩ := hK p h; exact ⟨joinJet_right j, r⟩

/-- Widen a valid packet jet. -/
theorem packetValid_widen {b : Box} {J K : Jet IntervalRat} (hJ : PacketValid b J)
    (h : jetCheck K J = true) : PacketValid b K := by
  intro p hp
  obtain ⟨j, r⟩ := hJ p hp
  exact ⟨jetCheck_mem h j, r⟩

end BoxTrial
