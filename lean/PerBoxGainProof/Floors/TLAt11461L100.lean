import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11461L100
namespace BoxTrial.TLAt11461L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11461L100` (staged quad 7378955575e-15) -/
def floorAt : ℚ := 73/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11461L100.target floorAt :=
  taylorMarginAt BoxTrial.P11461L100b.valid BoxTrial.P11461L100c.valid (s := BoxTrial.TL11461L100.sc) (by decide +kernel)
end BoxTrial.TLAt11461L100
