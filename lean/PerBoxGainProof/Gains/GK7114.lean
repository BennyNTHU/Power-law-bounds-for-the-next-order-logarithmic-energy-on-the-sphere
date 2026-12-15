import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7114Kr
namespace BoxTrial.GK7114
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(549722320670375/1125899906842624),(8890782493142975/18014398509481984),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(4686558362232423/9007199254740992),(4998995586381251/9007199254740992)⟩
/-- archive line 7114: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7114Kr.gain
end BoxTrial.GK7114
