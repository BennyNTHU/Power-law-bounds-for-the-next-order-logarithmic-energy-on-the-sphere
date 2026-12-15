import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7854Kr
namespace BoxTrial.GK7854
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8224204956224151/18014398509481984),(4135908818716319/9007199254740992),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992),(2030841956967383/9007199254740992),(8748242276167189/36028797018963968)⟩
/-- archive line 7854: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7854Kr.gain
end BoxTrial.GK7854
