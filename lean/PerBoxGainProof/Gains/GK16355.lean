import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16355Kr
namespace BoxTrial.GK16355
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1272040610721517/2251799813685248),(5111968783490311/9007199254740992),0,(4998995586381251/288230376151711744),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩
/-- archive line 16355: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16355Kr.gain
end BoxTrial.GK16355
