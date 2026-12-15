import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11366L1
namespace BoxTrial.TLAt11366L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11366L1` (staged quad 10848361681e-15) -/
def floorAt : ℚ := 1/100000
theorem marginAt : BoxMarginAt BoxTrial.TL11366L1.target floorAt :=
  taylorMarginAt BoxTrial.P11366L1b.valid BoxTrial.P11366L1c.valid (s := BoxTrial.TL11366L1.sc) (by decide +kernel)
end BoxTrial.TLAt11366L1
