import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7922Kr
namespace BoxTrial.GK7922
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(111/256),(2030841956967383/4503599627370496),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩
/-- archive line 7922: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7922Kr.gain
end BoxTrial.GK7922
