import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11258L0
namespace BoxTrial.TLAt11258L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11258L0` (staged quad 51684673646e-15) -/
def floorAt : ℚ := 51/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11258L0.target floorAt :=
  taylorMarginAt BoxTrial.P11258L0b.valid BoxTrial.P11258L0c.valid (s := BoxTrial.TL11258L0.sc) (by decide +kernel)
end BoxTrial.TLAt11258L0
