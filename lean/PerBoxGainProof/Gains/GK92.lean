import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK92K0
import PerBoxGainProof.Gains.TK92K1
namespace BoxTrial.GK92
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(47140793911201/140737488355328),(3112236172733839/9007199254740992),0,(4998995586381251/72057594037927936),(4998995586381251/18014398509481984),(1874623344892969/4503599627370496)⟩
/-- archive line 92: join of 2 tk leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 2 (12497488965953127/36028797018963968) BoxTrial.TK92K0.gain BoxTrial.TK92K1.gain)
end BoxTrial.GK92
