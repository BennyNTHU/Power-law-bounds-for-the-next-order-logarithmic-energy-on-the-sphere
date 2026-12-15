import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10941c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10941b
namespace BoxTrial.T10941
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(291228019500605/562949953421312),(1170863663153481/2251799813685248),(1562186120744141/18014398509481984),(1874623344892969/18014398509481984),(8748242276167189/18014398509481984),(4530339750158009/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10941b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10941b.valid
private theorem pass : taylorCheck BoxTrial.P10941c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10941c.valid pass
end BoxTrial.T10941
