import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL15660L0010
namespace BoxTrial.TLAt15660L0010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL15660L0010` (staged quad 118719712e-15) -/
def floorAt : ℚ := 11/100000000
theorem marginAt : BoxMarginAt BoxTrial.TL15660L0010.target floorAt :=
  taylorMarginAt BoxTrial.P15660L0010b.valid BoxTrial.P15660L0010c.valid (s := BoxTrial.TL15660L0010.sc) (by decide +kernel)
end BoxTrial.TLAt15660L0010
