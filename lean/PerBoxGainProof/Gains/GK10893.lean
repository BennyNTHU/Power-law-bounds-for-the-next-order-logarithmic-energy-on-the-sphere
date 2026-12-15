import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10893Kr
namespace BoxTrial.GK10893
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(588407624152271/1125899906842624),(1182766833455603/2251799813685248),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩
/-- archive line 10893: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10893Kr.gain
end BoxTrial.GK10893
