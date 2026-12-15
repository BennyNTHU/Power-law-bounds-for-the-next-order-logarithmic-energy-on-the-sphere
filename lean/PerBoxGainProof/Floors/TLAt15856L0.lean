import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15856L0
namespace BoxTrial.TLAt15856L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15856L0` (staged quad 927369e-15) -/
def floorAt : ℚ := 23/25000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15856L0.target floorAt :=
  taylorMarginAt BoxTrial.P15856L0b.valid BoxTrial.P15856L0c.valid (s := BoxTrial.TL15856L0.sc) (by decide +kernel)
end BoxTrial.TLAt15856L0
