import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15787L01c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15787L01b
namespace BoxTrial.TL15787L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(4826292696239387/9007199254740992),(302015267586903/562949953421312),0,(4998995586381251/1152921504606846976),(2362806507625513/4503599627370496),(2382333834134815/4503599627370496)⟩ : Box) 0 (2414634244407459/4503599627370496) false) 2 (593142542720041/1125899906842624) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15787L01c.jet BoxTrial.P15787L01b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15787L01b.valid BoxTrial.P15787L01c.valid pass
end BoxTrial.TL15787L01
