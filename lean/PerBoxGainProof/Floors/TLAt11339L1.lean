import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11339L1
namespace BoxTrial.TLAt11339L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11339L1` (staged quad 9920845511e-15) -/
def floorAt : ℚ := 99/10000000
theorem marginAt : BoxMarginAt BoxTrial.TL11339L1.target floorAt :=
  taylorMarginAt BoxTrial.P11339L1b.valid BoxTrial.P11339L1c.valid (s := BoxTrial.TL11339L1.sc) (by decide +kernel)
end BoxTrial.TLAt11339L1
