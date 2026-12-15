import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13686c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13686b
namespace BoxTrial.T13686
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2306017815400597/4503599627370496),(4635841971405437/9007199254740992),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(2577607099227833/4503599627370496),(165982275329065/281474976710656)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13686b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13686b.valid
private theorem pass : taylorCheck BoxTrial.P13686c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13686c.valid pass
end BoxTrial.T13686
