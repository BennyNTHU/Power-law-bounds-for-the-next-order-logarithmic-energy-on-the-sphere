import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10591c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10591b
namespace BoxTrial.T10591
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1194670003757725/2251799813685248),(4826292696239387/9007199254740992),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10591b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10591b.valid
private theorem pass : taylorCheck BoxTrial.P10591c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10591c.valid pass
end BoxTrial.T10591
