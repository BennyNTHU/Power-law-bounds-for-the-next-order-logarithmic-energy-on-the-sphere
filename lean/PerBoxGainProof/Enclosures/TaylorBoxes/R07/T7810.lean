import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7810c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7810b
namespace BoxTrial.T7810
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1016122449225897/2251799813685248),(511037017188479/1125899906842624),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7810b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7810b.valid
private theorem pass : taylorCheck BoxTrial.P7810c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7810c.valid pass
end BoxTrial.T7810
