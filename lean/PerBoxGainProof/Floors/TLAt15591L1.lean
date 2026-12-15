import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15591L1
namespace BoxTrial.TLAt15591L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15591L1` (staged quad 7779309713e-15) -/
def floorAt : ℚ := 77/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL15591L1.target floorAt :=
  taylorMarginAt BoxTrial.P15591L1b.valid BoxTrial.P15591L1c.valid (s := BoxTrial.TL15591L1.sc) (by decide +kernel)
end BoxTrial.TLAt15591L1
