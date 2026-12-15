import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14809c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14809b
namespace BoxTrial.T14809
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2425049518421815/4503599627370496),(2436952688723937/4503599627370496),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968),(1405967508669727/4503599627370496),(1562186120744141/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P14809b.jet
theorem vb : PacketValid target Jb := BoxTrial.P14809b.valid
private theorem pass : taylorCheck BoxTrial.P14809c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P14809c.valid pass
end BoxTrial.T14809
