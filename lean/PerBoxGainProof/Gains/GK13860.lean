import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK13860Kr
namespace BoxTrial.GK13860
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8414655681058101/18014398509481984),(2115567090566647/4503599627370496),(4998995586381251/9007199254740992),(2577607099227833/4503599627370496),(1405967508669727/9007199254740992),(1562186120744141/9007199254740992)⟩
/-- archive line 13860: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK13860Kr.gain
end BoxTrial.GK13860
