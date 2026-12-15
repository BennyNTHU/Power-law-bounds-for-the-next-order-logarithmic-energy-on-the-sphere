import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15735L010
namespace BoxTrial.TLAt15735L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15735L010` (staged quad 6453226154e-15) -/
def floorAt : ℚ := 1/156250
theorem marginAt : BoxMarginAt BoxTrial.TL15735L010.target floorAt :=
  taylorMarginAt BoxTrial.P15735L010b.valid BoxTrial.P15735L010c.valid (s := BoxTrial.TL15735L010.sc) (by decide +kernel)
end BoxTrial.TLAt15735L010
