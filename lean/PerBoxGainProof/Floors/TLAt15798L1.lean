import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15798L1
namespace BoxTrial.TLAt15798L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15798L1` (staged quad 67335948e-15) -/
def floorAt : ℚ := 67/1000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15798L1.target floorAt :=
  taylorMarginAt BoxTrial.P15798L1b.valid BoxTrial.P15798L1c.valid (s := BoxTrial.TL15798L1.sc) (by decide +kernel)
end BoxTrial.TLAt15798L1
