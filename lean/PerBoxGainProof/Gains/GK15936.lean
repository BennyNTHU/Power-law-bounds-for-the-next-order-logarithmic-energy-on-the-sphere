import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15936L0
import PerBoxGainProof.Floors.TLAt15936L1
namespace BoxTrial.GK15936
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1221452136937499/2251799813685248),(2448855859026059/4503599627370496),0,(4998995586381251/288230376151711744),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩
theorem g1 : GainClaim 40 (cutBox (⟨(1221452136937499/2251799813685248),(2448855859026059/4503599627370496),0,(4998995586381251/288230376151711744),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 1 (4998995586381251/576460752303423488) true) := gainClaim_of_at (by norm_num) BoxTrial.TLAt15936L1.marginAt (by decide +kernel)
/-- archive line 15936: join of 2 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 1 (4998995586381251/576460752303423488) BoxTrial.TL15936L0.gain g1)
end BoxTrial.GK15936
