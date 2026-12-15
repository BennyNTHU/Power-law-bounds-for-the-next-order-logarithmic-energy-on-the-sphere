import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13406c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13406b
namespace BoxTrial.T13406
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(549722320670375/1125899906842624),(8890782493142975/18014398509481984),0,(4998995586381251/144115188075855872),(4998995586381251/9007199254740992),(165982275329065/281474976710656)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13406b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13406b.valid
private theorem pass : taylorCheck BoxTrial.P13406c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13406c.valid pass
end BoxTrial.T13406
