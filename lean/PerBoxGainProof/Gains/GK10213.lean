import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10213Kr
namespace BoxTrial.GK10213
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2270308304494231/4503599627370496),(2282211474796353/4503599627370496),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(8748242276167189/18014398509481984),(4686558362232423/9007199254740992)⟩
/-- archive line 10213: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10213Kr.gain
end BoxTrial.GK10213
