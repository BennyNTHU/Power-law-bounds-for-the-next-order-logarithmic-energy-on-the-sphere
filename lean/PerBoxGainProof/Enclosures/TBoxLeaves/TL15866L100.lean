import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15866L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15866L100b
namespace BoxTrial.TL15866L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(2419469907342695/4503599627370496),0,(4998995586381251/4611686018427387904),(4715849351996375/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/9223372036854775808) true) 2 (1180182795905925/2251799813685248) false) 0 (4838567840613449/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 5174459e-15 rounded down) -/
def floorAt : ℚ := 51/10000000000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15866L100b.valid BoxTrial.P15866L100c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15866L100
