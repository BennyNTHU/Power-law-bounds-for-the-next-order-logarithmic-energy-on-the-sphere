import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15897L000
namespace BoxTrial.TLAt15897L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15897L000` (staged quad 47672248e-15) -/
def floorAt : ℚ := 47/1000000000
theorem marginAt : BoxMarginAt BoxTrial.TL15897L000.target floorAt :=
  taylorMarginAt BoxTrial.P15897L000b.valid BoxTrial.P15897L000c.valid (s := BoxTrial.TL15897L000.sc) (by decide +kernel)
end BoxTrial.TLAt15897L000
