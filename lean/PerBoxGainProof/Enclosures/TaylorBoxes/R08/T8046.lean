import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8046c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8046b
namespace BoxTrial.T8046
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4183521499924807/9007199254740992),(8414655681058101/18014398509481984),(4842776974306837/9007199254740992),(4998995586381251/9007199254740992),(1405967508669727/9007199254740992),(1562186120744141/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8046b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8046b.valid
private theorem pass : taylorCheck BoxTrial.P8046c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8046c.valid pass
end BoxTrial.T8046
