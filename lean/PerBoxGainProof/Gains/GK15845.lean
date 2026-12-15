import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.QKTL15845L01
import PerBoxGainProof.Gains.QKTL15845L10
import PerBoxGainProof.Gains.QKTL15845L110
import PerBoxGainProof.Gains.QKTL15845L111
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15845L00
namespace BoxTrial.GK15845
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1209548966635377/2251799813685248),(2419469907342695/4503599627370496),0,(4998995586381251/4611686018427387904),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩
/-- archive line 15845: join of 5 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 0 (4838567840613449/9007199254740992) (gainClaim_join 1 (4998995586381251/9223372036854775808) BoxTrial.TL15845L00.gain BoxTrial.QKTL15845L01.gain) (gainClaim_join 1 (4998995586381251/18446744073709551616) BoxTrial.QKTL15845L10.gain (gainClaim_join 1 (4998995586381251/9223372036854775808) BoxTrial.QKTL15845L110.gain BoxTrial.QKTL15845L111.gain)))
end BoxTrial.GK15845
