import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11306L1
namespace BoxTrial.TLAt11306L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11306L1` (staged quad 31608605954e-15) -/
def floorAt : ℚ := 31/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11306L1.target floorAt :=
  taylorMarginAt BoxTrial.P11306L1b.valid BoxTrial.P11306L1c.valid (s := BoxTrial.TL11306L1.sc) (by decide +kernel)
end BoxTrial.TLAt11306L1
