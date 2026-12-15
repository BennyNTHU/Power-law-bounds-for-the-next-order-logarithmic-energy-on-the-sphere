import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Floors.TEAt483Er
namespace BoxTrial.GK483
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(682833680766485/2251799813685248),(2826560085482915/9007199254740992),0,(4998995586381251/72057594037927936),(1562186120744141/2251799813685248),(1718404732818555/2251799813685248)⟩
theorem g0 : GainClaim 40 (⟨(682833680766485/2251799813685248),(2826560085482915/9007199254740992),0,(4998995586381251/72057594037927936),(1562186120744141/2251799813685248),(1718404732818555/2251799813685248)⟩ : Box) := gainClaim_of_at (by norm_num) BoxTrial.TEAt483Er.marginAt (by decide +kernel)
/-- archive line 483: join of 1 e3 leaf gain claims -/
theorem gain : GainClaim 40 target := g0
end BoxTrial.GK483
