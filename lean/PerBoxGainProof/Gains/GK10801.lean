import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK10801Kr
namespace BoxTrial.GK10801
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(1874623344892969/18014398509481984),(8748242276167189/72057594037927936),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩
/-- archive line 10801: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK10801Kr.gain
end BoxTrial.GK10801
