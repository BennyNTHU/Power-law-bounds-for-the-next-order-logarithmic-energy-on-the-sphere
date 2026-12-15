import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11371L1
namespace BoxTrial.TLAt11371L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11371L1` (staged quad 7022819363e-15) -/
def floorAt : ℚ := 7/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11371L1.target floorAt :=
  taylorMarginAt BoxTrial.P11371L1b.valid BoxTrial.P11371L1c.valid (s := BoxTrial.TL11371L1.sc) (by decide +kernel)
end BoxTrial.TLAt11371L1
