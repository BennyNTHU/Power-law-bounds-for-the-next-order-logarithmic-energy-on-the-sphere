import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15673L0110c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15673L0110b
namespace BoxTrial.TL15673L0110
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (cutBox (⟨(4844147451692569/9007199254740992),(2425049518421815/4503599627370496),(4998995586381251/576460752303423488),(1874623344892969/144115188075855872),(288028066012201/562949953421312),(4686558362232423/9007199254740992)⟩ : Box) 0 (1211780811067025/2251799813685248) false) 2 (2313988191352259/4503599627370496) true) 2 (1161875927303455/2251799813685248) true) 1 (1562186120744141/144115188075855872) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15673L0110c.jet BoxTrial.P15673L0110b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15673L0110b.valid BoxTrial.P15673L0110c.valid pass
end BoxTrial.TL15673L0110
