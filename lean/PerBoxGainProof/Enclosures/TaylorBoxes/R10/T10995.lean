import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10995c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10995b
namespace BoxTrial.T10995
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1182766833455603/2251799813685248),(148589802325833/281474976710656),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(1874623344892969/4503599627370496),(2030841956967383/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10995b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10995b.valid
private theorem pass : taylorCheck BoxTrial.P10995c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10995c.valid pass
end BoxTrial.T10995
