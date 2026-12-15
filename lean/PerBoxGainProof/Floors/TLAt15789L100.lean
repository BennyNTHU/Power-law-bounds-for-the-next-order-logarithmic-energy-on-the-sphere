import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15789L100
namespace BoxTrial.TLAt15789L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15789L100` (staged quad 485838097e-15) -/
def floorAt : ℚ := 3/6250000
theorem marginAt : BoxMarginAt BoxTrial.TL15789L100.target floorAt :=
  taylorMarginAt BoxTrial.P15789L100b.valid BoxTrial.P15789L100c.valid (s := BoxTrial.TL15789L100.sc) (by decide +kernel)
end BoxTrial.TLAt15789L100
