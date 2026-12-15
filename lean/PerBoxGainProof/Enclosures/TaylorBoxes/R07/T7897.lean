import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7897c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7897b
namespace BoxTrial.T7897
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4183521499924807/9007199254740992),(8414655681058101/18014398509481984),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7897b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7897b.valid
private theorem pass : taylorCheck BoxTrial.P7897c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7897c.valid pass
end BoxTrial.T7897
