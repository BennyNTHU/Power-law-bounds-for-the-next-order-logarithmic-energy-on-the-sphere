import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15627L11
namespace BoxTrial.TLAt15627L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15627L11` (staged quad 922289154e-15) -/
def floorAt : ℚ := 23/25000000
theorem marginAt : BoxMarginAt BoxTrial.TL15627L11.target floorAt :=
  taylorMarginAt BoxTrial.P15627L11b.valid BoxTrial.P15627L11c.valid (s := BoxTrial.TL15627L11.sc) (by decide +kernel)
end BoxTrial.TLAt15627L11
