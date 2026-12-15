import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15591L1c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15591L1b
namespace BoxTrial.TL15591L1
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (⟨(4826292696239387/9007199254740992),(1209548966635377/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 1 (1874623344892969/72057594037927936) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15591L1c.jet BoxTrial.P15591L1b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15591L1b.valid BoxTrial.P15591L1c.valid pass
end BoxTrial.TL15591L1
