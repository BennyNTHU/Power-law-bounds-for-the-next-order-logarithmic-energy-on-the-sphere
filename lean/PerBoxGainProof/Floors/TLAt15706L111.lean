import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15706L111
namespace BoxTrial.TLAt15706L111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15706L111` (staged quad 2471303513e-15) -/
def floorAt : ℚ := 3/1250000
theorem marginAt : BoxMarginAt BoxTrial.TL15706L111.target floorAt :=
  taylorMarginAt BoxTrial.P15706L111b.valid BoxTrial.P15706L111c.valid (s := BoxTrial.TL15706L111.sc) (by decide +kernel)
end BoxTrial.TLAt15706L111
