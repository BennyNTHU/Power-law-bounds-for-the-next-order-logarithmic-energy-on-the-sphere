import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11454L10
namespace BoxTrial.TLAt11454L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11454L10` (staged quad 8207324106e-15) -/
def floorAt : ℚ := 41/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL11454L10.target floorAt :=
  taylorMarginAt BoxTrial.P11454L10b.valid BoxTrial.P11454L10c.valid (s := BoxTrial.TL11454L10.sc) (by decide +kernel)
end BoxTrial.TLAt11454L10
