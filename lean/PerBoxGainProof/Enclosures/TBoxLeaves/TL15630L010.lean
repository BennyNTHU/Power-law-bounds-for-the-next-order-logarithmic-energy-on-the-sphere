import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15630L010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15630L010b
namespace BoxTrial.TL15630L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(302015267586903/562949953421312),(1209548966635377/2251799813685248),(4998995586381251/576460752303423488),(1874623344892969/144115188075855872),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 0 (2417610036982989/4503599627370496) false) 2 (1161875927303455/2251799813685248) true) 1 (1562186120744141/144115188075855872) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15630L010c.jet BoxTrial.P15630L010b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15630L010b.valid BoxTrial.P15630L010c.valid pass
end BoxTrial.TL15630L010
