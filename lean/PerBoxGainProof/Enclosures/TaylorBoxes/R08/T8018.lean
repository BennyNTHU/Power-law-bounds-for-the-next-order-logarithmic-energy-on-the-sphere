import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8018c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8018b
namespace BoxTrial.T8018
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4159715159320563/9007199254740992),(4183521499924807/9007199254740992),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8018b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8018b.valid
private theorem pass : taylorCheck BoxTrial.P8018c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8018c.valid pass
end BoxTrial.T8018
