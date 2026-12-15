import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14707c
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.P14707b
namespace BoxTrial.T14707
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(4826292696239387/9007199254740992),(2425049518421815/4503599627370496),0,(4998995586381251/288230376151711744),(1562186120744141/4503599627370496),(1718404732818555/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P14707b.jet
theorem vb : PacketValid target Jb := BoxTrial.P14707b.valid
private theorem pass : taylorCheck BoxTrial.P14707c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P14707c.valid pass
end BoxTrial.T14707
