import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15905L00111
namespace BoxTrial.TLAt15905L00111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15905L00111` (staged quad 38905193e-15) -/
def floorAt : ℚ := 19/500000000
theorem marginAt : BoxMarginAt BoxTrial.TL15905L00111.target floorAt :=
  taylorMarginAt BoxTrial.P15905L00111b.valid BoxTrial.P15905L00111c.valid (s := BoxTrial.TL15905L00111.sc) (by decide +kernel)
end BoxTrial.TLAt15905L00111
