import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10067Kr
namespace BoxTrial.GK10067
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8890782493142975/18014398509481984),(4493003927779975/9007199254740992),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(8748242276167189/18014398509481984),(4686558362232423/9007199254740992)⟩
/-- archive line 10067: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10067Kr.gain
end BoxTrial.GK10067
