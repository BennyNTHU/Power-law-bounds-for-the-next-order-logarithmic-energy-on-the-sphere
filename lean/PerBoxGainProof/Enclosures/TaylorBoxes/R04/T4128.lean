import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.P4128c
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.P4128b
namespace BoxTrial.T4128
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(252542716018709/562949953421312),(1016122449225897/2251799813685248),(2030841956967383/4503599627370496),(8748242276167189/18014398509481984),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P4128b.jet
theorem vb : PacketValid target Jb := BoxTrial.P4128b.valid
private theorem pass : taylorCheck BoxTrial.P4128c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P4128c.valid pass
end BoxTrial.T4128
