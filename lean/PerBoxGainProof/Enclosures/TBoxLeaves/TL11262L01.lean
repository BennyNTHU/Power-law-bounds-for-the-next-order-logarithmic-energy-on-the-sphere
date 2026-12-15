import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11262L01c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11262L01b
namespace BoxTrial.TL11262L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(148589802325833/281474976710656),(1194670003757725/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box) 0 (2383388422364389/4503599627370496) false) 1 (1874623344892969/72057594037927936) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P11262L01c.jet BoxTrial.P11262L01b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P11262L01b.valid BoxTrial.P11262L01c.valid pass
end BoxTrial.TL11262L01
