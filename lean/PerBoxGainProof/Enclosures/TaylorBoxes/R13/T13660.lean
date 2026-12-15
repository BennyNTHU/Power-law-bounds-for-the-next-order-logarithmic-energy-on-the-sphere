import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13660c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13660b
namespace BoxTrial.T13660
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2270308304494231/4503599627370496),(2282211474796353/4503599627370496),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(165982275329065/281474976710656),(2733825711302247/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13660b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13660b.valid
private theorem pass : taylorCheck BoxTrial.P13660c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13660c.valid pass
end BoxTrial.T13660
