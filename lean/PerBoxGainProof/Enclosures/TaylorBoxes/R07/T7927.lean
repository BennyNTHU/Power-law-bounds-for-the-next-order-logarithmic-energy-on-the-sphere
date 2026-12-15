import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7927c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7927b
namespace BoxTrial.T7927
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(8414655681058101/18014398509481984),(2115567090566647/4503599627370496),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(4998995586381251/36028797018963968),(1562186120744141/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7927b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7927b.valid
private theorem pass : taylorCheck BoxTrial.P7927c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7927c.valid pass
end BoxTrial.T7927
