import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15624L000c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15624L000b
namespace BoxTrial.TL15624L000
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4826292696239387/9007199254740992),(1209548966635377/2251799813685248),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(4530339750158009/9007199254740992),(288028066012201/562949953421312)⟩ : Box) 0 (302015267586903/562949953421312) false) 1 (1874623344892969/144115188075855872) false) 2 (1142348600794153/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15624L000c.jet BoxTrial.P15624L000b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15624L000b.valid BoxTrial.P15624L000c.valid pass
end BoxTrial.TL15624L000
