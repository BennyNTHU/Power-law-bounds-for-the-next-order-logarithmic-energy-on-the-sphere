import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15449Kr
namespace BoxTrial.GK15449
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(76712732630535/140737488355328),(2460759029328181/4503599627370496),0,(4998995586381251/288230376151711744),(1054475631502295/2251799813685248),(4296011832046387/9007199254740992)⟩
/-- archive line 15449: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15449Kr.gain
end BoxTrial.GK15449
