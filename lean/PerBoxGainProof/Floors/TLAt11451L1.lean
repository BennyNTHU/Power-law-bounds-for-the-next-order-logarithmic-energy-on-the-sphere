import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11451L1
namespace BoxTrial.TLAt11451L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11451L1` (staged quad 12994253846e-15) -/
def floorAt : ℚ := 3/250000
theorem marginAt : BoxMarginAt BoxTrial.TL11451L1.target floorAt :=
  taylorMarginAt BoxTrial.P11451L1b.valid BoxTrial.P11451L1c.valid (s := BoxTrial.TL11451L1.sc) (by decide +kernel)
end BoxTrial.TLAt11451L1
