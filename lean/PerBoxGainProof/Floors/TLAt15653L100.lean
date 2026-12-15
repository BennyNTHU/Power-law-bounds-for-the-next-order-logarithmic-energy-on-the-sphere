import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15653L100
namespace BoxTrial.TLAt15653L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15653L100` (staged quad 77602136e-15) -/
def floorAt : ℚ := 77/1000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15653L100.target floorAt :=
  taylorMarginAt BoxTrial.P15653L100b.valid BoxTrial.P15653L100c.valid (s := BoxTrial.TL15653L100.sc) (by decide +kernel)
end BoxTrial.TLAt15653L100
