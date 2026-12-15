import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10630c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10630b
namespace BoxTrial.T10630
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(600310794454393/1125899906842624),(4826292696239387/9007199254740992),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10630b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10630b.valid
private theorem pass : taylorCheck BoxTrial.P10630c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10630c.valid pass
end BoxTrial.T10630
