import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10073c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10073b
namespace BoxTrial.T10073
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4493003927779975/9007199254740992),(2270308304494231/4503599627370496),0,(4998995586381251/144115188075855872),(8748242276167189/18014398509481984),(4686558362232423/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10073b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10073b.valid
private theorem pass : taylorCheck BoxTrial.P10073c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10073c.valid pass
end BoxTrial.T10073
