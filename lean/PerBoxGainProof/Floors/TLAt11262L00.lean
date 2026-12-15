import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11262L00
namespace BoxTrial.TLAt11262L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11262L00` (staged quad 42162854192e-15) -/
def floorAt : ℚ := 21/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11262L00.target floorAt :=
  taylorMarginAt BoxTrial.P11262L00b.valid BoxTrial.P11262L00c.valid (s := BoxTrial.TL11262L00.sc) (by decide +kernel)
end BoxTrial.TLAt11262L00
