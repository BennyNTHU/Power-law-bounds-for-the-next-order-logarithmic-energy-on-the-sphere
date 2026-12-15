import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8348Kr
namespace BoxTrial.GK8348
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4350165884154513/9007199254740992),(8747944449517513/18014398509481984),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 8348: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8348Kr.gain
end BoxTrial.GK8348
