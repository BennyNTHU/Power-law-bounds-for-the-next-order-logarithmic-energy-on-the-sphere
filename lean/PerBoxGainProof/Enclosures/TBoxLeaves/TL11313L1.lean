import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11313L1c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11313L1b
namespace BoxTrial.TL11313L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(148589802325833/281474976710656),(2383388422364389/4503599627370496),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992)⟩ : Box) 1 (1874623344892969/72057594037927936) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11313L1c.jet BoxTrial.P11313L1b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11313L1b.valid BoxTrial.P11313L1c.valid pass
end BoxTrial.TL11313L1
