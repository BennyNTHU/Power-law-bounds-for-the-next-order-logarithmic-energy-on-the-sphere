import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.QKTL15812L000
import PerBoxGainProof.Gains.QKTL15812L010
import PerBoxGainProof.Gains.QKTL15812L011
import PerBoxGainProof.Gains.QKTL15812L10010
import PerBoxGainProof.Gains.QKTL15812L10011
import PerBoxGainProof.Gains.QKTL15812L1100
import PerBoxGainProof.Gains.QKTL15812L1101
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15812L001
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15812L1000
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15812L101
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15812L111
namespace BoxTrial.GK15812
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2417610036982989/4503599627370496),(1209548966635377/2251799813685248),0,(4998995586381251/2305843009213693952),(2362806507625513/4503599627370496),(593142542720041/1125899906842624)⟩
/-- archive line 15812: join of 11 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 0 (4836707970253743/9007199254740992) (gainClaim_join 1 (4998995586381251/4611686018427387904) (gainClaim_join 2 (4735376678505677/9007199254740992) BoxTrial.QKTL15812L000.gain BoxTrial.TL15812L001.gain) (gainClaim_join 2 (4735376678505677/9007199254740992) BoxTrial.QKTL15812L010.gain BoxTrial.QKTL15812L011.gain)) (gainClaim_join 1 (4998995586381251/4611686018427387904) (gainClaim_join 2 (4735376678505677/9007199254740992) (gainClaim_join 0 (2418725959198813/4503599627370496) BoxTrial.TL15812L1000.gain (gainClaim_join 2 (295655927929897/562949953421312) BoxTrial.QKTL15812L10010.gain BoxTrial.QKTL15812L10011.gain)) BoxTrial.TL15812L101.gain) (gainClaim_join 2 (4735376678505677/9007199254740992) (gainClaim_join 0 (2418725959198813/4503599627370496) BoxTrial.QKTL15812L1100.gain BoxTrial.QKTL15812L1101.gain) BoxTrial.TL15812L111.gain)))
end BoxTrial.GK15812
