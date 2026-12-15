import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8926Kr
namespace BoxTrial.GK8926
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4350165884154513/9007199254740992),(8747944449517513/18014398509481984),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(1874623344892969/9007199254740992),(2030841956967383/9007199254740992)⟩
/-- archive line 8926: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8926Kr.gain
end BoxTrial.GK8926
