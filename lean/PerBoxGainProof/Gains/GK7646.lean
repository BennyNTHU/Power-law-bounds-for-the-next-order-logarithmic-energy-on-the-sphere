import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7646Kr
namespace BoxTrial.GK7646
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1016122449225897/2251799813685248),(8224204956224151/18014398509481984),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 7646: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7646Kr.gain
end BoxTrial.GK7646
