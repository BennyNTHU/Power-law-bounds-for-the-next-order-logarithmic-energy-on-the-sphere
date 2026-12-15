import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15666L10
namespace BoxTrial.TLAt15666L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15666L10` (staged quad 2374939382e-15) -/
def floorAt : ℚ := 23/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15666L10.target floorAt :=
  taylorMarginAt BoxTrial.P15666L10b.valid BoxTrial.P15666L10c.valid (s := BoxTrial.TL15666L10.sc) (by decide +kernel)
end BoxTrial.TLAt15666L10
