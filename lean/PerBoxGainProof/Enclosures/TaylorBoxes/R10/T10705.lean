import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10705c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10705b
namespace BoxTrial.T10705
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4635841971405437/9007199254740992),(291228019500605/562949953421312),0,(4998995586381251/144115188075855872),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10705b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10705b.valid
private theorem pass : taylorCheck BoxTrial.P10705c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10705c.valid pass
end BoxTrial.T10705
