import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11478L111
namespace BoxTrial.TLAt11478L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11478L111` (staged quad 3249828949e-15) -/
def floorAt : ℚ := 1/312500
theorem marginAt : BoxMarginAt BoxTrial.TL11478L111.target floorAt :=
  taylorMarginAt BoxTrial.P11478L111b.valid BoxTrial.P11478L111c.valid (s := BoxTrial.TL11478L111.sc) (by decide +kernel)
end BoxTrial.TLAt11478L111
