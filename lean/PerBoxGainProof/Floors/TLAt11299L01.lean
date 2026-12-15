import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.TBoxLeaves.TL11299L01
namespace BoxTrial.TLAt11299L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
/-- per-box floor re-derived from the kernel-checked packets of `TL11299L01` (staged quad 56028675348e-15) -/
def floorAt : ℚ := 7/125000
theorem marginAt : BoxMarginAt BoxTrial.TL11299L01.target floorAt :=
  taylorMarginAt BoxTrial.P11299L01b.valid BoxTrial.P11299L01c.valid (s := BoxTrial.TL11299L01.sc) (by decide +kernel)
end BoxTrial.TLAt11299L01
