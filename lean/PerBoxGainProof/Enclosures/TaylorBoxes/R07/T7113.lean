import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7113c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7113b
namespace BoxTrial.T7113
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(549722320670375/1125899906842624),(8890782493142975/18014398509481984),0,(4998995586381251/144115188075855872),(4686558362232423/9007199254740992),(4998995586381251/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7113b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7113b.valid
private theorem pass : taylorCheck BoxTrial.P7113c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7113c.valid pass
end BoxTrial.T7113
