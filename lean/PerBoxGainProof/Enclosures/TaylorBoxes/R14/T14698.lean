import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14698c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14698b
namespace BoxTrial.T14698
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2448855859026059/4503599627370496),(2460759029328181/4503599627370496),0,(4998995586381251/144115188075855872),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P14698b.jet
theorem vb : PacketValid target Jb := BoxTrial.P14698b.valid
private theorem pass : taylorCheck BoxTrial.P14698c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P14698c.valid pass
end BoxTrial.T14698
