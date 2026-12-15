import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15609L11
namespace BoxTrial.TLAt15609L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15609L11` (staged quad 1038608370e-15) -/
def floorAt : ℚ := 1/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL15609L11.target floorAt :=
  taylorMarginAt BoxTrial.P15609L11b.valid BoxTrial.P15609L11c.valid (s := BoxTrial.TL15609L11.sc) (by decide +kernel)
end BoxTrial.TLAt15609L11
