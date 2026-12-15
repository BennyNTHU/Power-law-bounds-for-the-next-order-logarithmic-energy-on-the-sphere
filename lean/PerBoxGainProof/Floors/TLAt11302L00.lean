import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11302L00
namespace BoxTrial.TLAt11302L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11302L00` (staged quad 57090442799e-15) -/
def floorAt : ℚ := 57/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL11302L00.target floorAt :=
  taylorMarginAt BoxTrial.P11302L00b.valid BoxTrial.P11302L00c.valid (s := BoxTrial.TL11302L00.sc) (by decide +kernel)
end BoxTrial.TLAt11302L00
