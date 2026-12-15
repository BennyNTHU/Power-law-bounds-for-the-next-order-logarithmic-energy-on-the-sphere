import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13575c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13575b
namespace BoxTrial.T13575
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4493003927779975/9007199254740992),(2258405134192109/4503599627370496),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(165982275329065/281474976710656),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13575b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13575b.valid
private theorem pass : taylorCheck BoxTrial.P13575c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13575c.valid pass
end BoxTrial.T13575
