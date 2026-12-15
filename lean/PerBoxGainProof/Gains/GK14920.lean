import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.TK14920Kr
namespace BoxTrial.GK14920
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2460759029328181/4503599627370496),(2472662199630303/4503599627370496),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩
/-- archive line 14920: join of 1 tk leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.TK14920Kr.gain
end BoxTrial.GK14920
