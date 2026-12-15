import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK15602Kr
namespace BoxTrial.GK15602
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(4844147451692569/9007199254740992),(2425049518421815/4503599627370496),(1874623344892969/72057594037927936),(4998995586381251/144115188075855872),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩
/-- archive line 15602: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK15602Kr.gain
end BoxTrial.GK15602
