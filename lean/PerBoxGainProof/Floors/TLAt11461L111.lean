import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11461L111
namespace BoxTrial.TLAt11461L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11461L111` (staged quad 7505891532e-15) -/
def floorAt : ℚ := 3/400000
theorem marginAt : BoxMarginAt BoxTrial.TL11461L111.target floorAt :=
  taylorMarginAt BoxTrial.P11461L111b.valid BoxTrial.P11461L111c.valid (s := BoxTrial.TL11461L111.sc) (by decide +kernel)
end BoxTrial.TLAt11461L111
