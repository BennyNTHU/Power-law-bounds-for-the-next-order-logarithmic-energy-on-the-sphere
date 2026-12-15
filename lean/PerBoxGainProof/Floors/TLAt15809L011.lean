import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15809L011
namespace BoxTrial.TLAt15809L011
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15809L011` (staged quad 199996159e-15) -/
def floorAt : ℚ := 19/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15809L011.target floorAt :=
  taylorMarginAt BoxTrial.P15809L011b.valid BoxTrial.P15809L011c.valid (s := BoxTrial.TL15809L011.sc) (by decide +kernel)
end BoxTrial.TLAt15809L011
