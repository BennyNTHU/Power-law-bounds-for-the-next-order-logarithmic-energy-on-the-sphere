import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15905L00110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15905L00110b
namespace BoxTrial.TL15905L00110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (cutBox (⟨(2420585829558519/4503599627370496),(4844147451692569/9007199254740992),(4998995586381251/2305843009213693952),(4998995586381251/1152921504606846976),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 0 (1210664888851201/2251799813685248) false) 1 (1874623344892969/576460752303423488) false) 2 (2348161012743537/4503599627370496) true) 2 (1176521422185431/2251799813685248) true) 2 (4715849351996375/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 36336172e-15 rounded down) -/
def floorAt : ℚ := 9/250000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15905L00110b.valid BoxTrial.P15905L00110c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15905L00110
