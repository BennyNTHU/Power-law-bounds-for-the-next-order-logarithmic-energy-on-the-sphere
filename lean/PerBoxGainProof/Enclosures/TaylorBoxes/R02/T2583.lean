import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2583c
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2583b
namespace BoxTrial.T2583
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(6319697707884653/18014398509481984),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496),(165982275329065/281474976710656),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P2583b.jet
theorem vb : PacketValid target Jb := BoxTrial.P2583b.valid
private theorem pass : taylorCheck BoxTrial.P2583c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P2583c.valid pass
end BoxTrial.T2583
