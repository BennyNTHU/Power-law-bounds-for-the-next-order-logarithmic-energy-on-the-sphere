import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8733c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8733b
namespace BoxTrial.T8733
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4326359543550269/9007199254740992),(4350165884154513/9007199254740992),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(1874623344892969/9007199254740992),(2030841956967383/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8733b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8733b.valid
private theorem pass : taylorCheck BoxTrial.P8733c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8733c.valid pass
end BoxTrial.T8733
