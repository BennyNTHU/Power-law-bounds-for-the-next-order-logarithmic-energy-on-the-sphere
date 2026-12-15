import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK14778Kr
namespace BoxTrial.GK14778
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2436952688723937/4503599627370496),(2448855859026059/4503599627370496),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩
/-- archive line 14778: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK14778Kr.gain
end BoxTrial.GK14778
