import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10856L0c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10856L0b
namespace BoxTrial.TL10856L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4686558362232423/9007199254740992),(4998995586381251/9007199254740992)⟩ : Box) 2 (4842776974306837/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P10856L0c.jet BoxTrial.P10856L0b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P10856L0b.valid BoxTrial.P10856L0c.valid pass
end BoxTrial.TL10856L0
