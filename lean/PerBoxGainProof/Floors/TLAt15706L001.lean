import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15706L001
namespace BoxTrial.TLAt15706L001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15706L001` (staged quad 2345992543e-15) -/
def floorAt : ℚ := 23/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15706L001.target floorAt :=
  taylorMarginAt BoxTrial.P15706L001b.valid BoxTrial.P15706L001c.valid (s := BoxTrial.TL15706L001.sc) (by decide +kernel)
end BoxTrial.TLAt15706L001
