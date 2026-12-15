import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.QKTL15801L01
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15801L00
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15801L11
import PerBoxGainProof.Floors.TLAt15801L10
namespace BoxTrial.GK15801
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2417610036982989/4503599627370496),(4836707970253743/9007199254740992),0,(4998995586381251/2305843009213693952),(1176521422185431/2251799813685248),(2362806507625513/4503599627370496)⟩
theorem g2 : GainClaim 40 (cutBox (cutBox (⟨(2417610036982989/4503599627370496),(4836707970253743/9007199254740992),0,(4998995586381251/2305843009213693952),(1176521422185431/2251799813685248),(2362806507625513/4503599627370496)⟩ : Box) 1 (4998995586381251/4611686018427387904) true) 2 (4715849351996375/9007199254740992) false) := gainClaim_of_at (by norm_num) BoxTrial.TLAt15801L10.marginAt (by decide +kernel)
/-- archive line 15801: join of 4 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 1 (4998995586381251/4611686018427387904) (gainClaim_join 2 (4715849351996375/9007199254740992) BoxTrial.TL15801L00.gain BoxTrial.QKTL15801L01.gain) (gainClaim_join 2 (4715849351996375/9007199254740992) g2 BoxTrial.TL15801L11.gain))
end BoxTrial.GK15801
