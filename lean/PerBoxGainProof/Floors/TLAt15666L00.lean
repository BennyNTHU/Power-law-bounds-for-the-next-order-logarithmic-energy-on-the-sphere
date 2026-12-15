import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15666L00
namespace BoxTrial.TLAt15666L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15666L00` (staged quad 1911147100e-15) -/
def floorAt : ℚ := 19/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15666L00.target floorAt :=
  taylorMarginAt BoxTrial.P15666L00b.valid BoxTrial.P15666L00c.valid (s := BoxTrial.TL15666L00.sc) (by decide +kernel)
end BoxTrial.TLAt15666L00
