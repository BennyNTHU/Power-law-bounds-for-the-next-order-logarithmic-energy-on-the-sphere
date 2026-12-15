import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10794c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10794b
namespace BoxTrial.T10794
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1170863663153481/2251799813685248),(588407624152271/1125899906842624),(4998995586381251/72057594037927936),(1562186120744141/18014398509481984),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10794b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10794b.valid
private theorem pass : taylorCheck BoxTrial.P10794c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10794c.valid pass
end BoxTrial.T10794
