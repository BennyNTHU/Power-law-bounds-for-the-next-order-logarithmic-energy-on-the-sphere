import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15749L001c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15749L001b
namespace BoxTrial.TL15749L001
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(2425049518421815/4503599627370496),(607750275893219/1125899906842624),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(4530339750158009/9007199254740992),(288028066012201/562949953421312)⟩ : Box) 0 (4856050621994691/9007199254740992) false) 1 (1874623344892969/144115188075855872) false) 2 (1142348600794153/2251799813685248) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15749L001c.jet BoxTrial.P15749L001b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15749L001b.valid BoxTrial.P15749L001c.valid pass
end BoxTrial.TL15749L001
