import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11156
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11163
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11171
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11181
import PerBoxGainProof.Floors.TAt11157
import PerBoxGainProof.Floors.TAt11160
import PerBoxGainProof.Floors.TAt11161
import PerBoxGainProof.Floors.TAt11164
import PerBoxGainProof.Floors.TAt11167
import PerBoxGainProof.Floors.TAt11168
import PerBoxGainProof.Floors.TAt11172
import PerBoxGainProof.Floors.TAt11174
import PerBoxGainProof.Floors.TAt11180
import PerBoxGainProof.Floors.TQAt11061Q32
import PerBoxGainProof.Floors.TQAt11062Q32
import PerBoxGainProof.Floors.TQAt11064Q32
import PerBoxGainProof.Floors.TQAt11065Q32
import PerBoxGainProof.Floors.TQAt11070Q32
import PerBoxGainProof.Floors.TQAt11071Q32
import PerBoxGainProof.Floors.TQAt11074Q32
import PerBoxGainProof.Floors.TQAt11076Q32
import PerBoxGainProof.Floors.TQAt11077Q32
import PerBoxGainProof.Floors.TQAt11079Q32
import PerBoxGainProof.Floors.TQAt11081Q32
import PerBoxGainProof.Floors.TQAt11082Q32
import PerBoxGainProof.Floors.TQAt11086Q32
import PerBoxGainProof.Floors.TQAt11088Q32
import PerBoxGainProof.Floors.TQAt11089Q32
import PerBoxGainProof.Floors.TQAt11091Q32
import PerBoxGainProof.Floors.TQAt11093Q32
import PerBoxGainProof.Floors.TQAt11094Q32
import PerBoxGainProof.Floors.TQAt11098Q32
import PerBoxGainProof.Floors.TQAt11099Q32
import PerBoxGainProof.Floors.TQAt11101Q32
import PerBoxGainProof.Floors.TQAt11103Q32
import PerBoxGainProof.Floors.TQAt11104Q32
import PerBoxGainProof.Floors.TQAt11107Q32
import PerBoxGainProof.Floors.TQAt11108Q32
import PerBoxGainProof.Floors.TQAt11110Q32
import PerBoxGainProof.Floors.TQAt11112Q32
import PerBoxGainProof.Floors.TQAt11113Q32
import PerBoxGainProof.Floors.TQAt11117Q32
import PerBoxGainProof.Floors.TQAt11118Q32
import PerBoxGainProof.Floors.TQAt11121Q32
import PerBoxGainProof.Floors.TQAt11123Q32
import PerBoxGainProof.Floors.TQAt11124Q32
import PerBoxGainProof.Floors.TQAt11126Q32
import PerBoxGainProof.Floors.TQAt11127Q32
import PerBoxGainProof.Floors.TQAt11131Q32
import PerBoxGainProof.Floors.TQAt11132Q32
import PerBoxGainProof.Floors.TQAt11134Q32
import PerBoxGainProof.Floors.TQAt11135Q32
import PerBoxGainProof.Floors.TQAt11139Q32
import PerBoxGainProof.Floors.TQAt11140Q32
import PerBoxGainProof.Floors.TQAt11142Q32
import PerBoxGainProof.Floors.TQAt11143Q32
import PerBoxGainProof.Floors.TQAt11146Q32
import PerBoxGainProof.Floors.TQAt11147Q32
import PerBoxGainProof.Floors.TQAt11149Q32
import PerBoxGainProof.Floors.TQAt11150Q32
namespace BoxTrial.GChunk75
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g11061 : GainClaim 40 BoxTrial.TQ11061Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11061Q32.marginAt (by decide +kernel)
theorem g11062 : GainClaim 40 BoxTrial.TQ11062Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11062Q32.marginAt (by decide +kernel)
theorem g11064 : GainClaim 40 BoxTrial.TQ11064Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11064Q32.marginAt (by decide +kernel)
theorem g11065 : GainClaim 40 BoxTrial.TQ11065Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11065Q32.marginAt (by decide +kernel)
theorem g11070 : GainClaim 40 BoxTrial.TQ11070Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11070Q32.marginAt (by decide +kernel)
theorem g11071 : GainClaim 40 BoxTrial.TQ11071Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11071Q32.marginAt (by decide +kernel)
theorem g11074 : GainClaim 40 BoxTrial.TQ11074Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11074Q32.marginAt (by decide +kernel)
theorem g11076 : GainClaim 40 BoxTrial.TQ11076Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11076Q32.marginAt (by decide +kernel)
theorem g11077 : GainClaim 40 BoxTrial.TQ11077Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11077Q32.marginAt (by decide +kernel)
theorem g11079 : GainClaim 40 BoxTrial.TQ11079Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11079Q32.marginAt (by decide +kernel)
theorem g11081 : GainClaim 40 BoxTrial.TQ11081Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11081Q32.marginAt (by decide +kernel)
theorem g11082 : GainClaim 40 BoxTrial.TQ11082Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11082Q32.marginAt (by decide +kernel)
theorem g11086 : GainClaim 40 BoxTrial.TQ11086Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11086Q32.marginAt (by decide +kernel)
theorem g11088 : GainClaim 40 BoxTrial.TQ11088Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11088Q32.marginAt (by decide +kernel)
theorem g11089 : GainClaim 40 BoxTrial.TQ11089Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11089Q32.marginAt (by decide +kernel)
theorem g11091 : GainClaim 40 BoxTrial.TQ11091Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11091Q32.marginAt (by decide +kernel)
theorem g11093 : GainClaim 40 BoxTrial.TQ11093Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11093Q32.marginAt (by decide +kernel)
theorem g11094 : GainClaim 40 BoxTrial.TQ11094Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11094Q32.marginAt (by decide +kernel)
theorem g11098 : GainClaim 40 BoxTrial.TQ11098Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11098Q32.marginAt (by decide +kernel)
theorem g11099 : GainClaim 40 BoxTrial.TQ11099Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11099Q32.marginAt (by decide +kernel)
theorem g11101 : GainClaim 40 BoxTrial.TQ11101Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11101Q32.marginAt (by decide +kernel)
theorem g11103 : GainClaim 40 BoxTrial.TQ11103Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11103Q32.marginAt (by decide +kernel)
theorem g11104 : GainClaim 40 BoxTrial.TQ11104Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11104Q32.marginAt (by decide +kernel)
theorem g11107 : GainClaim 40 BoxTrial.TQ11107Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11107Q32.marginAt (by decide +kernel)
theorem g11108 : GainClaim 40 BoxTrial.TQ11108Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11108Q32.marginAt (by decide +kernel)
theorem g11110 : GainClaim 40 BoxTrial.TQ11110Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11110Q32.marginAt (by decide +kernel)
theorem g11112 : GainClaim 40 BoxTrial.TQ11112Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11112Q32.marginAt (by decide +kernel)
theorem g11113 : GainClaim 40 BoxTrial.TQ11113Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11113Q32.marginAt (by decide +kernel)
theorem g11117 : GainClaim 40 BoxTrial.TQ11117Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11117Q32.marginAt (by decide +kernel)
theorem g11118 : GainClaim 40 BoxTrial.TQ11118Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11118Q32.marginAt (by decide +kernel)
theorem g11121 : GainClaim 40 BoxTrial.TQ11121Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11121Q32.marginAt (by decide +kernel)
theorem g11123 : GainClaim 40 BoxTrial.TQ11123Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11123Q32.marginAt (by decide +kernel)
theorem g11124 : GainClaim 40 BoxTrial.TQ11124Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11124Q32.marginAt (by decide +kernel)
theorem g11126 : GainClaim 40 BoxTrial.TQ11126Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11126Q32.marginAt (by decide +kernel)
theorem g11127 : GainClaim 40 BoxTrial.TQ11127Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11127Q32.marginAt (by decide +kernel)
theorem g11131 : GainClaim 40 BoxTrial.TQ11131Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11131Q32.marginAt (by decide +kernel)
theorem g11132 : GainClaim 40 BoxTrial.TQ11132Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11132Q32.marginAt (by decide +kernel)
theorem g11134 : GainClaim 40 BoxTrial.TQ11134Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11134Q32.marginAt (by decide +kernel)
theorem g11135 : GainClaim 40 BoxTrial.TQ11135Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11135Q32.marginAt (by decide +kernel)
theorem g11139 : GainClaim 40 BoxTrial.TQ11139Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11139Q32.marginAt (by decide +kernel)
theorem g11140 : GainClaim 40 BoxTrial.TQ11140Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11140Q32.marginAt (by decide +kernel)
theorem g11142 : GainClaim 40 BoxTrial.TQ11142Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11142Q32.marginAt (by decide +kernel)
theorem g11143 : GainClaim 40 BoxTrial.TQ11143Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11143Q32.marginAt (by decide +kernel)
theorem g11146 : GainClaim 40 BoxTrial.TQ11146Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11146Q32.marginAt (by decide +kernel)
theorem g11147 : GainClaim 40 BoxTrial.TQ11147Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11147Q32.marginAt (by decide +kernel)
theorem g11149 : GainClaim 40 BoxTrial.TQ11149Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11149Q32.marginAt (by decide +kernel)
theorem g11150 : GainClaim 40 BoxTrial.TQ11150Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11150Q32.marginAt (by decide +kernel)
theorem g11156 : GainClaim 40 BoxTrial.T11156.target := BoxTrial.T11156.gain
theorem g11157 : GainClaim 40 BoxTrial.T11157.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11157.marginAt (by decide +kernel)
theorem g11160 : GainClaim 40 BoxTrial.T11160.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11160.marginAt (by decide +kernel)
theorem g11161 : GainClaim 40 BoxTrial.T11161.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11161.marginAt (by decide +kernel)
theorem g11163 : GainClaim 40 BoxTrial.T11163.target := BoxTrial.T11163.gain
theorem g11164 : GainClaim 40 BoxTrial.T11164.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11164.marginAt (by decide +kernel)
theorem g11167 : GainClaim 40 BoxTrial.T11167.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11167.marginAt (by decide +kernel)
theorem g11168 : GainClaim 40 BoxTrial.T11168.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11168.marginAt (by decide +kernel)
theorem g11171 : GainClaim 40 BoxTrial.T11171.target := BoxTrial.T11171.gain
theorem g11172 : GainClaim 40 BoxTrial.T11172.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11172.marginAt (by decide +kernel)
theorem g11174 : GainClaim 40 BoxTrial.T11174.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11174.marginAt (by decide +kernel)
theorem g11180 : GainClaim 40 BoxTrial.T11180.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11180.marginAt (by decide +kernel)
theorem g11181 : GainClaim 40 BoxTrial.T11181.target := BoxTrial.T11181.gain
def boxes : Fin 60 → Box := ![BoxTrial.TQ11061Q32.target, BoxTrial.TQ11062Q32.target, BoxTrial.TQ11064Q32.target, BoxTrial.TQ11065Q32.target, BoxTrial.TQ11070Q32.target, BoxTrial.TQ11071Q32.target, BoxTrial.TQ11074Q32.target, BoxTrial.TQ11076Q32.target, BoxTrial.TQ11077Q32.target, BoxTrial.TQ11079Q32.target, BoxTrial.TQ11081Q32.target, BoxTrial.TQ11082Q32.target, BoxTrial.TQ11086Q32.target, BoxTrial.TQ11088Q32.target, BoxTrial.TQ11089Q32.target, BoxTrial.TQ11091Q32.target, BoxTrial.TQ11093Q32.target, BoxTrial.TQ11094Q32.target, BoxTrial.TQ11098Q32.target, BoxTrial.TQ11099Q32.target, BoxTrial.TQ11101Q32.target, BoxTrial.TQ11103Q32.target, BoxTrial.TQ11104Q32.target, BoxTrial.TQ11107Q32.target, BoxTrial.TQ11108Q32.target, BoxTrial.TQ11110Q32.target, BoxTrial.TQ11112Q32.target, BoxTrial.TQ11113Q32.target, BoxTrial.TQ11117Q32.target, BoxTrial.TQ11118Q32.target, BoxTrial.TQ11121Q32.target, BoxTrial.TQ11123Q32.target, BoxTrial.TQ11124Q32.target, BoxTrial.TQ11126Q32.target, BoxTrial.TQ11127Q32.target, BoxTrial.TQ11131Q32.target, BoxTrial.TQ11132Q32.target, BoxTrial.TQ11134Q32.target, BoxTrial.TQ11135Q32.target, BoxTrial.TQ11139Q32.target, BoxTrial.TQ11140Q32.target, BoxTrial.TQ11142Q32.target, BoxTrial.TQ11143Q32.target, BoxTrial.TQ11146Q32.target, BoxTrial.TQ11147Q32.target, BoxTrial.TQ11149Q32.target, BoxTrial.TQ11150Q32.target, BoxTrial.T11156.target, BoxTrial.T11157.target, BoxTrial.T11160.target, BoxTrial.T11161.target, BoxTrial.T11163.target, BoxTrial.T11164.target, BoxTrial.T11167.target, BoxTrial.T11168.target, BoxTrial.T11171.target, BoxTrial.T11172.target, BoxTrial.T11174.target, BoxTrial.T11180.target, BoxTrial.T11181.target]
def select (n : ℕ) : Option (Fin 60) := if n < 11121 then (if n < 11091 then (if n < 11076 then (if n < 11065 then (if n < 11062 then (if n = 11061 then some 0 else none) else (if n < 11064 then (if n = 11062 then some 1 else none) else (if n = 11064 then some 2 else none))) else (if n < 11071 then (if n < 11070 then (if n = 11065 then some 3 else none) else (if n = 11070 then some 4 else none)) else (if n < 11074 then (if n = 11071 then some 5 else none) else (if n = 11074 then some 6 else none)))) else (if n < 11082 then (if n < 11079 then (if n < 11077 then (if n = 11076 then some 7 else none) else (if n = 11077 then some 8 else none)) else (if n < 11081 then (if n = 11079 then some 9 else none) else (if n = 11081 then some 10 else none))) else (if n < 11088 then (if n < 11086 then (if n = 11082 then some 11 else none) else (if n = 11086 then some 12 else none)) else (if n < 11089 then (if n = 11088 then some 13 else none) else (if n = 11089 then some 14 else none))))) else (if n < 11104 then (if n < 11098 then (if n < 11093 then (if n = 11091 then some 15 else none) else (if n < 11094 then (if n = 11093 then some 16 else none) else (if n = 11094 then some 17 else none))) else (if n < 11101 then (if n < 11099 then (if n = 11098 then some 18 else none) else (if n = 11099 then some 19 else none)) else (if n < 11103 then (if n = 11101 then some 20 else none) else (if n = 11103 then some 21 else none)))) else (if n < 11112 then (if n < 11108 then (if n < 11107 then (if n = 11104 then some 22 else none) else (if n = 11107 then some 23 else none)) else (if n < 11110 then (if n = 11108 then some 24 else none) else (if n = 11110 then some 25 else none))) else (if n < 11117 then (if n < 11113 then (if n = 11112 then some 26 else none) else (if n = 11113 then some 27 else none)) else (if n < 11118 then (if n = 11117 then some 28 else none) else (if n = 11118 then some 29 else none)))))) else (if n < 11149 then (if n < 11134 then (if n < 11126 then (if n < 11123 then (if n = 11121 then some 30 else none) else (if n < 11124 then (if n = 11123 then some 31 else none) else (if n = 11124 then some 32 else none))) else (if n < 11131 then (if n < 11127 then (if n = 11126 then some 33 else none) else (if n = 11127 then some 34 else none)) else (if n < 11132 then (if n = 11131 then some 35 else none) else (if n = 11132 then some 36 else none)))) else (if n < 11142 then (if n < 11139 then (if n < 11135 then (if n = 11134 then some 37 else none) else (if n = 11135 then some 38 else none)) else (if n < 11140 then (if n = 11139 then some 39 else none) else (if n = 11140 then some 40 else none))) else (if n < 11146 then (if n < 11143 then (if n = 11142 then some 41 else none) else (if n = 11143 then some 42 else none)) else (if n < 11147 then (if n = 11146 then some 43 else none) else (if n = 11147 then some 44 else none))))) else (if n < 11164 then (if n < 11157 then (if n < 11150 then (if n = 11149 then some 45 else none) else (if n < 11156 then (if n = 11150 then some 46 else none) else (if n = 11156 then some 47 else none))) else (if n < 11161 then (if n < 11160 then (if n = 11157 then some 48 else none) else (if n = 11160 then some 49 else none)) else (if n < 11163 then (if n = 11161 then some 50 else none) else (if n = 11163 then some 51 else none)))) else (if n < 11172 then (if n < 11168 then (if n < 11167 then (if n = 11164 then some 52 else none) else (if n = 11167 then some 53 else none)) else (if n < 11171 then (if n = 11168 then some 54 else none) else (if n = 11171 then some 55 else none))) else (if n < 11180 then (if n < 11174 then (if n = 11172 then some 56 else none) else (if n = 11174 then some 57 else none)) else (if n < 11181 then (if n = 11180 then some 58 else none) else (if n = 11181 then some 59 else none))))))
def rows : List ℕ := [11061, 11062, 11064, 11065, 11070, 11071, 11074, 11076, 11077, 11079, 11081, 11082, 11086, 11088, 11089, 11091, 11093, 11094, 11098, 11099, 11101, 11103, 11104, 11107, 11108, 11110, 11112, 11113, 11117, 11118, 11121, 11123, 11124, 11126, 11127, 11131, 11132, 11134, 11135, 11139, 11140, 11142, 11143, 11146, 11147, 11149, 11150, 11156, 11157, 11160, 11161, 11163, 11164, 11167, 11168, 11171, 11172, 11174, 11180, 11181]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g11061
  · exact g11062
  · exact g11064
  · exact g11065
  · exact g11070
  · exact g11071
  · exact g11074
  · exact g11076
  · exact g11077
  · exact g11079
  · exact g11081
  · exact g11082
  · exact g11086
  · exact g11088
  · exact g11089
  · exact g11091
  · exact g11093
  · exact g11094
  · exact g11098
  · exact g11099
  · exact g11101
  · exact g11103
  · exact g11104
  · exact g11107
  · exact g11108
  · exact g11110
  · exact g11112
  · exact g11113
  · exact g11117
  · exact g11118
  · exact g11121
  · exact g11123
  · exact g11124
  · exact g11126
  · exact g11127
  · exact g11131
  · exact g11132
  · exact g11134
  · exact g11135
  · exact g11139
  · exact g11140
  · exact g11142
  · exact g11143
  · exact g11146
  · exact g11147
  · exact g11149
  · exact g11150
  · exact g11156
  · exact g11157
  · exact g11160
  · exact g11161
  · exact g11163
  · exact g11164
  · exact g11167
  · exact g11168
  · exact g11171
  · exact g11172
  · exact g11174
  · exact g11180
  · exact g11181
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk75
