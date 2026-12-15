import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15961L11
namespace BoxTrial.TLAt15961L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15961L11` (staged quad 25581809219e-15) -/
def floorAt : ℚ := 1/40000
theorem marginAt : BoxMarginAt BoxTrial.TL15961L11.target floorAt :=
  taylorMarginAt BoxTrial.P15961L11b.valid BoxTrial.P15961L11c.valid (s := BoxTrial.TL15961L11.sc) (by decide +kernel)
end BoxTrial.TLAt15961L11
