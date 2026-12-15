import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK14885Kr
namespace BoxTrial.GK14885
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2448855859026059/4503599627370496),(2460759029328181/4503599627370496),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(1718404732818555/4503599627370496),(898257019427881/2251799813685248)⟩
/-- archive line 14885: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK14885Kr.gain
end BoxTrial.GK14885
