import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15637L10
namespace BoxTrial.TLAt15637L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15637L10` (staged quad 867301271e-15) -/
def floorAt : ℚ := 43/50000000
theorem marginAt : BoxMarginAt BoxTrial.TL15637L10.target floorAt :=
  taylorMarginAt BoxTrial.P15637L10b.valid BoxTrial.P15637L10c.valid (s := BoxTrial.TL15637L10.sc) (by decide +kernel)
end BoxTrial.TLAt15637L10
