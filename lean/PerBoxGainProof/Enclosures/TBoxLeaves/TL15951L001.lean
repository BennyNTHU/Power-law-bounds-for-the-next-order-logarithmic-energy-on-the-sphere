import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15951L001c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15951L001b
namespace BoxTrial.TL15951L001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2436952688723937/4503599627370496),(1221452136937499/2251799813685248),0,(4998995586381251/576460752303423488),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box) 0 (4879856962598935/9007199254740992) false) 1 (4998995586381251/1152921504606846976) false) 2 (288028066012201/562949953421312) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 5847374398e-15 rounded down) -/
def floorAt : ℚ := 29/5000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15951L001b.valid BoxTrial.P15951L001c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15951L001
