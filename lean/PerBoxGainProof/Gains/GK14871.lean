import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK14871Kr
namespace BoxTrial.GK14871
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2448855859026059/4503599627370496),(2460759029328181/4503599627370496),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩
/-- archive line 14871: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK14871Kr.gain
end BoxTrial.GK14871
