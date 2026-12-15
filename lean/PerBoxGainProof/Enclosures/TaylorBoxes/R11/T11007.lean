import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11007c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11007b
namespace BoxTrial.T11007
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),0,(4998995586381251/288230376151711744),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P11007b.jet
theorem vb : PacketValid target Jb := BoxTrial.P11007b.valid
private theorem pass : taylorCheck BoxTrial.P11007c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P11007c.valid pass
end BoxTrial.T11007
