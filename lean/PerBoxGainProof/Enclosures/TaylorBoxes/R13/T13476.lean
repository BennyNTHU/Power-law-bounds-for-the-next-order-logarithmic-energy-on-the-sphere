import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13476c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13476b
namespace BoxTrial.T13476
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(549722320670375/1125899906842624),(1105396226491811/2251799813685248),0,(4998995586381251/288230376151711744),(742038407353467/1125899906842624),(1562186120744141/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13476b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13476b.valid
private theorem pass : taylorCheck BoxTrial.P13476c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13476c.valid pass
end BoxTrial.T13476
