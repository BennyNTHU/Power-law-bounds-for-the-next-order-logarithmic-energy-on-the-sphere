import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK7626Kr
namespace BoxTrial.GK7626
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(8414655681058101/18014398509481984),(2115567090566647/4503599627370496),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968)⟩
/-- archive line 7626: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK7626Kr.gain
end BoxTrial.GK7626
