import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11298L11
namespace BoxTrial.TLAt11298L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11298L11` (staged quad 45625258472e-15) -/
def floorAt : ℚ := 9/200000
theorem marginAt : BoxMarginAt BoxTrial.TL11298L11.target floorAt :=
  taylorMarginAt BoxTrial.P11298L11b.valid BoxTrial.P11298L11c.valid (s := BoxTrial.TL11298L11.sc) (by decide +kernel)
end BoxTrial.TLAt11298L11
