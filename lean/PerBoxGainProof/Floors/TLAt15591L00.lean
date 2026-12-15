import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15591L00
namespace BoxTrial.TLAt15591L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15591L00` (staged quad 6472649176e-15) -/
def floorAt : ℚ := 1/156250
theorem marginAt : BoxMarginAt BoxTrial.TL15591L00.target floorAt :=
  taylorMarginAt BoxTrial.P15591L00b.valid BoxTrial.P15591L00c.valid (s := BoxTrial.TL15591L00.sc) (by decide +kernel)
end BoxTrial.TLAt15591L00
