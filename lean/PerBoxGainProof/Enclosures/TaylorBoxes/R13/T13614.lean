import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13614c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13614b
namespace BoxTrial.T13614
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(8890782493142975/18014398509481984),(4469197587175731/9007199254740992),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1405967508669727/2251799813685248),(742038407353467/1125899906842624)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13614b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13614b.valid
/-- per-box floor (K4, perbox/pblib.py t_pk: q1) -/
def floorAt : ℚ := 43/100000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt vb BoxTrial.P13614c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.T13614
