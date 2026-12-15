import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10146Kr
namespace BoxTrial.GK10146
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2294114645098475/4503599627370496),(4635841971405437/9007199254740992),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩
/-- archive line 10146: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10146Kr.gain
end BoxTrial.GK10146
