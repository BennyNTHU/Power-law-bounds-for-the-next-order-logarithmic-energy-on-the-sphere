import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11385L10
namespace BoxTrial.TLAt11385L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11385L10` (staged quad 8995644318e-15) -/
def floorAt : ℚ := 89/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11385L10.target floorAt :=
  taylorMarginAt BoxTrial.P11385L10b.valid BoxTrial.P11385L10c.valid (s := BoxTrial.TL11385L10.sc) (by decide +kernel)
end BoxTrial.TLAt11385L10
