import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11354L1
namespace BoxTrial.TLAt11354L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11354L1` (staged quad 10906734532e-15) -/
def floorAt : ℚ := 1/100000
theorem marginAt : BoxMarginAt BoxTrial.TL11354L1.target floorAt :=
  taylorMarginAt BoxTrial.P11354L1b.valid BoxTrial.P11354L1c.valid (s := BoxTrial.TL11354L1.sc) (by decide +kernel)
end BoxTrial.TLAt11354L1
