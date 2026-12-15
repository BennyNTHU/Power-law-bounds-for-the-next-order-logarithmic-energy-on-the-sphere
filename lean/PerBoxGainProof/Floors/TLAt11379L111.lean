import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11379L111
namespace BoxTrial.TLAt11379L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11379L111` (staged quad 1478760020e-15) -/
def floorAt : ℚ := 7/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL11379L111.target floorAt :=
  taylorMarginAt BoxTrial.P11379L111b.valid BoxTrial.P11379L111c.valid (s := BoxTrial.TL11379L111.sc) (by decide +kernel)
end BoxTrial.TLAt11379L111
