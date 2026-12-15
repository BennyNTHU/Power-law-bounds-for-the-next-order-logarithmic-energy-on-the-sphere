import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15847L100
namespace BoxTrial.TLAt15847L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15847L100` (staged quad 3278014e-15) -/
def floorAt : ℚ := 1/312500000
theorem marginAt : BoxMarginAt BoxTrial.TL15847L100.target floorAt :=
  taylorMarginAt BoxTrial.P15847L100b.valid BoxTrial.P15847L100c.valid (s := BoxTrial.TL15847L100.sc) (by decide +kernel)
end BoxTrial.TLAt15847L100
