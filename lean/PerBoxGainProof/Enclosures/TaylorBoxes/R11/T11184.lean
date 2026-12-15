import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11184c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11184b
namespace BoxTrial.T11184
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P11184b.jet
theorem vb : PacketValid target Jb := BoxTrial.P11184b.valid
private theorem pass : taylorCheck BoxTrial.P11184c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P11184c.valid pass
end BoxTrial.T11184
