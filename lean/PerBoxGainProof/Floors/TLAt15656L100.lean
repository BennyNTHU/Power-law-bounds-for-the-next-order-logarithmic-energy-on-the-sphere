import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15656L100
namespace BoxTrial.TLAt15656L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15656L100` (staged quad 239840462e-15) -/
def floorAt : ℚ := 23/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15656L100.target floorAt :=
  taylorMarginAt BoxTrial.P15656L100b.valid BoxTrial.P15656L100c.valid (s := BoxTrial.TL15656L100.sc) (by decide +kernel)
end BoxTrial.TLAt15656L100
