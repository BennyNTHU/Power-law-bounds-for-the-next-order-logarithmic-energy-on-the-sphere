import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL10912L1
namespace BoxTrial.TLAt10912L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL10912L1` (staged quad 80361585969e-15) -/
def floorAt : ℚ := 1/12500
theorem marginAt : BoxMarginAt BoxTrial.TL10912L1.target floorAt :=
  taylorMarginAt BoxTrial.P10912L1b.valid BoxTrial.P10912L1c.valid (s := BoxTrial.TL10912L1.sc) (by decide +kernel)
end BoxTrial.TLAt10912L1
