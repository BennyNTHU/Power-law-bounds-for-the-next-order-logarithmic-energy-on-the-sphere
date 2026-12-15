import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10645c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10645b
namespace BoxTrial.T10645
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1194670003757725/2251799813685248),(4826292696239387/9007199254740992),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10645b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10645b.valid
/-- per-box floor (K4, perbox/pblib.py t_pk: q1) -/
def floorAt : ℚ := 17/100000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt vb BoxTrial.P10645c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
theorem gain : BoxTrial.K6.GainClaim 40 target :=
  BoxTrial.K6.gainClaim_of_at (by norm_num) marginAt (by decide +kernel)
end BoxTrial.T10645
