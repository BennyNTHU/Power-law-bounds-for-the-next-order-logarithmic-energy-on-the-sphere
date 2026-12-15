import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16124L01c
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.P16124L01b
namespace BoxTrial.TL16124L01
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (⟨(2460759029328181/4503599627370496),(2472662199630303/4503599627370496),0,(4998995586381251/288230376151711744),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box) 0 (1233355307239621/2251799813685248) false) 2 (2226115222060401/4503599627370496) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P16124L01c.jet BoxTrial.P16124L01b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P16124L01b.valid BoxTrial.P16124L01c.valid pass
end BoxTrial.TL16124L01
