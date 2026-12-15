import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15585L100c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15585L100b
namespace BoxTrial.TL15585L100
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(2425049518421815/4503599627370496),(4998995586381251/576460752303423488),(4998995586381251/288230376151711744),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 0 (4844147451692569/9007199254740992) true) 1 (1874623344892969/144115188075855872) false) 2 (8982570194278811/18014398509481984) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15585L100c.jet BoxTrial.P15585L100b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15585L100b.valid BoxTrial.P15585L100c.valid pass
end BoxTrial.TL15585L100
