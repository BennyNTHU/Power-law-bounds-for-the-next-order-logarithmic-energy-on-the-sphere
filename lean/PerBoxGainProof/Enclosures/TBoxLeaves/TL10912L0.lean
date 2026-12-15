import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10912L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10912L0b
namespace BoxTrial.TL10912L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(588407624152271/1125899906842624),(1182766833455603/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4686558362232423/9007199254740992),(4842776974306837/9007199254740992)⟩ : Box) 0 (2359582081760145/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P10912L0c.jet BoxTrial.P10912L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P10912L0b.valid BoxTrial.P10912L0c.valid pass
end BoxTrial.TL10912L0
