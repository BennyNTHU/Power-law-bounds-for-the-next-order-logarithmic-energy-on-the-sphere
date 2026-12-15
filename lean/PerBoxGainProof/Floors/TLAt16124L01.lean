import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL16124L01
namespace BoxTrial.TLAt16124L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL16124L01` (staged quad 33302531653e-15) -/
def floorAt : ℚ := 33/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL16124L01.target floorAt :=
  taylorMarginAt BoxTrial.P16124L01b.valid BoxTrial.P16124L01c.valid (s := BoxTrial.TL16124L01.sc) (by decide +kernel)
end BoxTrial.TLAt16124L01
