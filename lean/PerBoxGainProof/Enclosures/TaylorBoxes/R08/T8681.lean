import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8681c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8681b
namespace BoxTrial.T8681
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(8605106405892051/18014398509481984),(4326359543550269/9007199254740992),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8681b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8681b.valid
private theorem pass : taylorCheck BoxTrial.P8681c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8681c.valid pass
end BoxTrial.T8681
