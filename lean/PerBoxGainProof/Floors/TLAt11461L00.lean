import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11461L00
namespace BoxTrial.TLAt11461L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11461L00` (staged quad 9671871967e-15) -/
def floorAt : ℚ := 3/312500
theorem marginAt : BoxMarginAt BoxTrial.TL11461L00.target floorAt :=
  taylorMarginAt BoxTrial.P11461L00b.valid BoxTrial.P11461L00c.valid (s := BoxTrial.TL11461L00.sc) (by decide +kernel)
end BoxTrial.TLAt11461L00
