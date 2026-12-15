import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13651c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13651b
namespace BoxTrial.T13651
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2282211474796353/4503599627370496),(2294114645098475/4503599627370496),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(4998995586381251/9007199254740992),(2577607099227833/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13651b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13651b.valid
private theorem pass : taylorCheck BoxTrial.P13651c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13651c.valid pass
end BoxTrial.T13651
