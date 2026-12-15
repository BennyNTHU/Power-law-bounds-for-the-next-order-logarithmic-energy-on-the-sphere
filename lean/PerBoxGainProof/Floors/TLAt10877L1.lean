import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL10877L1
namespace BoxTrial.TLAt10877L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL10877L1` (staged quad 143468010482e-15) -/
def floorAt : ℚ := 7/50000
theorem marginAt : BoxMarginAt BoxTrial.TL10877L1.target floorAt :=
  taylorMarginAt BoxTrial.P10877L1b.valid BoxTrial.P10877L1c.valid (s := BoxTrial.TL10877L1.sc) (by decide +kernel)
end BoxTrial.TLAt10877L1
