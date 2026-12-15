import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11313L1
namespace BoxTrial.TLAt11313L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11313L1` (staged quad 35853361229e-15) -/
def floorAt : ℚ := 7/200000
theorem marginAt : BoxMarginAt BoxTrial.TL11313L1.target floorAt :=
  taylorMarginAt BoxTrial.P11313L1b.valid BoxTrial.P11313L1c.valid (s := BoxTrial.TL11313L1.sc) (by decide +kernel)
end BoxTrial.TLAt11313L1
