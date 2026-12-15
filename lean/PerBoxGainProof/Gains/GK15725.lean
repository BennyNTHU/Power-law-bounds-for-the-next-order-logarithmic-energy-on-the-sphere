import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15725Kr
namespace BoxTrial.GK15725
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2425049518421815/4503599627370496),(4856050621994691/9007199254740992),(4998995586381251/288230376151711744),(1874623344892969/72057594037927936),(8748242276167189/18014398509481984),(2226115222060401/4503599627370496)⟩
/-- archive line 15725: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15725Kr.gain
end BoxTrial.GK15725
