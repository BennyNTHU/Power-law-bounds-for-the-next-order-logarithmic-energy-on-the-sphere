import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK14925Kr
namespace BoxTrial.GK14925
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4969130739864849/9007199254740992),(627092927634167/1125899906842624),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(4998995586381251/18014398509481984),(1405967508669727/4503599627370496)⟩
/-- archive line 14925: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK14925Kr.gain
end BoxTrial.GK14925
