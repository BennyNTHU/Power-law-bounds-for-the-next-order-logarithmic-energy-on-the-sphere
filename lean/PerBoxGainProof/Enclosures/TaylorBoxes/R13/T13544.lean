import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13544c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13544b
namespace BoxTrial.T13544
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(8890782493142975/18014398509481984),(4469197587175731/9007199254740992),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(165982275329065/281474976710656),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13544b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13544b.valid
private theorem pass : taylorCheck BoxTrial.P13544c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13544c.valid pass
end BoxTrial.T13544
