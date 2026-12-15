import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14847c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14847b
namespace BoxTrial.T14847
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4826292696239387/9007199254740992),(2425049518421815/4503599627370496),(1874623344892969/18014398509481984),(8748242276167189/72057594037927936),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P14847b.jet
theorem vb : PacketValid target Jb := BoxTrial.P14847b.valid
/-- per-box floor (K4, perbox/pblib.py t_pk: q1) -/
def floorAt : ℚ := 11/100000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt vb BoxTrial.P14847c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
end BoxTrial.T14847
