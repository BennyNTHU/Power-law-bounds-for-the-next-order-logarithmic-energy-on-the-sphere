import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Floors.TEAt15835Er
namespace BoxTrial.GK15835
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1209548966635377/2251799813685248),(4839683762829273/9007199254740992),0,(4998995586381251/4611686018427387904),(4686558362232423/9007199254740992),(2348161012743537/4503599627370496)⟩
theorem g0 : GainClaim 40 (⟨(1209548966635377/2251799813685248),(4839683762829273/9007199254740992),0,(4998995586381251/4611686018427387904),(4686558362232423/9007199254740992),(2348161012743537/4503599627370496)⟩ : Box) := gainClaim_of_at (by norm_num) BoxTrial.TEAt15835Er.marginAt (by decide +kernel)
/-- archive line 15835: join of 1 e3 leaf gain claims -/
theorem gain : GainClaim 40 target := g0
end BoxTrial.GK15835
