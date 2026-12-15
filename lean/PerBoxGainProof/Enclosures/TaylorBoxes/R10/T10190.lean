import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.Library.SubHull
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10190c
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.P10190b
namespace BoxTrial.T10190
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
open Smale7.Fast.Profile.Param (Jet)
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (⟨(2294114645098475/4503599627370496),(2306017815400597/4503599627370496),(4998995586381251/144115188075855872),(4998995586381251/72057594037927936),(4530339750158009/9007199254740992),(4686558362232423/9007199254740992)⟩ : Box)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
def Jb : Jet IntervalRat := BoxTrial.P10190b.jet
theorem vb : PacketValid target Jb := BoxTrial.P10190b.valid
private theorem pass : taylorCheck BoxTrial.P10190c.jet Jb target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin vb BoxTrial.P10190c.valid pass
end BoxTrial.T10190
