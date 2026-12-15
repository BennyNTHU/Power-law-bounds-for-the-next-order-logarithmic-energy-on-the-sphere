import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11391L10
namespace BoxTrial.TLAt11391L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11391L10` (staged quad 5009930890e-15) -/
def floorAt : ℚ := 1/200000
theorem marginAt : BoxMarginAt BoxTrial.TL11391L10.target floorAt :=
  taylorMarginAt BoxTrial.P11391L10b.valid BoxTrial.P11391L10c.valid (s := BoxTrial.TL11391L10.sc) (by decide +kernel)
end BoxTrial.TLAt11391L10
