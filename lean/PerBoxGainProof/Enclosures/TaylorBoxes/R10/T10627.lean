import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10627c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10627b
namespace BoxTrial.T10627
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1194670003757725/2251799813685248),(600310794454393/1125899906842624),(1874623344892969/36028797018963968),(4998995586381251/72057594037927936),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10627b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10627b.valid
private theorem pass : taylorCheck BoxTrial.P10627c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10627c.valid pass
end BoxTrial.T10627
