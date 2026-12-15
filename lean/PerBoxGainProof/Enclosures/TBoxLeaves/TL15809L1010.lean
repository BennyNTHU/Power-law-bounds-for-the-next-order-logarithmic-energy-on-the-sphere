import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15809L1010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15809L1010b
namespace BoxTrial.TL15809L1010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (⟨(302015267586903/562949953421312),(2417610036982989/4503599627370496),0,(4998995586381251/1152921504606846976),(2362806507625513/4503599627370496),(2382333834134815/4503599627370496)⟩ : Box) 0 (4833732177678213/9007199254740992) true) 1 (4998995586381251/2305843009213693952) false) 2 (4735376678505677/9007199254740992) true) 2 (593142542720041/1125899906842624) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 91844421e-15 rounded down) -/
def floorAt : ℚ := 91/1000000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15809L1010b.valid BoxTrial.P15809L1010c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15809L1010
