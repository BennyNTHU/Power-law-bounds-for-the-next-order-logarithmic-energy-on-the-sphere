import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13642c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13642b
namespace BoxTrial.T13642
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2270308304494231/4503599627370496),(2282211474796353/4503599627370496),0,(4998995586381251/144115188075855872),(2577607099227833/4503599627370496),(165982275329065/281474976710656)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13642b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13642b.valid
private theorem pass : taylorCheck BoxTrial.P13642c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13642c.valid pass
end BoxTrial.T13642
