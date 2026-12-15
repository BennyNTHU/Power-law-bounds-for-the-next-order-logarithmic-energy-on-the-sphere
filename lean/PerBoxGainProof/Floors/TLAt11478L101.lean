import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11478L101
namespace BoxTrial.TLAt11478L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11478L101` (staged quad 3181281038e-15) -/
def floorAt : ℚ := 31/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11478L101.target floorAt :=
  taylorMarginAt BoxTrial.P11478L101b.valid BoxTrial.P11478L101c.valid (s := BoxTrial.TL11478L101.sc) (by decide +kernel)
end BoxTrial.TLAt11478L101
