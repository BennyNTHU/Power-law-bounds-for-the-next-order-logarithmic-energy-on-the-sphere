import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11496L11
namespace BoxTrial.TLAt11496L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11496L11` (staged quad 2663363102e-15) -/
def floorAt : ℚ := 13/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL11496L11.target floorAt :=
  taylorMarginAt BoxTrial.P11496L11b.valid BoxTrial.P11496L11c.valid (s := BoxTrial.TL11496L11.sc) (by decide +kernel)
end BoxTrial.TLAt11496L11
