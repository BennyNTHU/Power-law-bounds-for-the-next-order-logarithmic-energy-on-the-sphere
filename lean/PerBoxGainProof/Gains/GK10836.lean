import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10836Kr
namespace BoxTrial.GK10836
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4635841971405437/9007199254740992),(291228019500605/562949953421312),0,(4998995586381251/144115188075855872),(8748242276167189/18014398509481984),(4686558362232423/9007199254740992)⟩
/-- archive line 10836: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10836Kr.gain
end BoxTrial.GK10836
