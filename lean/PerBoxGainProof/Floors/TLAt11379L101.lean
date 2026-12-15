import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11379L101
namespace BoxTrial.TLAt11379L101
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11379L101` (staged quad 1358390871e-15) -/
def floorAt : ℚ := 13/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11379L101.target floorAt :=
  taylorMarginAt BoxTrial.P11379L101b.valid BoxTrial.P11379L101c.valid (s := BoxTrial.TL11379L101.sc) (by decide +kernel)
end BoxTrial.TLAt11379L101
