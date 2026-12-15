import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11461L101
namespace BoxTrial.TLAt11461L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11461L101` (staged quad 7469240709e-15) -/
def floorAt : ℚ := 37/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL11461L101.target floorAt :=
  taylorMarginAt BoxTrial.P11461L101b.valid BoxTrial.P11461L101c.valid (s := BoxTrial.TL11461L101.sc) (by decide +kernel)
end BoxTrial.TLAt11461L101
