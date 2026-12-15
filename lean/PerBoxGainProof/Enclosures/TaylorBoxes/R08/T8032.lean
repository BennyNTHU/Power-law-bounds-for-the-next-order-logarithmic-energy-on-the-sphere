import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8032c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8032b
namespace BoxTrial.T8032
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4183521499924807/9007199254740992),(8414655681058101/18014398509481984),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(1718404732818555/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8032b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8032b.valid
private theorem pass : taylorCheck BoxTrial.P8032c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8032c.valid pass
end BoxTrial.T8032
