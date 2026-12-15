import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15570L00c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15570L00b
namespace BoxTrial.TL15570L00
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(4826292696239387/9007199254740992),(1209548966635377/2251799813685248),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 0 (302015267586903/562949953421312) false) 1 (1874623344892969/144115188075855872) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15570L00c.jet BoxTrial.P15570L00b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15570L00b.valid BoxTrial.P15570L00c.valid pass
end BoxTrial.TL15570L00
