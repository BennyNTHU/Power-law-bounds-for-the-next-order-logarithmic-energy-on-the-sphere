import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15569L10
namespace BoxTrial.TLAt15569L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15569L10` (staged quad 2889600453e-15) -/
def floorAt : ℚ := 7/2500000
theorem marginAt : BoxMarginAt BoxTrial.TL15569L10.target floorAt :=
  taylorMarginAt BoxTrial.P15569L10b.valid BoxTrial.P15569L10c.valid (s := BoxTrial.TL15569L10.sc) (by decide +kernel)
end BoxTrial.TLAt15569L10
