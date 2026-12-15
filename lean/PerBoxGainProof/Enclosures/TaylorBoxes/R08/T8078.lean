import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8078c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8078b
namespace BoxTrial.T8078
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8078b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8078b.valid
private theorem pass : taylorCheck BoxTrial.P8078c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8078c.valid pass
end BoxTrial.T8078
