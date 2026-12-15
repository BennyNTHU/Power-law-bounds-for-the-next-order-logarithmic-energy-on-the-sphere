import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7822Kr
namespace BoxTrial.GK7822
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1016122449225897/2251799813685248),(511037017188479/1125899906842624),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(8748242276167189/36028797018963968),(4686558362232423/18014398509481984)⟩
/-- archive line 7822: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7822Kr.gain
end BoxTrial.GK7822
