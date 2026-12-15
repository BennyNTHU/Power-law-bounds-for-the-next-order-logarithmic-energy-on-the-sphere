import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15033Kr
namespace BoxTrial.GK15033
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2472662199630303/4503599627370496),(4969130739864849/9007199254740992),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩
/-- archive line 15033: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15033Kr.gain
end BoxTrial.GK15033
