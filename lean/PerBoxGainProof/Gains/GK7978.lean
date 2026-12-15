import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7978Kr
namespace BoxTrial.GK7978
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8414655681058101/18014398509481984),(2115567090566647/4503599627370496),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496),(1874623344892969/9007199254740992),(2030841956967383/9007199254740992)⟩
/-- archive line 7978: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7978Kr.gain
end BoxTrial.GK7978
