import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15650L0
namespace BoxTrial.TLAt15650L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15650L0` (staged quad 146886619e-15) -/
def floorAt : ℚ := 7/50000000
theorem marginAt : BoxMarginAt BoxTrial.TL15650L0.target floorAt :=
  taylorMarginAt BoxTrial.P15650L0b.valid BoxTrial.P15650L0c.valid (s := BoxTrial.TL15650L0.sc) (by decide +kernel)
end BoxTrial.TLAt15650L0
