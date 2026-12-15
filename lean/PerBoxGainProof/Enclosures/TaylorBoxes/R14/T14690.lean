import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14690c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14690b
namespace BoxTrial.T14690
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4826292696239387/9007199254740992),(2436952688723937/4503599627370496),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P14690b.jet
theorem vb : PacketValid target Jb := BoxTrial.P14690b.valid
private theorem pass : taylorCheck BoxTrial.P14690c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P14690c.valid pass
end BoxTrial.T14690
