import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11413Q32c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11413Q32b
namespace BoxTrial.TQ11413Q32
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2395291592666511/4503599627370496),(600310794454393/1125899906842624),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(8748242276167189/18014398509481984),(2226115222060401/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11413Q32c.jet BoxTrial.P11413Q32b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11413Q32b.valid BoxTrial.P11413Q32c.valid pass
end BoxTrial.TQ11413Q32
