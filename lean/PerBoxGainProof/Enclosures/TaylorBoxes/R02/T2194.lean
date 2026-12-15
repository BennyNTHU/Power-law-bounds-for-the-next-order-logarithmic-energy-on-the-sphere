import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2194c
import PerBoxGainProof.Enclosures.TaylorBoxes.R02.P2194b
namespace BoxTrial.T2194
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(6129246983050703/18014398509481984),(3112236172733839/9007199254740992),(4998995586381251/72057594037927936),(1874623344892969/18014398509481984),(2030841956967383/2251799813685248),(1054475631502295/1125899906842624)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P2194b.jet
theorem vb : PacketValid target Jb := BoxTrial.P2194b.valid
private theorem pass : taylorCheck BoxTrial.P2194c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P2194c.valid pass
end BoxTrial.T2194
