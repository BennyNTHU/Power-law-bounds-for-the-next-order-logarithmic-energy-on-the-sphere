import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8658c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8658b
namespace BoxTrial.T8658
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2139373431170891/4503599627370496),(8605106405892051/18014398509481984),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8658b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8658b.valid
private theorem pass : taylorCheck BoxTrial.P8658c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8658c.valid pass
end BoxTrial.T8658
