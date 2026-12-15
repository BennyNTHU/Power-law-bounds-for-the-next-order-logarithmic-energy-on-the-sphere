import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15859L0
import PerBoxGainProof.Floors.TLAt15859L1
namespace BoxTrial.GK15859
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1209827947189333/2251799813685248),(4839683762829273/9007199254740992),0,(4998995586381251/18446744073709551616),(2355483760184525/4503599627370496),(589176054522839/1125899906842624)⟩
theorem g1 : GainClaim 40 (cutBox (⟨(1209827947189333/2251799813685248),(4839683762829273/9007199254740992),0,(4998995586381251/18446744073709551616),(2355483760184525/4503599627370496),(589176054522839/1125899906842624)⟩ : Box) 0 (2419748887896651/4503599627370496) true) := gainClaim_of_at (by norm_num) BoxTrial.TLAt15859L1.marginAt (by decide +kernel)
/-- archive line 15859: join of 2 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 0 (2419748887896651/4503599627370496) BoxTrial.TL15859L0.gain g1)
end BoxTrial.GK15859
