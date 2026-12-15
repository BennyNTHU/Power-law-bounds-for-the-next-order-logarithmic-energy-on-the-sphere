import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11310L11
namespace BoxTrial.TLAt11310L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11310L11` (staged quad 20406146034e-15) -/
def floorAt : ℚ := 1/50000
theorem marginAt : BoxMarginAt BoxTrial.TL11310L11.target floorAt :=
  taylorMarginAt BoxTrial.P11310L11b.valid BoxTrial.P11310L11c.valid (s := BoxTrial.TL11310L11.sc) (by decide +kernel)
end BoxTrial.TLAt11310L11
