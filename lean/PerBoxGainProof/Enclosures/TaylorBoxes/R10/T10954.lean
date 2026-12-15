import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10954c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10954b
namespace BoxTrial.T10954
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4635841971405437/9007199254740992),(291228019500605/562949953421312),(4998995586381251/72057594037927936),(1562186120744141/18014398509481984),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10954b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10954b.valid
private theorem pass : taylorCheck BoxTrial.P10954c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10954c.valid pass
end BoxTrial.T10954
