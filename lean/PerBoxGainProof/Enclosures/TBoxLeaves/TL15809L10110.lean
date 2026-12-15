import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15809L10110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15809L10110b
namespace BoxTrial.TL15809L10110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (cutBox (⟨(302015267586903/562949953421312),(2417610036982989/4503599627370496),0,(4998995586381251/1152921504606846976),(2362806507625513/4503599627370496),(2382333834134815/4503599627370496)⟩ : Box) 0 (4833732177678213/9007199254740992) true) 1 (4998995586381251/2305843009213693952) false) 2 (4735376678505677/9007199254740992) true) 2 (593142542720041/1125899906842624) true) 2 (4754904005014979/9007199254740992) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15809L10110c.jet BoxTrial.P15809L10110b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15809L10110b.valid BoxTrial.P15809L10110c.valid pass
end BoxTrial.TL15809L10110
