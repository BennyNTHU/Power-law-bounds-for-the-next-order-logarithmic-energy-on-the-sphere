import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10724c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10724b
namespace BoxTrial.T10724
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10724b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10724b.valid
private theorem pass : taylorCheck BoxTrial.P10724c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10724c.valid pass
end BoxTrial.T10724
