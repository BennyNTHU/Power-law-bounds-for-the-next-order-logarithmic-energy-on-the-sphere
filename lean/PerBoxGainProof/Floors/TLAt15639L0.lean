import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15639L0
namespace BoxTrial.TLAt15639L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15639L0` (staged quad 1326360951e-15) -/
def floorAt : ℚ := 13/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15639L0.target floorAt :=
  taylorMarginAt BoxTrial.P15639L0b.valid BoxTrial.P15639L0c.valid (s := BoxTrial.TL15639L0.sc) (by decide +kernel)
end BoxTrial.TLAt15639L0
