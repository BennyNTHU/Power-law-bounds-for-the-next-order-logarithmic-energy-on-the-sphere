import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Floors.TEAt475Er
namespace BoxTrial.GK475
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2826560085482915/9007199254740992),(5843570895799779/18014398509481984),0,(4998995586381251/72057594037927936),(4998995586381251/9007199254740992),(1405967508669727/2251799813685248)⟩
theorem g0 : GainClaim 40 (⟨(2826560085482915/9007199254740992),(5843570895799779/18014398509481984),0,(4998995586381251/72057594037927936),(4998995586381251/9007199254740992),(1405967508669727/2251799813685248)⟩ : Box) := gainClaim_of_at (by norm_num) BoxTrial.TEAt475Er.marginAt (by decide +kernel)
/-- archive line 475: join of 1 e3 leaf gain claims -/
theorem gain : GainClaim 40 target := g0
end BoxTrial.GK475
