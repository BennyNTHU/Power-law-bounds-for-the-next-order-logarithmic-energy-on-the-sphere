import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11298L10
namespace BoxTrial.TLAt11298L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11298L10` (staged quad 45166023341e-15) -/
def floorAt : ℚ := 9/200000
theorem marginAt : BoxMarginAt BoxTrial.TL11298L10.target floorAt :=
  taylorMarginAt BoxTrial.P11298L10b.valid BoxTrial.P11298L10c.valid (s := BoxTrial.TL11298L10.sc) (by decide +kernel)
end BoxTrial.TLAt11298L10
