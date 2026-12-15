import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8160c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8160b
namespace BoxTrial.T8160
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8160b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8160b.valid
private theorem pass : taylorCheck BoxTrial.P8160c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8160c.valid pass
end BoxTrial.T8160
