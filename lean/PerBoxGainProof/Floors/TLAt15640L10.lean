import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15640L10
namespace BoxTrial.TLAt15640L10
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15640L10` (staged quad 819916678e-15) -/
def floorAt : ℚ := 81/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15640L10.target floorAt :=
  taylorMarginAt BoxTrial.P15640L10b.valid BoxTrial.P15640L10c.valid (s := BoxTrial.TL15640L10.sc) (by decide +kernel)
end BoxTrial.TLAt15640L10
