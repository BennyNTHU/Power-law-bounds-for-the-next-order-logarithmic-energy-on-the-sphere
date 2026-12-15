import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8695c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8695b
namespace BoxTrial.T8695
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2139373431170891/4503599627370496),(8605106405892051/18014398509481984),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8695b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8695b.valid
private theorem pass : taylorCheck BoxTrial.P8695c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8695c.valid pass
end BoxTrial.T8695
