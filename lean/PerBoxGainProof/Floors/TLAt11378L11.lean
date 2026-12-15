import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11378L11
namespace BoxTrial.TLAt11378L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11378L11` (staged quad 2990903060e-15) -/
def floorAt : ℚ := 29/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11378L11.target floorAt :=
  taylorMarginAt BoxTrial.P11378L11b.valid BoxTrial.P11378L11c.valid (s := BoxTrial.TL11378L11.sc) (by decide +kernel)
end BoxTrial.TLAt11378L11
