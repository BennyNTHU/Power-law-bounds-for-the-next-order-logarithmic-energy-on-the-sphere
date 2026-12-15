import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15609L010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15609L010b
namespace BoxTrial.TL15609L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(302015267586903/562949953421312),(1209548966635377/2251799813685248),0,(4998995586381251/576460752303423488),(4530339750158009/9007199254740992),(288028066012201/562949953421312)⟩ : Box) 1 (4998995586381251/1152921504606846976) false) 2 (1142348600794153/2251799813685248) true) 0 (2417610036982989/4503599627370496) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15609L010c.jet BoxTrial.P15609L010b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15609L010b.valid BoxTrial.P15609L010c.valid pass
end BoxTrial.TL15609L010
