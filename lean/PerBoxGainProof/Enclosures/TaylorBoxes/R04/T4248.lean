import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.P4248c
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.P4248b
namespace BoxTrial.T4248
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(8033754231390201/18014398509481984),(252542716018709/562949953421312),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992),(8748242276167189/36028797018963968),(4686558362232423/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P4248b.jet
theorem vb : PacketValid target Jb := BoxTrial.P4248b.valid
private theorem pass : taylorCheck BoxTrial.P4248c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P4248c.valid pass
end BoxTrial.T4248
