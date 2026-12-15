import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15719L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15719L00b
namespace BoxTrial.TL15719L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(607750275893219/1125899906842624),(2436952688723937/4503599627370496),0,(4998995586381251/576460752303423488),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 0 (4867953792296813/9007199254740992) false) 1 (4998995586381251/1152921504606846976) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 3320239789e-15 rounded down) -/
def floorAt : ℚ := 33/10000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15719L00b.valid BoxTrial.P15719L00c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15719L00
