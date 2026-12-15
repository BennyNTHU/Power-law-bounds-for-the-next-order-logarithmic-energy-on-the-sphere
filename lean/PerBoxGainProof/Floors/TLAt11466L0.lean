import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11466L0
namespace BoxTrial.TLAt11466L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11466L0` (staged quad 16774908899e-15) -/
def floorAt : ℚ := 1/62500
theorem marginAt : BoxMarginAt BoxTrial.TL11466L0.target floorAt :=
  taylorMarginAt BoxTrial.P11466L0b.valid BoxTrial.P11466L0c.valid (s := BoxTrial.TL11466L0.sc) (by decide +kernel)
end BoxTrial.TLAt11466L0
