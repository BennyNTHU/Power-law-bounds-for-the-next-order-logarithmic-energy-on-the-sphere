import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7829Kr
namespace BoxTrial.GK7829
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(511037017188479/1125899906842624),(8224204956224151/18014398509481984),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(8748242276167189/36028797018963968),(4686558362232423/18014398509481984)⟩
/-- archive line 7829: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7829Kr.gain
end BoxTrial.GK7829
