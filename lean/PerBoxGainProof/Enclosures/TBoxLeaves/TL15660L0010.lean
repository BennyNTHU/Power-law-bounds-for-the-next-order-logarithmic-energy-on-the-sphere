import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15660L0010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15660L0010b
namespace BoxTrial.TL15660L0010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (⟨(4844147451692569/9007199254740992),(2425049518421815/4503599627370496),0,(4998995586381251/1152921504606846976),(1161875927303455/2251799813685248),(4686558362232423/9007199254740992)⟩ : Box) 0 (1211780811067025/2251799813685248) false) 1 (4998995586381251/2305843009213693952) false) 2 (2333515517861561/4503599627370496) true) 0 (2422817673990167/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15660L0010c.jet BoxTrial.P15660L0010b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15660L0010b.valid BoxTrial.P15660L0010c.valid pass
end BoxTrial.TL15660L0010
