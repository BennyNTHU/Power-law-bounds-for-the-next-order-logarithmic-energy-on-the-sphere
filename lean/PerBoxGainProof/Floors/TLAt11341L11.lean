import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11341L11
namespace BoxTrial.TLAt11341L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11341L11` (staged quad 23369734682e-15) -/
def floorAt : ℚ := 23/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11341L11.target floorAt :=
  taylorMarginAt BoxTrial.P11341L11b.valid BoxTrial.P11341L11c.valid (s := BoxTrial.TL11341L11.sc) (by decide +kernel)
end BoxTrial.TLAt11341L11
