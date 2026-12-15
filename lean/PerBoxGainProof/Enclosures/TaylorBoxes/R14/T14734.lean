import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14734c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14734b
namespace BoxTrial.T14734
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2425049518421815/4503599627370496),(2436952688723937/4503599627370496),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P14734b.jet
theorem vb : PacketValid target Jb := BoxTrial.P14734b.valid
private theorem pass : taylorCheck BoxTrial.P14734c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P14734c.valid pass
end BoxTrial.T14734
