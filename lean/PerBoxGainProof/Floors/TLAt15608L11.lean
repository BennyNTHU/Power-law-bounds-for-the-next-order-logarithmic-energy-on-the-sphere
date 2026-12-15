import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15608L11
namespace BoxTrial.TLAt15608L11
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15608L11` (staged quad 1879303757e-15) -/
def floorAt : ℚ := 9/5000000
theorem marginAt : BoxMarginAt BoxTrial.TL15608L11.target floorAt :=
  taylorMarginAt BoxTrial.P15608L11b.valid BoxTrial.P15608L11c.valid (s := BoxTrial.TL15608L11.sc) (by decide +kernel)
end BoxTrial.TLAt15608L11
