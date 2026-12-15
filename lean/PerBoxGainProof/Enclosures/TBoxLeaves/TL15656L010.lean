import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15656L010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15656L010b
namespace BoxTrial.TL15656L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(4844147451692569/9007199254740992),(4998995586381251/1152921504606846976),(4998995586381251/576460752303423488),(1161875927303455/2251799813685248),(4686558362232423/9007199254740992)⟩ : Box) 0 (2420585829558519/4503599627370496) false) 1 (1874623344892969/288230376151711744) true) 2 (2333515517861561/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15656L010c.jet BoxTrial.P15656L010b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15656L010b.valid BoxTrial.P15656L010c.valid pass
end BoxTrial.TL15656L010
