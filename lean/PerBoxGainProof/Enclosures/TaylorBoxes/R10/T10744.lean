import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10744c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10744b
namespace BoxTrial.T10744
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),0,(4998995586381251/144115188075855872),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10744b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10744b.valid
private theorem pass : taylorCheck BoxTrial.P10744c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10744c.valid pass
end BoxTrial.T10744
