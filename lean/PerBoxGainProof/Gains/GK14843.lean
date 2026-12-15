import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK14843Kr
namespace BoxTrial.GK14843
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2425049518421815/4503599627370496),(2436952688723937/4503599627370496),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(898257019427881/2251799813685248),(1874623344892969/4503599627370496)⟩
/-- archive line 14843: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK14843Kr.gain
end BoxTrial.GK14843
