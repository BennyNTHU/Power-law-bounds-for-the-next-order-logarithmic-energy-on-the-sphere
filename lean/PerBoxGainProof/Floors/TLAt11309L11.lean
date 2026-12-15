import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11309L11
namespace BoxTrial.TLAt11309L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11309L11` (staged quad 30671860399e-15) -/
def floorAt : ℚ := 3/100000
theorem marginAt : BoxMarginAt BoxTrial.TL11309L11.target floorAt :=
  taylorMarginAt BoxTrial.P11309L11b.valid BoxTrial.P11309L11c.valid (s := BoxTrial.TL11309L11.sc) (by decide +kernel)
end BoxTrial.TLAt11309L11
