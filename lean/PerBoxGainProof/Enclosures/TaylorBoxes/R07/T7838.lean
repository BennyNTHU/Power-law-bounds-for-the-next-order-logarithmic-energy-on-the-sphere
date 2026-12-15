import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7838c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7838b
namespace BoxTrial.T7838
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1016122449225897/2251799813685248),(511037017188479/1125899906842624),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7838b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7838b.valid
private theorem pass : taylorCheck BoxTrial.P7838c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7838c.valid pass
end BoxTrial.T7838
