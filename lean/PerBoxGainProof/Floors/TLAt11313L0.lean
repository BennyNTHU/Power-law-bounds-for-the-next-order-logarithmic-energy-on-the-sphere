import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11313L0
namespace BoxTrial.TLAt11313L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11313L0` (staged quad 33190958486e-15) -/
def floorAt : ℚ := 33/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11313L0.target floorAt :=
  taylorMarginAt BoxTrial.P11313L0b.valid BoxTrial.P11313L0c.valid (s := BoxTrial.TL11313L0.sc) (by decide +kernel)
end BoxTrial.TLAt11313L0
