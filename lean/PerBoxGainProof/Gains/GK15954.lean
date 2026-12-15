import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15954L1
import PerBoxGainProof.Floors.TLAt15954L0
namespace BoxTrial.GK15954
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1221452136937499/2251799813685248),(2448855859026059/4503599627370496),0,(4998995586381251/576460752303423488),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩
theorem g0 : GainClaim 40 (cutBox (⟨(1221452136937499/2251799813685248),(2448855859026059/4503599627370496),0,(4998995586381251/576460752303423488),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box) 2 (288028066012201/562949953421312) false) := gainClaim_of_at (by norm_num) BoxTrial.TLAt15954L0.marginAt (by decide +kernel)
/-- archive line 15954: join of 2 tleaf leaf gain claims -/
theorem gain : GainClaim 40 target := (gainClaim_join 2 (288028066012201/562949953421312) g0 BoxTrial.TL15954L1.gain)
end BoxTrial.GK15954
