import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11345Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11345Q32b
namespace BoxTrial.TQ11345Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2395291592666511/4503599627370496),(600310794454393/1125899906842624),(1874623344892969/72057594037927936),(4998995586381251/144115188075855872),(4530339750158009/9007199254740992),(288028066012201/562949953421312)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11345Q32c.jet BoxTrial.P11345Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11345Q32b.valid BoxTrial.P11345Q32c.valid pass
end BoxTrial.TQ11345Q32
