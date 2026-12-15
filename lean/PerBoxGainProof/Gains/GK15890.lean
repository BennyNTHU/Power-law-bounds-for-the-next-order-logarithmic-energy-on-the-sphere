import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.QKTL15890L00
import PerBoxGainProof.Gains.QKTL15890L010
import PerBoxGainProof.Gains.QKTL15890L10
import PerBoxGainProof.Gains.QKTL15890L11
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15890L011
namespace BoxTrial.GK15890
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4839683762829273/9007199254740992),(2420027868450607/4503599627370496),0,(4998995586381251/9223372036854775808),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩
/-- archive line 15890: join of 5 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 1 (4998995586381251/18446744073709551616) (gainClaim_join 2 (589176054522839/1125899906842624) BoxTrial.QKTL15890L00.gain (gainClaim_join 0 (1209967437466311/2251799813685248) BoxTrial.QKTL15890L010.gain BoxTrial.TL15890L011.gain)) (gainClaim_join 2 (589176054522839/1125899906842624) BoxTrial.QKTL15890L10.gain BoxTrial.QKTL15890L11.gain))
end BoxTrial.GK15890
