import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15735L011
namespace BoxTrial.TLAt15735L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15735L011` (staged quad 7487813324e-15) -/
def floorAt : ℚ := 37/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15735L011.target floorAt :=
  taylorMarginAt BoxTrial.P15735L011b.valid BoxTrial.P15735L011c.valid (s := BoxTrial.TL15735L011.sc) (by decide +kernel)
end BoxTrial.TLAt15735L011
