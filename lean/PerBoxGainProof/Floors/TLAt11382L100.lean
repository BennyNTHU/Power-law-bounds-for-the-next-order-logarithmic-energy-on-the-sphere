import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11382L100
namespace BoxTrial.TLAt11382L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11382L100` (staged quad 2382006589e-15) -/
def floorAt : ℚ := 23/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11382L100.target floorAt :=
  taylorMarginAt BoxTrial.P11382L100b.valid BoxTrial.P11382L100c.valid (s := BoxTrial.TL11382L100.sc) (by decide +kernel)
end BoxTrial.TLAt11382L100
