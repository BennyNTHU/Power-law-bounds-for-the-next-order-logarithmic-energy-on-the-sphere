import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11477L01
namespace BoxTrial.TLAt11477L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11477L01` (staged quad 5479395041e-15) -/
def floorAt : ℚ := 27/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL11477L01.target floorAt :=
  taylorMarginAt BoxTrial.P11477L01b.valid BoxTrial.P11477L01c.valid (s := BoxTrial.TL11477L01.sc) (by decide +kernel)
end BoxTrial.TLAt11477L01
