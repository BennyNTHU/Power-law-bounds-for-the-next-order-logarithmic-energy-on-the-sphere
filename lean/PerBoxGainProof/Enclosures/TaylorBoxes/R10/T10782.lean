import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10782c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10782b
namespace BoxTrial.T10782
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10782b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10782b.valid
private theorem pass : taylorCheck BoxTrial.P10782c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10782c.valid pass
end BoxTrial.T10782
