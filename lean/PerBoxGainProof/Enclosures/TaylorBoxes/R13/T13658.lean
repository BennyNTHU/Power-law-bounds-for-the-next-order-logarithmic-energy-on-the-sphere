import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13658c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13658b
namespace BoxTrial.T13658
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2270308304494231/4503599627370496),(2282211474796353/4503599627370496),0,(4998995586381251/288230376151711744),(165982275329065/281474976710656),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13658b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13658b.valid
private theorem pass : taylorCheck BoxTrial.P13658c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13658c.valid pass
end BoxTrial.T13658
