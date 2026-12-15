import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13472c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13472b
namespace BoxTrial.T13472
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1105396226491811/2251799813685248),(8890782493142975/18014398509481984),0,(4998995586381251/288230376151711744),(1405967508669727/2251799813685248),(742038407353467/1125899906842624)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13472b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13472b.valid
private theorem pass : taylorCheck BoxTrial.P13472c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13472c.valid pass
end BoxTrial.T13472
