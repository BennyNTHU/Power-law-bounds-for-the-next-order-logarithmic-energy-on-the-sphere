import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11361L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11361L00b
namespace BoxTrial.TL11361L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(600310794454393/1125899906842624),(2407194762968633/4503599627370496),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box) 1 (1874623344892969/72057594037927936) false) 2 (2226115222060401/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11361L00c.jet BoxTrial.P11361L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11361L00b.valid BoxTrial.P11361L00c.valid pass
end BoxTrial.TL11361L00
