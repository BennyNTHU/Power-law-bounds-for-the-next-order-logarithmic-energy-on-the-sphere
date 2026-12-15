import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10237Kr
namespace BoxTrial.GK10237
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2294114645098475/4503599627370496),(2306017815400597/4503599627370496),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩
/-- archive line 10237: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10237Kr.gain
end BoxTrial.GK10237
