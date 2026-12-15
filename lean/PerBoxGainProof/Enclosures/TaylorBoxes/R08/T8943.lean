import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8943c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8943b
namespace BoxTrial.T8943
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4350165884154513/9007199254740992),(8747944449517513/18014398509481984),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248),(1874623344892969/9007199254740992),(8748242276167189/36028797018963968)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8943b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8943b.valid
private theorem pass : taylorCheck BoxTrial.P8943c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8943c.valid pass
end BoxTrial.T8943
