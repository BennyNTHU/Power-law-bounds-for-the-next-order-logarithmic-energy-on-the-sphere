import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16124L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16124L00b
namespace BoxTrial.TL16124L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2460759029328181/4503599627370496),(2472662199630303/4503599627370496),0,(4998995586381251/288230376151711744),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box) 0 (1233355307239621/2251799813685248) false) 2 (2226115222060401/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 32920138994e-15 rounded down) -/
def floorAt : ℚ := 1/31250
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P16124L00b.valid BoxTrial.P16124L00c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL16124L00
