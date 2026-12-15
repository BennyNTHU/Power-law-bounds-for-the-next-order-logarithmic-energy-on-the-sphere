import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11336L00
namespace BoxTrial.TLAt11336L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11336L00` (staged quad 21971194041e-15) -/
def floorAt : ℚ := 21/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11336L00.target floorAt :=
  taylorMarginAt BoxTrial.P11336L00b.valid BoxTrial.P11336L00c.valid (s := BoxTrial.TL11336L00.sc) (by decide +kernel)
end BoxTrial.TLAt11336L00
