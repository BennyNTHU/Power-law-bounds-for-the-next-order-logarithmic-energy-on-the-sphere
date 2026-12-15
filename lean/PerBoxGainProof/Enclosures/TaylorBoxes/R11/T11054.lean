import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11054c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11054b
namespace BoxTrial.T11054
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(1194670003757725/2251799813685248),(600310794454393/1125899906842624),(4998995586381251/144115188075855872),(1874623344892969/36028797018963968),(1874623344892969/4503599627370496),(111/256)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P11054b.jet
theorem vb : PacketValid target Jb := BoxTrial.P11054b.valid
private theorem pass : taylorCheck BoxTrial.P11054c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P11054c.valid pass
end BoxTrial.T11054
