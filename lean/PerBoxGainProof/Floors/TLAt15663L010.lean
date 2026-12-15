import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15663L010
namespace BoxTrial.TLAt15663L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15663L010` (staged quad 428919370e-15) -/
def floorAt : ℚ := 21/50000000
theorem marginAt : BoxMarginAt BoxTrial.TL15663L010.target floorAt :=
  taylorMarginAt BoxTrial.P15663L010b.valid BoxTrial.P15663L010c.valid (s := BoxTrial.TL15663L010.sc) (by decide +kernel)
end BoxTrial.TLAt15663L010
