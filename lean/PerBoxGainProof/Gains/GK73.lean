import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK73K00
import PerBoxGainProof.Gains.TK73K01
import PerBoxGainProof.Gains.TK73K10
import PerBoxGainProof.Gains.TK73K11
namespace BoxTrial.GK73
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(47140793911201/140737488355328),(3112236172733839/9007199254740992),0,(4998995586381251/36028797018963968),(4998995586381251/36028797018963968),(4998995586381251/18014398509481984)⟩
/-- archive line 73: join of 4 tk leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 1 (4998995586381251/72057594037927936) (gainClaim_join 2 (14996986759143753/72057594037927936) BoxTrial.TK73K00.gain BoxTrial.TK73K01.gain) (gainClaim_join 2 (14996986759143753/72057594037927936) BoxTrial.TK73K10.gain BoxTrial.TK73K11.gain))
end BoxTrial.GK73
