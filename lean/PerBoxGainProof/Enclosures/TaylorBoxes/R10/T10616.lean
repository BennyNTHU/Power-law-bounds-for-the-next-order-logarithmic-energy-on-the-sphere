import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10616c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10616b
namespace BoxTrial.T10616
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1194670003757725/2251799813685248),(600310794454393/1125899906842624),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10616b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10616b.valid
private theorem pass : taylorCheck BoxTrial.P10616c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10616c.valid pass
end BoxTrial.T10616
