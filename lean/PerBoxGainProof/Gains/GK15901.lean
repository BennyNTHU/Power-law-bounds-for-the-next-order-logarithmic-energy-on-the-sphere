import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.QKTL15901L000
import PerBoxGainProof.Gains.QKTL15901L001
import PerBoxGainProof.Gains.QKTL15901L011
import PerBoxGainProof.Gains.QKTL15901L10
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15901L010
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15901L11
namespace BoxTrial.GK15901
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2420585829558519/4503599627370496),(4844147451692569/9007199254740992),0,(4998995586381251/2305843009213693952),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩
/-- archive line 15901: join of 6 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 0 (1210664888851201/2251799813685248) (gainClaim_join 1 (4998995586381251/4611686018427387904) (gainClaim_join 2 (2348161012743537/4503599627370496) BoxTrial.QKTL15901L000.gain BoxTrial.QKTL15901L001.gain) (gainClaim_join 2 (2348161012743537/4503599627370496) BoxTrial.TL15901L010.gain BoxTrial.QKTL15901L011.gain)) (gainClaim_join 1 (4998995586381251/4611686018427387904) BoxTrial.QKTL15901L10.gain BoxTrial.TL15901L11.gain))
end BoxTrial.GK15901
