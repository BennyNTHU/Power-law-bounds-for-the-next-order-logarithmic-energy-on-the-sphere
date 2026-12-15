import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10913L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10913L10b
namespace BoxTrial.TL10913L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(588407624152271/1125899906842624),(1182766833455603/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4842776974306837/9007199254740992),(4998995586381251/9007199254740992)⟩ : Box) 0 (2359582081760145/4503599627370496) true) 1 (1874623344892969/72057594037927936) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P10913L10c.jet BoxTrial.P10913L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P10913L10b.valid BoxTrial.P10913L10c.valid pass
end BoxTrial.TL10913L10
