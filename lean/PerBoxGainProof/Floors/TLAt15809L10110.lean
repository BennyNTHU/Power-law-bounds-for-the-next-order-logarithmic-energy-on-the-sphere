import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15809L10110
namespace BoxTrial.TLAt15809L10110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15809L10110` (staged quad 101181892e-15) -/
def floorAt : ℚ := 1/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15809L10110.target floorAt :=
  taylorMarginAt BoxTrial.P15809L10110b.valid BoxTrial.P15809L10110c.valid (s := BoxTrial.TL15809L10110.sc) (by decide +kernel)
end BoxTrial.TLAt15809L10110
