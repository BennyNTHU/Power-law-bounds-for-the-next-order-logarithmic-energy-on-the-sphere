import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15670L0111c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15670L0111b
namespace BoxTrial.TL15670L0111
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (⟨(1209548966635377/2251799813685248),(4844147451692569/9007199254740992),(4998995586381251/576460752303423488),(1874623344892969/144115188075855872),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 0 (2420585829558519/4503599627370496) false) 2 (2313988191352259/4503599627370496) true) 2 (1161875927303455/2251799813685248) true) 1 (1562186120744141/144115188075855872) true)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15670L0111c.jet BoxTrial.P15670L0111b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15670L0111b.valid BoxTrial.P15670L0111c.valid pass
end BoxTrial.TL15670L0111
