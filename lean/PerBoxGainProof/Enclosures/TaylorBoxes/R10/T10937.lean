import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10937c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10937b
namespace BoxTrial.T10937
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4635841971405437/9007199254740992),(291228019500605/562949953421312),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10937b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10937b.valid
private theorem pass : taylorCheck BoxTrial.P10937c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10937c.valid pass
end BoxTrial.T10937
