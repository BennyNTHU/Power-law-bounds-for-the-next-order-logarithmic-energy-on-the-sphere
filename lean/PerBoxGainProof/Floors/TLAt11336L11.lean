import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11336L11
namespace BoxTrial.TLAt11336L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11336L11` (staged quad 18141798186e-15) -/
def floorAt : ℚ := 9/500000
theorem marginAt : BoxMarginAt BoxTrial.TL11336L11.target floorAt :=
  taylorMarginAt BoxTrial.P11336L11b.valid BoxTrial.P11336L11c.valid (s := BoxTrial.TL11336L11.sc) (by decide +kernel)
end BoxTrial.TLAt11336L11
