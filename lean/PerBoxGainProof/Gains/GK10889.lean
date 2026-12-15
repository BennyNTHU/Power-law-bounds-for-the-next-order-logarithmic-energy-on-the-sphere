import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10889Kr
namespace BoxTrial.GK10889
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩
/-- archive line 10889: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10889Kr.gain
end BoxTrial.GK10889
