import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10887c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10887b
namespace BoxTrial.T10887
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10887b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10887b.valid
private theorem pass : taylorCheck BoxTrial.P10887c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10887c.valid pass
end BoxTrial.T10887
