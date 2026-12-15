import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10750Kr
namespace BoxTrial.GK10750
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(588407624152271/1125899906842624),(1182766833455603/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩
/-- archive line 10750: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10750Kr.gain
end BoxTrial.GK10750
