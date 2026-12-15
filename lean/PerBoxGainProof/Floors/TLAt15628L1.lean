import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15628L1
namespace BoxTrial.TLAt15628L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15628L1` (staged quad 1461265394e-15) -/
def floorAt : ℚ := 7/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15628L1.target floorAt :=
  taylorMarginAt BoxTrial.P15628L1b.valid BoxTrial.P15628L1c.valid (s := BoxTrial.TL15628L1.sc) (by decide +kernel)
end BoxTrial.TLAt15628L1
