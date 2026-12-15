import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.P4120c
import PerBoxGainProof.Enclosures.TaylorBoxes.R04.P4120b
namespace BoxTrial.T4120
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3993070775090857/9007199254740992),(8033754231390201/18014398509481984),(2030841956967383/4503599627370496),(8748242276167189/18014398509481984),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P4120b.jet
theorem vb : PacketValid target Jb := BoxTrial.P4120b.valid
private theorem pass : taylorCheck BoxTrial.P4120c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P4120c.valid pass
end BoxTrial.T4120
