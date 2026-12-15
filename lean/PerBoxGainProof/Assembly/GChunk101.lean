import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK15079
import PerBoxGainProof.Gains.GK15084
import PerBoxGainProof.Gains.GK15095
import PerBoxGainProof.Gains.GK15096
import PerBoxGainProof.Gains.GK15111
import PerBoxGainProof.Gains.GK15114
import PerBoxGainProof.Gains.QKT15080
import PerBoxGainProof.Gains.QKT15112
import PerBoxGainProof.Enclosures.QMBoxes.TQ15093Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15101Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15106Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15128Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15131Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15134Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15139Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15142Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15146Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15151Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15154Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15158Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15161Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15164Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15172Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15175Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15179Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15182Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15188Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15191Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15195Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15198Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15203Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15206Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15210Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15213Q32
import PerBoxGainProof.Floors.TQAt15092Q32
import PerBoxGainProof.Floors.TQAt15100Q32
import PerBoxGainProof.Floors.TQAt15103Q32
import PerBoxGainProof.Floors.TQAt15126Q32
import PerBoxGainProof.Floors.TQAt15129Q32
import PerBoxGainProof.Floors.TQAt15133Q32
import PerBoxGainProof.Floors.TQAt15137Q32
import PerBoxGainProof.Floors.TQAt15141Q32
import PerBoxGainProof.Floors.TQAt15144Q32
import PerBoxGainProof.Floors.TQAt15147Q32
import PerBoxGainProof.Floors.TQAt15152Q32
import PerBoxGainProof.Floors.TQAt15155Q32
import PerBoxGainProof.Floors.TQAt15160Q32
import PerBoxGainProof.Floors.TQAt15163Q32
import PerBoxGainProof.Floors.TQAt15171Q32
import PerBoxGainProof.Floors.TQAt15174Q32
import PerBoxGainProof.Floors.TQAt15178Q32
import PerBoxGainProof.Floors.TQAt15181Q32
import PerBoxGainProof.Floors.TQAt15187Q32
import PerBoxGainProof.Floors.TQAt15190Q32
import PerBoxGainProof.Floors.TQAt15194Q32
import PerBoxGainProof.Floors.TQAt15197Q32
import PerBoxGainProof.Floors.TQAt15202Q32
import PerBoxGainProof.Floors.TQAt15205Q32
import PerBoxGainProof.Floors.TQAt15209Q32
import PerBoxGainProof.Floors.TQAt15212Q32
namespace BoxTrial.GChunk101
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g15079 : GainClaim 40 BoxTrial.GK15079.target := BoxTrial.GK15079.gain
theorem g15080 : GainClaim 40 BoxTrial.QKT15080.target := BoxTrial.QKT15080.gain
theorem g15084 : GainClaim 40 BoxTrial.GK15084.target := BoxTrial.GK15084.gain
theorem g15092 : GainClaim 40 BoxTrial.TQ15092Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15092Q32.marginAt (by decide +kernel)
theorem g15093 : GainClaim 40 BoxTrial.TQ15093Q32.target := BoxTrial.TQ15093Q32.gain
theorem g15095 : GainClaim 40 BoxTrial.GK15095.target := BoxTrial.GK15095.gain
theorem g15096 : GainClaim 40 BoxTrial.GK15096.target := BoxTrial.GK15096.gain
theorem g15100 : GainClaim 40 BoxTrial.TQ15100Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15100Q32.marginAt (by decide +kernel)
theorem g15101 : GainClaim 40 BoxTrial.TQ15101Q32.target := BoxTrial.TQ15101Q32.gain
theorem g15103 : GainClaim 40 BoxTrial.TQ15103Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15103Q32.marginAt (by decide +kernel)
theorem g15106 : GainClaim 40 BoxTrial.TQ15106Q32.target := BoxTrial.TQ15106Q32.gain
theorem g15111 : GainClaim 40 BoxTrial.GK15111.target := BoxTrial.GK15111.gain
theorem g15112 : GainClaim 40 BoxTrial.QKT15112.target := BoxTrial.QKT15112.gain
theorem g15114 : GainClaim 40 BoxTrial.GK15114.target := BoxTrial.GK15114.gain
theorem g15126 : GainClaim 40 BoxTrial.TQ15126Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15126Q32.marginAt (by decide +kernel)
theorem g15128 : GainClaim 40 BoxTrial.TQ15128Q32.target := BoxTrial.TQ15128Q32.gain
theorem g15129 : GainClaim 40 BoxTrial.TQ15129Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15129Q32.marginAt (by decide +kernel)
theorem g15131 : GainClaim 40 BoxTrial.TQ15131Q32.target := BoxTrial.TQ15131Q32.gain
theorem g15133 : GainClaim 40 BoxTrial.TQ15133Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15133Q32.marginAt (by decide +kernel)
theorem g15134 : GainClaim 40 BoxTrial.TQ15134Q32.target := BoxTrial.TQ15134Q32.gain
theorem g15137 : GainClaim 40 BoxTrial.TQ15137Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15137Q32.marginAt (by decide +kernel)
theorem g15139 : GainClaim 40 BoxTrial.TQ15139Q32.target := BoxTrial.TQ15139Q32.gain
theorem g15141 : GainClaim 40 BoxTrial.TQ15141Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15141Q32.marginAt (by decide +kernel)
theorem g15142 : GainClaim 40 BoxTrial.TQ15142Q32.target := BoxTrial.TQ15142Q32.gain
theorem g15144 : GainClaim 40 BoxTrial.TQ15144Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15144Q32.marginAt (by decide +kernel)
theorem g15146 : GainClaim 40 BoxTrial.TQ15146Q32.target := BoxTrial.TQ15146Q32.gain
theorem g15147 : GainClaim 40 BoxTrial.TQ15147Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15147Q32.marginAt (by decide +kernel)
theorem g15151 : GainClaim 40 BoxTrial.TQ15151Q32.target := BoxTrial.TQ15151Q32.gain
theorem g15152 : GainClaim 40 BoxTrial.TQ15152Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15152Q32.marginAt (by decide +kernel)
theorem g15154 : GainClaim 40 BoxTrial.TQ15154Q32.target := BoxTrial.TQ15154Q32.gain
theorem g15155 : GainClaim 40 BoxTrial.TQ15155Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15155Q32.marginAt (by decide +kernel)
theorem g15158 : GainClaim 40 BoxTrial.TQ15158Q32.target := BoxTrial.TQ15158Q32.gain
theorem g15160 : GainClaim 40 BoxTrial.TQ15160Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15160Q32.marginAt (by decide +kernel)
theorem g15161 : GainClaim 40 BoxTrial.TQ15161Q32.target := BoxTrial.TQ15161Q32.gain
theorem g15163 : GainClaim 40 BoxTrial.TQ15163Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15163Q32.marginAt (by decide +kernel)
theorem g15164 : GainClaim 40 BoxTrial.TQ15164Q32.target := BoxTrial.TQ15164Q32.gain
theorem g15171 : GainClaim 40 BoxTrial.TQ15171Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15171Q32.marginAt (by decide +kernel)
theorem g15172 : GainClaim 40 BoxTrial.TQ15172Q32.target := BoxTrial.TQ15172Q32.gain
theorem g15174 : GainClaim 40 BoxTrial.TQ15174Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15174Q32.marginAt (by decide +kernel)
theorem g15175 : GainClaim 40 BoxTrial.TQ15175Q32.target := BoxTrial.TQ15175Q32.gain
theorem g15178 : GainClaim 40 BoxTrial.TQ15178Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15178Q32.marginAt (by decide +kernel)
theorem g15179 : GainClaim 40 BoxTrial.TQ15179Q32.target := BoxTrial.TQ15179Q32.gain
theorem g15181 : GainClaim 40 BoxTrial.TQ15181Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15181Q32.marginAt (by decide +kernel)
theorem g15182 : GainClaim 40 BoxTrial.TQ15182Q32.target := BoxTrial.TQ15182Q32.gain
theorem g15187 : GainClaim 40 BoxTrial.TQ15187Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15187Q32.marginAt (by decide +kernel)
theorem g15188 : GainClaim 40 BoxTrial.TQ15188Q32.target := BoxTrial.TQ15188Q32.gain
theorem g15190 : GainClaim 40 BoxTrial.TQ15190Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15190Q32.marginAt (by decide +kernel)
theorem g15191 : GainClaim 40 BoxTrial.TQ15191Q32.target := BoxTrial.TQ15191Q32.gain
theorem g15194 : GainClaim 40 BoxTrial.TQ15194Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15194Q32.marginAt (by decide +kernel)
theorem g15195 : GainClaim 40 BoxTrial.TQ15195Q32.target := BoxTrial.TQ15195Q32.gain
theorem g15197 : GainClaim 40 BoxTrial.TQ15197Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15197Q32.marginAt (by decide +kernel)
theorem g15198 : GainClaim 40 BoxTrial.TQ15198Q32.target := BoxTrial.TQ15198Q32.gain
theorem g15202 : GainClaim 40 BoxTrial.TQ15202Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15202Q32.marginAt (by decide +kernel)
theorem g15203 : GainClaim 40 BoxTrial.TQ15203Q32.target := BoxTrial.TQ15203Q32.gain
theorem g15205 : GainClaim 40 BoxTrial.TQ15205Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15205Q32.marginAt (by decide +kernel)
theorem g15206 : GainClaim 40 BoxTrial.TQ15206Q32.target := BoxTrial.TQ15206Q32.gain
theorem g15209 : GainClaim 40 BoxTrial.TQ15209Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15209Q32.marginAt (by decide +kernel)
theorem g15210 : GainClaim 40 BoxTrial.TQ15210Q32.target := BoxTrial.TQ15210Q32.gain
theorem g15212 : GainClaim 40 BoxTrial.TQ15212Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15212Q32.marginAt (by decide +kernel)
theorem g15213 : GainClaim 40 BoxTrial.TQ15213Q32.target := BoxTrial.TQ15213Q32.gain
def boxes : Fin 60 → Box := ![BoxTrial.GK15079.target, BoxTrial.QKT15080.target, BoxTrial.GK15084.target, BoxTrial.TQ15092Q32.target, BoxTrial.TQ15093Q32.target, BoxTrial.GK15095.target, BoxTrial.GK15096.target, BoxTrial.TQ15100Q32.target, BoxTrial.TQ15101Q32.target, BoxTrial.TQ15103Q32.target, BoxTrial.TQ15106Q32.target, BoxTrial.GK15111.target, BoxTrial.QKT15112.target, BoxTrial.GK15114.target, BoxTrial.TQ15126Q32.target, BoxTrial.TQ15128Q32.target, BoxTrial.TQ15129Q32.target, BoxTrial.TQ15131Q32.target, BoxTrial.TQ15133Q32.target, BoxTrial.TQ15134Q32.target, BoxTrial.TQ15137Q32.target, BoxTrial.TQ15139Q32.target, BoxTrial.TQ15141Q32.target, BoxTrial.TQ15142Q32.target, BoxTrial.TQ15144Q32.target, BoxTrial.TQ15146Q32.target, BoxTrial.TQ15147Q32.target, BoxTrial.TQ15151Q32.target, BoxTrial.TQ15152Q32.target, BoxTrial.TQ15154Q32.target, BoxTrial.TQ15155Q32.target, BoxTrial.TQ15158Q32.target, BoxTrial.TQ15160Q32.target, BoxTrial.TQ15161Q32.target, BoxTrial.TQ15163Q32.target, BoxTrial.TQ15164Q32.target, BoxTrial.TQ15171Q32.target, BoxTrial.TQ15172Q32.target, BoxTrial.TQ15174Q32.target, BoxTrial.TQ15175Q32.target, BoxTrial.TQ15178Q32.target, BoxTrial.TQ15179Q32.target, BoxTrial.TQ15181Q32.target, BoxTrial.TQ15182Q32.target, BoxTrial.TQ15187Q32.target, BoxTrial.TQ15188Q32.target, BoxTrial.TQ15190Q32.target, BoxTrial.TQ15191Q32.target, BoxTrial.TQ15194Q32.target, BoxTrial.TQ15195Q32.target, BoxTrial.TQ15197Q32.target, BoxTrial.TQ15198Q32.target, BoxTrial.TQ15202Q32.target, BoxTrial.TQ15203Q32.target, BoxTrial.TQ15205Q32.target, BoxTrial.TQ15206Q32.target, BoxTrial.TQ15209Q32.target, BoxTrial.TQ15210Q32.target, BoxTrial.TQ15212Q32.target, BoxTrial.TQ15213Q32.target]
def select (n : ℕ) : Option (Fin 60) := if n < 15155 then (if n < 15128 then (if n < 15100 then (if n < 15092 then (if n < 15080 then (if n = 15079 then some 0 else none) else (if n < 15084 then (if n = 15080 then some 1 else none) else (if n = 15084 then some 2 else none))) else (if n < 15095 then (if n < 15093 then (if n = 15092 then some 3 else none) else (if n = 15093 then some 4 else none)) else (if n < 15096 then (if n = 15095 then some 5 else none) else (if n = 15096 then some 6 else none)))) else (if n < 15111 then (if n < 15103 then (if n < 15101 then (if n = 15100 then some 7 else none) else (if n = 15101 then some 8 else none)) else (if n < 15106 then (if n = 15103 then some 9 else none) else (if n = 15106 then some 10 else none))) else (if n < 15114 then (if n < 15112 then (if n = 15111 then some 11 else none) else (if n = 15112 then some 12 else none)) else (if n < 15126 then (if n = 15114 then some 13 else none) else (if n = 15126 then some 14 else none))))) else (if n < 15141 then (if n < 15133 then (if n < 15129 then (if n = 15128 then some 15 else none) else (if n < 15131 then (if n = 15129 then some 16 else none) else (if n = 15131 then some 17 else none))) else (if n < 15137 then (if n < 15134 then (if n = 15133 then some 18 else none) else (if n = 15134 then some 19 else none)) else (if n < 15139 then (if n = 15137 then some 20 else none) else (if n = 15139 then some 21 else none)))) else (if n < 15147 then (if n < 15144 then (if n < 15142 then (if n = 15141 then some 22 else none) else (if n = 15142 then some 23 else none)) else (if n < 15146 then (if n = 15144 then some 24 else none) else (if n = 15146 then some 25 else none))) else (if n < 15152 then (if n < 15151 then (if n = 15147 then some 26 else none) else (if n = 15151 then some 27 else none)) else (if n < 15154 then (if n = 15152 then some 28 else none) else (if n = 15154 then some 29 else none)))))) else (if n < 15188 then (if n < 15172 then (if n < 15161 then (if n < 15158 then (if n = 15155 then some 30 else none) else (if n < 15160 then (if n = 15158 then some 31 else none) else (if n = 15160 then some 32 else none))) else (if n < 15164 then (if n < 15163 then (if n = 15161 then some 33 else none) else (if n = 15163 then some 34 else none)) else (if n < 15171 then (if n = 15164 then some 35 else none) else (if n = 15171 then some 36 else none)))) else (if n < 15179 then (if n < 15175 then (if n < 15174 then (if n = 15172 then some 37 else none) else (if n = 15174 then some 38 else none)) else (if n < 15178 then (if n = 15175 then some 39 else none) else (if n = 15178 then some 40 else none))) else (if n < 15182 then (if n < 15181 then (if n = 15179 then some 41 else none) else (if n = 15181 then some 42 else none)) else (if n < 15187 then (if n = 15182 then some 43 else none) else (if n = 15187 then some 44 else none))))) else (if n < 15202 then (if n < 15194 then (if n < 15190 then (if n = 15188 then some 45 else none) else (if n < 15191 then (if n = 15190 then some 46 else none) else (if n = 15191 then some 47 else none))) else (if n < 15197 then (if n < 15195 then (if n = 15194 then some 48 else none) else (if n = 15195 then some 49 else none)) else (if n < 15198 then (if n = 15197 then some 50 else none) else (if n = 15198 then some 51 else none)))) else (if n < 15209 then (if n < 15205 then (if n < 15203 then (if n = 15202 then some 52 else none) else (if n = 15203 then some 53 else none)) else (if n < 15206 then (if n = 15205 then some 54 else none) else (if n = 15206 then some 55 else none))) else (if n < 15212 then (if n < 15210 then (if n = 15209 then some 56 else none) else (if n = 15210 then some 57 else none)) else (if n < 15213 then (if n = 15212 then some 58 else none) else (if n = 15213 then some 59 else none))))))
def rows : List ℕ := [15079, 15080, 15084, 15092, 15093, 15095, 15096, 15100, 15101, 15103, 15106, 15111, 15112, 15114, 15126, 15128, 15129, 15131, 15133, 15134, 15137, 15139, 15141, 15142, 15144, 15146, 15147, 15151, 15152, 15154, 15155, 15158, 15160, 15161, 15163, 15164, 15171, 15172, 15174, 15175, 15178, 15179, 15181, 15182, 15187, 15188, 15190, 15191, 15194, 15195, 15197, 15198, 15202, 15203, 15205, 15206, 15209, 15210, 15212, 15213]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g15079
  · exact g15080
  · exact g15084
  · exact g15092
  · exact g15093
  · exact g15095
  · exact g15096
  · exact g15100
  · exact g15101
  · exact g15103
  · exact g15106
  · exact g15111
  · exact g15112
  · exact g15114
  · exact g15126
  · exact g15128
  · exact g15129
  · exact g15131
  · exact g15133
  · exact g15134
  · exact g15137
  · exact g15139
  · exact g15141
  · exact g15142
  · exact g15144
  · exact g15146
  · exact g15147
  · exact g15151
  · exact g15152
  · exact g15154
  · exact g15155
  · exact g15158
  · exact g15160
  · exact g15161
  · exact g15163
  · exact g15164
  · exact g15171
  · exact g15172
  · exact g15174
  · exact g15175
  · exact g15178
  · exact g15179
  · exact g15181
  · exact g15182
  · exact g15187
  · exact g15188
  · exact g15190
  · exact g15191
  · exact g15194
  · exact g15195
  · exact g15197
  · exact g15198
  · exact g15202
  · exact g15203
  · exact g15205
  · exact g15206
  · exact g15209
  · exact g15210
  · exact g15212
  · exact g15213
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk101
