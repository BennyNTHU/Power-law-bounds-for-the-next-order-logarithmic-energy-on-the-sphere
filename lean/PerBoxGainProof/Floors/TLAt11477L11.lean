import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11477L11
namespace BoxTrial.TLAt11477L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11477L11` (staged quad 3510030739e-15) -/
def floorAt : ℚ := 7/2000000
theorem marginAt : BoxMarginAt BoxTrial.TL11477L11.target floorAt :=
  taylorMarginAt BoxTrial.P11477L11b.valid BoxTrial.P11477L11c.valid (s := BoxTrial.TL11477L11.sc) (by decide +kernel)
end BoxTrial.TLAt11477L11
