import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11490L10
namespace BoxTrial.TLAt11490L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11490L10` (staged quad 1967618627e-15) -/
def floorAt : ℚ := 19/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11490L10.target floorAt :=
  taylorMarginAt BoxTrial.P11490L10b.valid BoxTrial.P11490L10c.valid (s := BoxTrial.TL11490L10.sc) (by decide +kernel)
end BoxTrial.TLAt11490L10
