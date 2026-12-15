import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15847L101
namespace BoxTrial.TLAt15847L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15847L101` (staged quad 1180106e-15) -/
def floorAt : ℚ := 11/10000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15847L101.target floorAt :=
  taylorMarginAt BoxTrial.P15847L101b.valid BoxTrial.P15847L101c.valid (s := BoxTrial.TL15847L101.sc) (by decide +kernel)
end BoxTrial.TLAt15847L101
