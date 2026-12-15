import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7547c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7547b
namespace BoxTrial.T7547
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(511037017188479/1125899906842624),(8224204956224151/18014398509481984),(2030841956967383/4503599627370496),(8748242276167189/18014398509481984),(1874623344892969/18014398509481984),(4998995586381251/36028797018963968)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7547b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7547b.valid
private theorem pass : taylorCheck BoxTrial.P7547c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7547c.valid pass
end BoxTrial.T7547
