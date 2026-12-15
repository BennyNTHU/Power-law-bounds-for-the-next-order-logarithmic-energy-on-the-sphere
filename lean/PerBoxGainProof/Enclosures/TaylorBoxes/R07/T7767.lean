import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7767c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7767b
namespace BoxTrial.T7767
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4135908818716319/9007199254740992),(4159715159320563/9007199254740992),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7767b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7767b.valid
private theorem pass : taylorCheck BoxTrial.P7767c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7767c.valid pass
end BoxTrial.T7767
