import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11372L10
namespace BoxTrial.TLAt11372L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11372L10` (staged quad 4415375201e-15) -/
def floorAt : ℚ := 11/2500000
theorem marginAt : BoxMarginAt BoxTrial.TL11372L10.target floorAt :=
  taylorMarginAt BoxTrial.P11372L10b.valid BoxTrial.P11372L10c.valid (s := BoxTrial.TL11372L10.sc) (by decide +kernel)
end BoxTrial.TLAt11372L10
