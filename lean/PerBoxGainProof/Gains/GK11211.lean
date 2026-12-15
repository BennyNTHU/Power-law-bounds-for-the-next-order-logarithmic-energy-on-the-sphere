import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK11211Kr
namespace BoxTrial.GK11211
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(600310794454393/1125899906842624),(4826292696239387/9007199254740992),(4998995586381251/72057594037927936),(1562186120744141/18014398509481984),(1874623344892969/4503599627370496),(111/256)⟩
/-- archive line 11211: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK11211Kr.gain
end BoxTrial.GK11211
