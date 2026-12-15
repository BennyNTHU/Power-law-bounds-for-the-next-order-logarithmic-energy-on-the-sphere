import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11333L111c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11333L111b
namespace BoxTrial.TL11333L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1194670003757725/2251799813685248),(600310794454393/1125899906842624),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box) 0 (2395291592666511/4503599627370496) true) 2 (2226115222060401/4503599627370496) true) 1 (1874623344892969/72057594037927936) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11333L111c.jet BoxTrial.P11333L111b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11333L111b.valid BoxTrial.P11333L111c.valid pass
end BoxTrial.TL11333L111
