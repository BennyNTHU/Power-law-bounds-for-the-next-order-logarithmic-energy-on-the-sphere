import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2522c
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2522b
namespace BoxTrial.T2522
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(6129246983050703/18014398509481984),(3112236172733839/9007199254740992),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496),(1405967508669727/2251799813685248),(742038407353467/1125899906842624)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P2522b.jet
theorem vb : PacketValid target Jb := BoxTrial.P2522b.valid
private theorem pass : taylorCheck BoxTrial.P2522c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P2522c.valid pass
end BoxTrial.T2522
