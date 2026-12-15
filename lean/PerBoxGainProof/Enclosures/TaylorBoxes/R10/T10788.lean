import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10788c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10788b
namespace BoxTrial.T10788
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968),(2030841956967383/4503599627370496),(1054475631502295/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10788b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10788b.valid
private theorem pass : taylorCheck BoxTrial.P10788c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10788c.valid pass
end BoxTrial.T10788
