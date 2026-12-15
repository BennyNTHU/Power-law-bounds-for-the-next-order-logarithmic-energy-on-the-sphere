import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11302L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11302L00b
namespace BoxTrial.TL11302L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4842776974306837/9007199254740992),(4998995586381251/9007199254740992)⟩ : Box) 0 (2371485252062267/4503599627370496) false) 1 (1874623344892969/72057594037927936) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11302L00c.jet BoxTrial.P11302L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11302L00b.valid BoxTrial.P11302L00c.valid pass
end BoxTrial.TL11302L00
