import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15746L0110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15746L0110b
namespace BoxTrial.TL15746L0110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (⟨(2425049518421815/4503599627370496),(4856050621994691/9007199254740992),(4998995586381251/1152921504606846976),(4998995586381251/576460752303423488),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 0 (606634353677395/1125899906842624) false) 2 (2313988191352259/4503599627370496) true) 2 (1161875927303455/2251799813685248) true) 1 (1874623344892969/288230376151711744) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15746L0110c.jet BoxTrial.P15746L0110b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15746L0110b.valid BoxTrial.P15746L0110c.valid pass
end BoxTrial.TL15746L0110
