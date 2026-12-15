import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15863L111c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15863L111b
namespace BoxTrial.TL15863L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(4839683762829273/9007199254740992),(4998995586381251/4611686018427387904),(4998995586381251/2305843009213693952),(1176521422185431/2251799813685248),(4715849351996375/9007199254740992)⟩ : Box) 0 (2419469907342695/4503599627370496) true) 2 (2355483760184525/4503599627370496) true) 1 (1874623344892969/1152921504606846976) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 12813600e-15 rounded down) -/
def floorAt : ℚ := 3/250000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15863L111b.valid BoxTrial.P15863L111c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15863L111
