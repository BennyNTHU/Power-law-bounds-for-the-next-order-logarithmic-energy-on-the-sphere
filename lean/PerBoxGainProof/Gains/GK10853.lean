import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10853Kr
namespace BoxTrial.GK10853
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4635841971405437/9007199254740992),(291228019500605/562949953421312),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4686558362232423/9007199254740992),(4998995586381251/9007199254740992)⟩
/-- archive line 10853: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10853Kr.gain
end BoxTrial.GK10853
