import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1821c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1821b
namespace BoxTrial.T1821
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(1603730767575407/4503599627370496),0,(4998995586381251/72057594037927936),(4998995586381251/9007199254740992),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P1821b.jet
theorem vb : PacketValid target Jb := BoxTrial.P1821b.valid
private theorem pass : taylorCheck BoxTrial.P1821c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P1821c.valid pass
end BoxTrial.T1821
