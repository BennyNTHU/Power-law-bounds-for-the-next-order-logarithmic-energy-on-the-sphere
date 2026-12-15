import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15954L0
namespace BoxTrial.TLAt15954L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15954L0` (staged quad 10146319404e-15) -/
def floorAt : ℚ := 1/100000
theorem marginAt : BoxMarginAt BoxTrial.TL15954L0.target floorAt :=
  taylorMarginAt BoxTrial.P15954L0b.valid BoxTrial.P15954L0c.valid (s := BoxTrial.TL15954L0.sc) (by decide +kernel)
end BoxTrial.TLAt15954L0
