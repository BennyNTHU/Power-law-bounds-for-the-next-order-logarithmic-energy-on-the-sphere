import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15936L1
namespace BoxTrial.TLAt15936L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15936L1` (staged quad 10889477324e-15) -/
def floorAt : ℚ := 1/100000
theorem marginAt : BoxMarginAt BoxTrial.TL15936L1.target floorAt :=
  taylorMarginAt BoxTrial.P15936L1b.valid BoxTrial.P15936L1c.valid (s := BoxTrial.TL15936L1.sc) (by decide +kernel)
end BoxTrial.TLAt15936L1
