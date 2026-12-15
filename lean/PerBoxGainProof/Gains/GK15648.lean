import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Floors.TEAt15648Er
namespace BoxTrial.GK15648
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1209548966635377/2251799813685248),(2420585829558519/4503599627370496),0,(4998995586381251/2305843009213693952),(1161875927303455/2251799813685248),(2333515517861561/4503599627370496)⟩
theorem g0 : GainClaim 40 (⟨(1209548966635377/2251799813685248),(2420585829558519/4503599627370496),0,(4998995586381251/2305843009213693952),(1161875927303455/2251799813685248),(2333515517861561/4503599627370496)⟩ : Box) := gainClaim_of_at (by norm_num) BoxTrial.TEAt15648Er.marginAt (by decide +kernel)
/-- archive line 15648: join of 1 e3 leaf gain claims -/
theorem gain : GainClaim 40 target := g0
end BoxTrial.GK15648
