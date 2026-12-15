import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1918c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1918b
namespace BoxTrial.T1918
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(6319697707884653/18014398509481984),(1874623344892969/9007199254740992),(4998995586381251/18014398509481984),(165982275329065/281474976710656),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P1918b.jet
theorem vb : PacketValid target Jb := BoxTrial.P1918b.valid
private theorem pass : taylorCheck BoxTrial.P1918c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P1918c.valid pass
end BoxTrial.T1918
