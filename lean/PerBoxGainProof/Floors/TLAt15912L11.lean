import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15912L11
namespace BoxTrial.TLAt15912L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15912L11` (staged quad 343681650e-15) -/
def floorAt : ℚ := 17/50000000
theorem marginAt : BoxMarginAt BoxTrial.TL15912L11.target floorAt :=
  taylorMarginAt BoxTrial.P15912L11b.valid BoxTrial.P15912L11c.valid (s := BoxTrial.TL15912L11.sc) (by decide +kernel)
end BoxTrial.TLAt15912L11
