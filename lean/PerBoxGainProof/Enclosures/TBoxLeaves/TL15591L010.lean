import PerBoxGainProof.Enclosures.Library.TaylorMargin
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15591L010c
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.P15591L010b
namespace BoxTrial.TL15591L010
open SphericalLogEnergy SphericalLogEnergy.Sector LeanCert.Core Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def target : Box := (cutBox (cutBox (cutBox (⟨(4826292696239387/9007199254740992),(1209548966635377/2251799813685248),(4998995586381251/288230376151711744),(4998995586381251/144115188075855872),(2226115222060401/4503599627370496),(4530339750158009/9007199254740992)⟩ : Box) 1 (1874623344892969/72057594037927936) false) 0 (302015267586903/562949953421312) true) 1 (1562186120744141/72057594037927936) false)
def sc : Fin 3 → ℚ := ![1/10, 1, 1]
private theorem pass : taylorCheck BoxTrial.P15591L010c.jet BoxTrial.P15591L010b.jet target sc = true := by decide +kernel
theorem margin : BoxMargin target := taylorMargin BoxTrial.P15591L010b.valid BoxTrial.P15591L010c.valid pass
end BoxTrial.TL15591L010
