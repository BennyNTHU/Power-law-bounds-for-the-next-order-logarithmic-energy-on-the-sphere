import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8080c
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.P8080b
namespace BoxTrial.T8080
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2115567090566647/4503599627370496),(2127470260868769/4503599627370496),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992),(1562186120744141/9007199254740992),(1718404732818555/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P8080b.jet
theorem vb : PacketValid target Jb := BoxTrial.P8080b.valid
private theorem pass : taylorCheck BoxTrial.P8080c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P8080c.valid pass
end BoxTrial.T8080
