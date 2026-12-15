import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15809L10111
namespace BoxTrial.TLAt15809L10111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15809L10111` (staged quad 124804558e-15) -/
def floorAt : ℚ := 3/25000000
theorem marginAt : BoxMarginAt BoxTrial.TL15809L10111.target floorAt :=
  taylorMarginAt BoxTrial.P15809L10111b.valid BoxTrial.P15809L10111c.valid (s := BoxTrial.TL15809L10111.sc) (by decide +kernel)
end BoxTrial.TLAt15809L10111
