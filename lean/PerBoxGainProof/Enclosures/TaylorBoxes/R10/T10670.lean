import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10670c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10670b
namespace BoxTrial.T10670
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(148589802325833/281474976710656),(1194670003757725/2251799813685248),(8748242276167189/72057594037927936),(4998995586381251/36028797018963968),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10670b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10670b.valid
private theorem pass : taylorCheck BoxTrial.P10670c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10670c.valid pass
end BoxTrial.T10670
