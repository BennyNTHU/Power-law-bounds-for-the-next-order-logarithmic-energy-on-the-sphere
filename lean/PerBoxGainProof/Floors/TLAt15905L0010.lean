import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15905L0010
namespace BoxTrial.TLAt15905L0010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15905L0010` (staged quad 40782539e-15) -/
def floorAt : ℚ := 1/25000000
theorem marginAt : BoxMarginAt BoxTrial.TL15905L0010.target floorAt :=
  taylorMarginAt BoxTrial.P15905L0010b.valid BoxTrial.P15905L0010c.valid (s := BoxTrial.TL15905L0010.sc) (by decide +kernel)
end BoxTrial.TLAt15905L0010
