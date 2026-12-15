import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.QKTE15891Er
namespace BoxTrial.GK15891
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := ⟨(2420027868450607/4503599627370496),(1210106927743289/2251799813685248),0,(4998995586381251/9223372036854775808),(2355483760184525/4503599627370496),(4715849351996375/9007199254740992)⟩
/-- archive line 15891: join of 1 e3 leaf gain claims -/
theorem gain : GainClaim 40 target := BoxTrial.QKTE15891Er.gain
end BoxTrial.GK15891
