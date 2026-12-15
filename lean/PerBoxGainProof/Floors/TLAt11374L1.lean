import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11374L1
namespace BoxTrial.TLAt11374L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11374L1` (staged quad 7287105609e-15) -/
def floorAt : ℚ := 9/1250000
theorem marginAt : BoxMarginAt BoxTrial.TL11374L1.target floorAt :=
  taylorMarginAt BoxTrial.P11374L1b.valid BoxTrial.P11374L1c.valid (s := BoxTrial.TL11374L1.sc) (by decide +kernel)
end BoxTrial.TLAt11374L1
