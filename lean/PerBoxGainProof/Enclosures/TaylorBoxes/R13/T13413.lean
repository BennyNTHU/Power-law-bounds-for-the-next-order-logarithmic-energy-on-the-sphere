import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13413c
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.P13413b
namespace BoxTrial.T13413
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(549722320670375/1125899906842624),(1105396226491811/2251799813685248),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(165982275329065/281474976710656),(1405967508669727/2251799813685248)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P13413b.jet
theorem vb : PacketValid target Jb := BoxTrial.P13413b.valid
private theorem pass : taylorCheck BoxTrial.P13413c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P13413c.valid pass
end BoxTrial.T13413
