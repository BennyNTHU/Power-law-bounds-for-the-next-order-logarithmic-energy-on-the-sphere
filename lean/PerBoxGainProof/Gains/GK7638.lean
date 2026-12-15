import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7638Kr
namespace BoxTrial.GK7638
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(4686558362232423/9007199254740992),(4998995586381251/9007199254740992),(8748242276167189/72057594037927936),(4998995586381251/36028797018963968)⟩
/-- archive line 7638: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7638Kr.gain
end BoxTrial.GK7638
