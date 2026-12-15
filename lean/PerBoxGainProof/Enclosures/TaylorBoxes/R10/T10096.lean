import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10096c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10096b
namespace BoxTrial.T10096
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4493003927779975/9007199254740992),(2270308304494231/4503599627370496),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(8748242276167189/18014398509481984),(4686558362232423/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10096b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10096b.valid
private theorem pass : taylorCheck BoxTrial.P10096c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10096c.valid pass
end BoxTrial.T10096
