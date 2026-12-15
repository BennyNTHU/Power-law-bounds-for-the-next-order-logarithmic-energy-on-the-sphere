import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10646c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10646b
namespace BoxTrial.T10646
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1194670003757725/2251799813685248),(4826292696239387/9007199254740992),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10646b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10646b.valid
private theorem pass : taylorCheck BoxTrial.P10646c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10646c.valid pass
end BoxTrial.T10646
