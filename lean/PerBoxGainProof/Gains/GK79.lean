import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK79K00
import PerBoxGainProof.Gains.TK79K01
import PerBoxGainProof.Gains.TK79K10
import PerBoxGainProof.Gains.TK79K11
namespace BoxTrial.GK79
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(3112236172733839/9007199254740992),(1603730767575407/4503599627370496),0,(4998995586381251/36028797018963968),(4998995586381251/36028797018963968),(4998995586381251/18014398509481984)⟩
/-- archive line 79: join of 4 tk leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 1 (4998995586381251/72057594037927936) (gainClaim_join 2 (14996986759143753/72057594037927936) BoxTrial.TK79K00.gain BoxTrial.TK79K01.gain) (gainClaim_join 2 (14996986759143753/72057594037927936) BoxTrial.TK79K10.gain BoxTrial.TK79K11.gain))
end BoxTrial.GK79
