import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10696c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10696b
namespace BoxTrial.T10696
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(600310794454393/1125899906842624),(4826292696239387/9007199254740992),(1874623344892969/18014398509481984),(8748242276167189/72057594037927936),(1718404732818555/4503599627370496),(1874623344892969/4503599627370496)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10696b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10696b.valid
private theorem pass : taylorCheck BoxTrial.P10696c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10696c.valid pass
end BoxTrial.T10696
