import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2178c
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2178b
namespace BoxTrial.T2178
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(47140793911201/140737488355328),(6129246983050703/18014398509481984),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(1054475631502295/1125899906842624),(8748242276167189/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P2178b.jet
theorem vb : PacketValid target Jb := BoxTrial.P2178b.valid
private theorem pass : taylorCheck BoxTrial.P2178c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P2178c.valid pass
end BoxTrial.T2178
