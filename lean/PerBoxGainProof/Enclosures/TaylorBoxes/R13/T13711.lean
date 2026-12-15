import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13711c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13711b
namespace BoxTrial.T13711
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2306017815400597/4503599627370496),(4635841971405437/9007199254740992),0,(4998995586381251/288230376151711744),(165982275329065/281474976710656),(2733825711302247/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13711b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13711b.valid
private theorem pass : taylorCheck BoxTrial.P13711c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13711c.valid pass
end BoxTrial.T13711
