import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15627L0
namespace BoxTrial.TLAt15627L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15627L0` (staged quad 1426084173e-15) -/
def floorAt : ℚ := 7/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15627L0.target floorAt :=
  taylorMarginAt BoxTrial.P15627L0b.valid BoxTrial.P15627L0c.valid (s := BoxTrial.TL15627L0.sc) (by decide +kernel)
end BoxTrial.TLAt15627L0
