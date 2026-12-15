import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7678c
import PerBoxGainProof.Enclosures.TaylorBoxes.R07.P7678b
namespace BoxTrial.T7678
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4135908818716319/9007199254740992),(4159715159320563/9007199254740992),(1054475631502295/2251799813685248),(8748242276167189/18014398509481984),(1562186120744141/9007199254740992),(1874623344892969/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P7678b.jet
theorem vb : PacketValid target Jb := BoxTrial.P7678b.valid
private theorem pass : taylorCheck BoxTrial.P7678c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P7678c.valid pass
end BoxTrial.T7678
