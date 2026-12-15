import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2294c
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2294b
namespace BoxTrial.T2294
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(3112236172733839/9007199254740992),(6319697707884653/18014398509481984),0,(4998995586381251/144115188075855872),(111/128),(2030841956967383/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P2294b.jet
theorem vb : PacketValid target Jb := BoxTrial.P2294b.valid
private theorem pass : taylorCheck BoxTrial.P2294c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P2294c.valid pass
end BoxTrial.T2294
