import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11385L11
namespace BoxTrial.TLAt11385L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11385L11` (staged quad 6602135830e-15) -/
def floorAt : ℚ := 33/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL11385L11.target floorAt :=
  taylorMarginAt BoxTrial.P11385L11b.valid BoxTrial.P11385L11c.valid (s := BoxTrial.TL11385L11.sc) (by decide +kernel)
end BoxTrial.TLAt11385L11
