import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13734Kr
namespace BoxTrial.GK13734
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4635841971405437/9007199254740992),(291228019500605/562949953421312),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(2577607099227833/4503599627370496),(165982275329065/281474976710656)⟩
/-- archive line 13734: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13734Kr.gain
end BoxTrial.GK13734
