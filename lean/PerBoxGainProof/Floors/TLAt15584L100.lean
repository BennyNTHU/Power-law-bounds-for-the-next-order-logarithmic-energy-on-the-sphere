import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15584L100
namespace BoxTrial.TLAt15584L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15584L100` (staged quad 3189864805e-15) -/
def floorAt : ℚ := 31/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15584L100.target floorAt :=
  taylorMarginAt BoxTrial.P15584L100b.valid BoxTrial.P15584L100c.valid (s := BoxTrial.TL15584L100.sc) (by decide +kernel)
end BoxTrial.TLAt15584L100
