import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16298Kr
namespace BoxTrial.GK16298
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(627092927634167/1125899906842624),(158261128196307/281474976710656),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(4998995586381251/18014398509481984),(1405967508669727/4503599627370496)⟩
/-- archive line 16298: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16298Kr.gain
end BoxTrial.GK16298
