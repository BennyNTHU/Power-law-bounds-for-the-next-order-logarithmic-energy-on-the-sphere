import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11485L10
namespace BoxTrial.TLAt11485L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11485L10` (staged quad 2419349153e-15) -/
def floorAt : ℚ := 3/1250000
theorem marginAt : BoxMarginAt BoxTrial.TL11485L10.target floorAt :=
  taylorMarginAt BoxTrial.P11485L10b.valid BoxTrial.P11485L10c.valid (s := BoxTrial.TL11485L10.sc) (by decide +kernel)
end BoxTrial.TLAt11485L10
