import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10890c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10890b
namespace BoxTrial.T10890
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10890b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10890b.valid
/-- per-box floor (K4, perbox/pblib.py t_pk: q1) -/
def floorAt : ℚ := 11/250000
theorem marginAt : BoxMarginAt target floorAt :=
  taylorMarginAt vb BoxTrial.P10890c.valid (s := sc) (by decide +kernel)
theorem margin : BoxMargin target := boxMargin_of_at marginAt (by decide +kernel)
theorem quad : BoxTrial.K6.QuadClaim floorAt 0 0 target := BoxTrial.K6.quadClaim_of_at marginAt (by decide +kernel)
end BoxTrial.T10890
