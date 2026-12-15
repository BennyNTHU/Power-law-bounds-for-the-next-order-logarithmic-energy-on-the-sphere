import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK16263Kr
namespace BoxTrial.GK16263
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1248234270117273/2251799813685248),(627092927634167/1125899906842624),(4998995586381251/36028797018963968),(1405967508669727/9007199254740992),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩
/-- archive line 16263: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK16263Kr.gain
end BoxTrial.GK16263
