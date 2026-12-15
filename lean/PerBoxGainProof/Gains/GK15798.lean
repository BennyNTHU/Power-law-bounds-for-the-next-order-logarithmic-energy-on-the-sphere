import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15798L0
import PerBoxGainProof.Floors.TLAt15798L1
namespace BoxTrial.GK15798
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2417610036982989/4503599627370496),(4836707970253743/9007199254740992),0,(4998995586381251/2305843009213693952),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩
theorem g1 : GainClaim 40 (cutBox (⟨(2417610036982989/4503599627370496),(4836707970253743/9007199254740992),0,(4998995586381251/2305843009213693952),(4686558362232423/9007199254740992),(1176521422185431/2251799813685248)⟩ : Box) 1 (4998995586381251/4611686018427387904) true) := gainClaim_of_at (by norm_num) BoxTrial.TLAt15798L1.marginAt (by decide +kernel)
/-- archive line 15798: join of 2 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 1 (4998995586381251/4611686018427387904) BoxTrial.TL15798L0.gain g1)
end BoxTrial.GK15798
