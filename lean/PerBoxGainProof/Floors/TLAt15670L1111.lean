import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15670L1111
namespace BoxTrial.TLAt15670L1111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15670L1111` (staged quad 715343883e-15) -/
def floorAt : ℚ := 71/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15670L1111.target floorAt :=
  taylorMarginAt BoxTrial.P15670L1111b.valid BoxTrial.P15670L1111c.valid (s := BoxTrial.TL15670L1111.sc) (by decide +kernel)
end BoxTrial.TLAt15670L1111
