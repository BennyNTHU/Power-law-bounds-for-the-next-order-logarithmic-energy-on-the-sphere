import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11164c
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.P11164b
namespace BoxTrial.T11164
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(148589802325833/281474976710656),(1194670003757725/2251799813685248),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(111/256),(2030841956967383/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P11164b.jet
theorem vb : PacketValid target Jb := BoxTrial.P11164b.valid
private theorem pass : taylorCheck BoxTrial.P11164c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P11164c.valid pass
end BoxTrial.T11164
