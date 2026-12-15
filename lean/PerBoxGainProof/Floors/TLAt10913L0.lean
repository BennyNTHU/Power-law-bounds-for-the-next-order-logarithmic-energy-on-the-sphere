import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL10913L0
namespace BoxTrial.TLAt10913L0
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL10913L0` (staged quad 91490203468e-15) -/
def floorAt : ℚ := 91/1000000
theorem marginAt : BoxMarginAt BoxTrial.TL10913L0.target floorAt :=
  taylorMarginAt BoxTrial.P10913L0b.valid BoxTrial.P10913L0c.valid (s := BoxTrial.TL10913L0.sc) (by decide +kernel)
end BoxTrial.TLAt10913L0
