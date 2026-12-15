import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7737c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7737b
namespace BoxTrial.T7737
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(511037017188479/1125899906842624),(8224204956224151/18014398509481984),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7737b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7737b.valid
private theorem pass : taylorCheck BoxTrial.P7737c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7737c.valid pass
end BoxTrial.T7737
