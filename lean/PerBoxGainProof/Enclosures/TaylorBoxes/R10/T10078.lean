import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10078c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10078b
namespace BoxTrial.T10078
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2258405134192109/4503599627370496),(2270308304494231/4503599627370496),0,(4998995586381251/144115188075855872),(4686558362232423/9007199254740992),(4998995586381251/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10078b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10078b.valid
private theorem pass : taylorCheck BoxTrial.P10078c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10078c.valid pass
end BoxTrial.T10078
