import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1649c
import PerBoxGainProof.Enclosures.TaylorBoxes.R01.P1649b
namespace BoxTrial.T1649
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(6129246983050703/18014398509481984),(3112236172733839/9007199254740992),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(1718404732818555/2251799813685248),(1874623344892969/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P1649b.jet
theorem vb : PacketValid target Jb := BoxTrial.P1649b.valid
private theorem pass : taylorCheck BoxTrial.P1649c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P1649c.valid pass
end BoxTrial.T1649
