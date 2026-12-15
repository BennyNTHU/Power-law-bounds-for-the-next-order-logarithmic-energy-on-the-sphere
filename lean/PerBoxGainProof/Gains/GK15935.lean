import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15935Kr
namespace BoxTrial.GK15935
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1221452136937499/2251799813685248),(2448855859026059/4503599627370496),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(8748242276167189/18014398509481984),(2226115222060401/4503599627370496)⟩
/-- archive line 15935: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15935Kr.gain
end BoxTrial.GK15935
