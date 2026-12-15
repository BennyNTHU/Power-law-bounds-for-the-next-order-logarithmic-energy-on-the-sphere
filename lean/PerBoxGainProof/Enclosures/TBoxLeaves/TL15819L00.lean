import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15819L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15819L00b
namespace BoxTrial.TL15819L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2417610036982989/4503599627370496),(1209548966635377/2251799813685248),(4998995586381251/1152921504606846976),(1874623344892969/288230376151711744),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 0 (4836707970253743/9007199254740992) false) 2 (1176521422185431/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15819L00c.jet BoxTrial.P15819L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15819L00b.valid BoxTrial.P15819L00c.valid pass
end BoxTrial.TL15819L00
