import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11301L00
namespace BoxTrial.TLAt11301L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11301L00` (staged quad 64186272837e-15) -/
def floorAt : ℚ := 1/15625
theorem marginAt : BoxMarginAt BoxTrial.TL11301L00.target floorAt :=
  taylorMarginAt BoxTrial.P11301L00b.valid BoxTrial.P11301L00c.valid (s := BoxTrial.TL11301L00.sc) (by decide +kernel)
end BoxTrial.TLAt11301L00
