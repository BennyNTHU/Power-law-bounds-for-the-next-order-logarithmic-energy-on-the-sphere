import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16500Kr
namespace BoxTrial.GK16500
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1260137440419395/2251799813685248),(158261128196307/281474976710656),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩
/-- archive line 16500: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16500Kr.gain
end BoxTrial.GK16500
