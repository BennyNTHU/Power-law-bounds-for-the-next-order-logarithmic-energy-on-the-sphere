import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7773c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7773b
namespace BoxTrial.T7773
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(8224204956224151/18014398509481984),(4135908818716319/9007199254740992),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(1718404732818555/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7773b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7773b.valid
private theorem pass : taylorCheck BoxTrial.P7773c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7773c.valid pass
end BoxTrial.T7773
