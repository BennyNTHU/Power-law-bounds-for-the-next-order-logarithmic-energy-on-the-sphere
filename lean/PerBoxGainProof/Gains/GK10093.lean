import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10093Kr
namespace BoxTrial.GK10093
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4469197587175731/9007199254740992),(4493003927779975/9007199254740992),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968),(4686558362232423/9007199254740992),(4998995586381251/9007199254740992)⟩
/-- archive line 10093: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10093Kr.gain
end BoxTrial.GK10093
