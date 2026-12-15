import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11307L10
namespace BoxTrial.TLAt11307L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11307L10` (staged quad 24832477040e-15) -/
def floorAt : ℚ := 3/125000
theorem marginAt : BoxMarginAt BoxTrial.TL11307L10.target floorAt :=
  taylorMarginAt BoxTrial.P11307L10b.valid BoxTrial.P11307L10c.valid (s := BoxTrial.TL11307L10.sc) (by decide +kernel)
end BoxTrial.TLAt11307L10
