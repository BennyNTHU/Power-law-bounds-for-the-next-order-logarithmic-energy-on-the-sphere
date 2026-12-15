import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11392L10
namespace BoxTrial.TLAt11392L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11392L10` (staged quad 3160006167e-15) -/
def floorAt : ℚ := 31/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11392L10.target floorAt :=
  taylorMarginAt BoxTrial.P11392L10b.valid BoxTrial.P11392L10c.valid (s := BoxTrial.TL11392L10.sc) (by decide +kernel)
end BoxTrial.TLAt11392L10
