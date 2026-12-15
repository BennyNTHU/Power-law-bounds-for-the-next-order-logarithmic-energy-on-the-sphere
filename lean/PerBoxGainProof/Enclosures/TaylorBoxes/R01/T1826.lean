import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1826c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1826b
namespace BoxTrial.T1826
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(6319697707884653/18014398509481984),(4998995586381251/72057594037927936),(4998995586381251/36028797018963968),(1405967508669727/2251799813685248),(1562186120744141/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P1826b.jet
theorem vb : PacketValid target Jb := BoxTrial.P1826b.valid
private theorem pass : taylorCheck BoxTrial.P1826c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P1826c.valid pass
end BoxTrial.T1826
