import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10133c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10133b
namespace BoxTrial.T10133
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2306017815400597/4503599627370496),(4635841971405437/9007199254740992),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(2030841956967383/4503599627370496),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10133b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10133b.valid
private theorem pass : taylorCheck BoxTrial.P10133c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10133c.valid pass
end BoxTrial.T10133
