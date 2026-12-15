import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.QKTL15866L000
import PerBoxGainProof.Gains.QKTL15866L001
import PerBoxGainProof.Gains.QKTL15866L0100
import PerBoxGainProof.Gains.QKTL15866L0101
import PerBoxGainProof.Gains.QKTL15866L011
import PerBoxGainProof.Gains.QKTL15866L101
import PerBoxGainProof.Gains.QKTL15866L11
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15866L100
namespace BoxTrial.GK15866
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1209548966635377/2251799813685248),(2419469907342695/4503599627370496),0,(4998995586381251/4611686018427387904),(4715849351996375/9007199254740992),(2362806507625513/4503599627370496)⟩
/-- archive line 15866: join of 8 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 1 (4998995586381251/9223372036854775808) (gainClaim_join 0 (4838567840613449/9007199254740992) (gainClaim_join 2 (1180182795905925/2251799813685248) BoxTrial.QKTL15866L000.gain BoxTrial.QKTL15866L001.gain) (gainClaim_join 2 (1180182795905925/2251799813685248) (gainClaim_join 1 (4998995586381251/18446744073709551616) BoxTrial.QKTL15866L0100.gain BoxTrial.QKTL15866L0101.gain) BoxTrial.QKTL15866L011.gain)) (gainClaim_join 2 (1180182795905925/2251799813685248) (gainClaim_join 0 (4838567840613449/9007199254740992) BoxTrial.TL15866L100.gain BoxTrial.QKTL15866L101.gain) BoxTrial.QKTL15866L11.gain))
end BoxTrial.GK15866
