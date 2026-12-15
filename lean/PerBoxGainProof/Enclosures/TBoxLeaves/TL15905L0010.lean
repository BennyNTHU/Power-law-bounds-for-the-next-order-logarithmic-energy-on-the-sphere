import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15905L0010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15905L0010b
namespace BoxTrial.TL15905L0010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (⟨(2420585829558519/4503599627370496),(4844147451692569/9007199254740992),(4998995586381251/2305843009213693952),(4998995586381251/1152921504606846976),(4686558362232423/9007199254740992),(2362806507625513/4503599627370496)⟩ : Box) 0 (1210664888851201/2251799813685248) false) 1 (1874623344892969/576460752303423488) false) 2 (2348161012743537/4503599627370496) true) 2 (1176521422185431/2251799813685248) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15905L0010c.jet BoxTrial.P15905L0010b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15905L0010b.valid BoxTrial.P15905L0010c.valid pass
end BoxTrial.TL15905L0010
