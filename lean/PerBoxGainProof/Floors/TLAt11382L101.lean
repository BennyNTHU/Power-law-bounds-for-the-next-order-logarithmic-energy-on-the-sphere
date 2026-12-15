import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11382L101
namespace BoxTrial.TLAt11382L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11382L101` (staged quad 1877300342e-15) -/
def floorAt : ℚ := 9/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL11382L101.target floorAt :=
  taylorMarginAt BoxTrial.P11382L101b.valid BoxTrial.P11382L101c.valid (s := BoxTrial.TL11382L101.sc) (by decide +kernel)
end BoxTrial.TLAt11382L101
