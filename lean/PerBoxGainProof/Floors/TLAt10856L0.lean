import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL10856L0
namespace BoxTrial.TLAt10856L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL10856L0` (staged quad 182935302967e-15) -/
def floorAt : ℚ := 9/50000
theorem marginAt : BoxMarginAt BoxTrial.TL10856L0.target floorAt :=
  taylorMarginAt BoxTrial.P10856L0b.valid BoxTrial.P10856L0c.valid (s := BoxTrial.TL10856L0.sc) (by decide +kernel)
end BoxTrial.TLAt10856L0
