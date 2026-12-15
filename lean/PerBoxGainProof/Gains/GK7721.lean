import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7721Kr
namespace BoxTrial.GK7721
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4135908818716319/9007199254740992),(4159715159320563/9007199254740992),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248),(1874623344892969/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 7721: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7721Kr.gain
end BoxTrial.GK7721
