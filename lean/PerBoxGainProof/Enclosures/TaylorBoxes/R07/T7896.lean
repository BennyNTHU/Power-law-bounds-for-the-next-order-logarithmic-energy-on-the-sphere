import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7896c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7896b
namespace BoxTrial.T7896
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4159715159320563/9007199254740992),(4183521499924807/9007199254740992),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7896b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7896b.valid
private theorem pass : taylorCheck BoxTrial.P7896c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7896c.valid pass
end BoxTrial.T7896
