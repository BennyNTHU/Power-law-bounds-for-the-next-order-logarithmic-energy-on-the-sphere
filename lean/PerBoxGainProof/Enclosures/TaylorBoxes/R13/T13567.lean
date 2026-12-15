import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13567c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13567b
namespace BoxTrial.T13567
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4493003927779975/9007199254740992),(2258405134192109/4503599627370496),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(2577607099227833/4503599627370496),(165982275329065/281474976710656)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13567b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13567b.valid
private theorem pass : taylorCheck BoxTrial.P13567c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13567c.valid pass
end BoxTrial.T13567
