import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8654c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8654b
namespace BoxTrial.T8654
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2127470260868769/4503599627370496),(2139373431170891/4503599627370496),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8654b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8654b.valid
private theorem pass : taylorCheck BoxTrial.P8654c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8654c.valid pass
end BoxTrial.T8654
