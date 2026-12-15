import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11375L10c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11375L10b
namespace BoxTrial.TL11375L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(600310794454393/1125899906842624),(2407194762968633/4503599627370496),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 0 (4808437940786205/9007199254740992) true) 1 (1874623344892969/144115188075855872) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11375L10c.jet BoxTrial.P11375L10b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11375L10b.valid BoxTrial.P11375L10c.valid pass
end BoxTrial.TL11375L10
