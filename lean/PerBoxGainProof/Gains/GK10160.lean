import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10160Kr
namespace BoxTrial.GK10160
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2306017815400597/4503599627370496),(4635841971405437/9007199254740992),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩
/-- archive line 10160: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10160Kr.gain
end BoxTrial.GK10160
