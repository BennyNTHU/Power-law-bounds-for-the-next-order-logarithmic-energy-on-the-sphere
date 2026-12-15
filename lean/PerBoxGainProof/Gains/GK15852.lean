import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Floors.TEAt15852Er
namespace BoxTrial.GK15852
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2419469907342695/4503599627370496),(1209827947189333/2251799813685248),0,(4998995586381251/18446744073709551616),(2355483760184525/4503599627370496),(589176054522839/1125899906842624)⟩
theorem g0 : GainClaim 40 (⟨(2419469907342695/4503599627370496),(1209827947189333/2251799813685248),0,(4998995586381251/18446744073709551616),(2355483760184525/4503599627370496),(589176054522839/1125899906842624)⟩ : Box) := gainClaim_of_at (by norm_num) BoxTrial.TEAt15852Er.marginAt (by decide +kernel)
/-- archive line 15852: join of 1 e3 leaf gain claims -/
theorem gain : GainClaim 40 target := g0
end BoxTrial.GK15852
