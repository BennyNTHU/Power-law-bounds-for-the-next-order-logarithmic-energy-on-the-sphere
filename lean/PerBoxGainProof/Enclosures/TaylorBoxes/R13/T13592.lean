import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13592c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13592b
namespace BoxTrial.T13592
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4469197587175731/9007199254740992),(4493003927779975/9007199254740992),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(4998995586381251/9007199254740992),(2577607099227833/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13592b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13592b.valid
private theorem pass : taylorCheck BoxTrial.P13592c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13592c.valid pass
end BoxTrial.T13592
