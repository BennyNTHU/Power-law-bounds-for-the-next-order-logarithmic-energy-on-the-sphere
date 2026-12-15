import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11375L0
namespace BoxTrial.TLAt11375L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11375L0` (staged quad 7598352447e-15) -/
def floorAt : ℚ := 3/400000
theorem marginAt : BoxMarginAt BoxTrial.TL11375L0.target floorAt :=
  taylorMarginAt BoxTrial.P11375L0b.valid BoxTrial.P11375L0c.valid (s := BoxTrial.TL11375L0.sc) (by decide +kernel)
end BoxTrial.TLAt11375L0
