import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11452L0
namespace BoxTrial.TLAt11452L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11452L0` (staged quad 15105661955e-15) -/
def floorAt : ℚ := 3/200000
theorem marginAt : BoxMarginAt BoxTrial.TL11452L0.target floorAt :=
  taylorMarginAt BoxTrial.P11452L0b.valid BoxTrial.P11452L0c.valid (s := BoxTrial.TL11452L0.sc) (by decide +kernel)
end BoxTrial.TLAt11452L0
