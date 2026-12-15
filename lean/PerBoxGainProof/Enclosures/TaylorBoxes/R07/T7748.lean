import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7748c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7748b
namespace BoxTrial.T7748
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(511037017188479/1125899906842624),(8224204956224151/18014398509481984),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(1562186120744141/9007199254740992),(1718404732818555/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7748b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7748b.valid
private theorem pass : taylorCheck BoxTrial.P7748c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7748c.valid pass
end BoxTrial.T7748
