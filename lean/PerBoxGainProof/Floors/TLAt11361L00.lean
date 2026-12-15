import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11361L00
namespace BoxTrial.TLAt11361L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11361L00` (staged quad 18889529538e-15) -/
def floorAt : ℚ := 9/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11361L00.target floorAt :=
  taylorMarginAt BoxTrial.P11361L00b.valid BoxTrial.P11361L00c.valid (s := BoxTrial.TL11361L00.sc) (by decide +kernel)
end BoxTrial.TLAt11361L00
