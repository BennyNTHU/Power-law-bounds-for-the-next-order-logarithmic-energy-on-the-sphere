import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15749L110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15749L110b
namespace BoxTrial.TL15749L110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2425049518421815/4503599627370496),(607750275893219/1125899906842624),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(4530339750158009/9007199254740992),(288028066012201/562949953421312)⟩ : Box) 0 (4856050621994691/9007199254740992) true) 1 (1874623344892969/144115188075855872) true) 2 (1142348600794153/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
/-- per-box floor of this leaf (K4: staged quad 2864866715e-15 rounded down) -/
def floorAt : ℚ := 7/2500000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt BoxTrial.P15749L110b.valid BoxTrial.P15749L110c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.TL15749L110
