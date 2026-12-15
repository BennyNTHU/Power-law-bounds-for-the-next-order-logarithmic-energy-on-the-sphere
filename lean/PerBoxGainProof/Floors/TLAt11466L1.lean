import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11466L1
namespace BoxTrial.TLAt11466L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11466L1` (staged quad 14608891291e-15) -/
def floorAt : ℚ := 7/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11466L1.target floorAt :=
  taylorMarginAt BoxTrial.P11466L1b.valid BoxTrial.P11466L1c.valid (s := BoxTrial.TL11466L1.sc) (by decide +kernel)
end BoxTrial.TLAt11466L1
