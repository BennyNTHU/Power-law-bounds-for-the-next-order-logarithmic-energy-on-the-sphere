import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16524Kr
namespace BoxTrial.GK16524
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1272040610721517/2251799813685248),(5111968783490311/9007199254740992),0,(4998995586381251/288230376151711744),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩
/-- archive line 16524: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16524Kr.gain
end BoxTrial.GK16524
