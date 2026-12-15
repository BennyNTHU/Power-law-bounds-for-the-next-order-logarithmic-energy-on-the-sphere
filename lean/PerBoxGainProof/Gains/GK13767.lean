import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13767Kr
namespace BoxTrial.GK13767
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1170863663153481/2251799813685248),(2347678911458023/4503599627370496),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4998995586381251/9007199254740992),(2577607099227833/4503599627370496)⟩
/-- archive line 13767: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13767Kr.gain
end BoxTrial.GK13767
