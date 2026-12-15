import PerBoxGainProof.Statement.QuadGain
import PerBoxGainProof.Assembly.FinalK6

/-!
# The per-box gain inequality with `K = 40`

`perBoxGain_40` is the statement `PerBoxGainStatement 40` used by the lower bound: on every numerical
leaf `b` of Chandler's archive, `min(4√3(d − d_*)², 1/400) ≤ 40·(finiteAction − 1.9·10⁻¹³)` on `b`.
It is assembled in `PerBoxGainProof/Assembly/FinalK6.lean` from the per-box proofs in this folder.
That file states the gain claim with its own copy `BoxTrial.K6.GainClaim` of the definition in
`Statement/QuadGain.lean`; the two definitions have the same body, so the proof below is the identity.
-/

namespace SphericalLogEnergy.QuadGain

theorem perBoxGain_40 : PerBoxGainStatement 40 := BoxTrial.FinalK6.perBoxGain

end SphericalLogEnergy.QuadGain
