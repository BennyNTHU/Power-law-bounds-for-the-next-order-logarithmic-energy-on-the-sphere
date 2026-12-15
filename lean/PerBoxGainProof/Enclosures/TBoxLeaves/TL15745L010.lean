import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15745L010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15745L010b
namespace BoxTrial.TL15745L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2425049518421815/4503599627370496),(4856050621994691/9007199254740992),0,(4998995586381251/1152921504606846976),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 0 (606634353677395/1125899906842624) false) 2 (2313988191352259/4503599627370496) true) 2 (1161875927303455/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 618498892e-15 rounded down) -/
def floorAt : ℚ := 61/100000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15745L010b.valid BoxTrial.P15745L010c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15745L010
