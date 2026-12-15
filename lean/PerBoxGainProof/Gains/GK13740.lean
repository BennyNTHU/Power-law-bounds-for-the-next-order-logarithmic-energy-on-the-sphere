import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13740Kr
namespace BoxTrial.GK13740
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),0,(4998995586381251/288230376151711744),(2577607099227833/4503599627370496),(165982275329065/281474976710656)⟩
/-- archive line 13740: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13740Kr.gain
end BoxTrial.GK13740
