import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK8643Kr
namespace BoxTrial.GK8643
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2139373431170891/4503599627370496),(8605106405892051/18014398509481984),(111/256),(2030841956967383/4503599627370496),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 8643: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK8643Kr.gain
end BoxTrial.GK8643
