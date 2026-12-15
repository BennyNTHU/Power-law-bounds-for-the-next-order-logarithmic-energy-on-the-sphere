import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK10140
import PerBoxGainProof.Gains.GK10146
import PerBoxGainProof.Gains.GK10152
import PerBoxGainProof.Gains.GK10157
import PerBoxGainProof.Gains.GK10160
import PerBoxGainProof.Gains.GK10186
import PerBoxGainProof.Gains.GK10213
import PerBoxGainProof.Gains.GK10216
import PerBoxGainProof.Gains.GK10227
import PerBoxGainProof.Gains.GK10228
import PerBoxGainProof.Gains.GK10237
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10130
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10166
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10174
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10180
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10189
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10196
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10203
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10230
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10241
import PerBoxGainProof.Floors.TAt10129
import PerBoxGainProof.Floors.TAt10132
import PerBoxGainProof.Floors.TAt10133
import PerBoxGainProof.Floors.TAt10155
import PerBoxGainProof.Floors.TAt10167
import PerBoxGainProof.Floors.TAt10169
import PerBoxGainProof.Floors.TAt10170
import PerBoxGainProof.Floors.TAt10175
import PerBoxGainProof.Floors.TAt10176
import PerBoxGainProof.Floors.TAt10179
import PerBoxGainProof.Floors.TAt10182
import PerBoxGainProof.Floors.TAt10183
import PerBoxGainProof.Floors.TAt10190
import PerBoxGainProof.Floors.TAt10192
import PerBoxGainProof.Floors.TAt10193
import PerBoxGainProof.Floors.TAt10198
import PerBoxGainProof.Floors.TAt10199
import PerBoxGainProof.Floors.TAt10202
import PerBoxGainProof.Floors.TAt10205
import PerBoxGainProof.Floors.TAt10207
import PerBoxGainProof.Floors.TAt10208
import PerBoxGainProof.Floors.TAt10231
import PerBoxGainProof.Floors.TAt10238
import PerBoxGainProof.Floors.TAt10240
import PerBoxGainProof.Floors.TAt10245
import PerBoxGainProof.Floors.TAt10247
import PerBoxGainProof.Floors.VAt_c073
import PerBoxGainProof.Floors.VAt_c074
namespace BoxTrial.GChunk68
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g10129 : GainClaim 40 BoxTrial.T10129.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10129.marginAt (by decide +kernel)
theorem g10130 : GainClaim 40 BoxTrial.T10130.target := BoxTrial.T10130.gain
theorem g10132 : GainClaim 40 BoxTrial.T10132.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10132.marginAt (by decide +kernel)
theorem g10133 : GainClaim 40 BoxTrial.T10133.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10133.marginAt (by decide +kernel)
theorem g10137 : GainClaim 40 BoxTrial.VBox10137.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c073.marginAt_10137 (by decide +kernel)
theorem g10138 : GainClaim 40 BoxTrial.VBox10138.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c073.marginAt_10138 (by decide +kernel)
theorem g10140 : GainClaim 40 BoxTrial.GK10140.target := BoxTrial.GK10140.gain
theorem g10142 : GainClaim 40 BoxTrial.VBox10142.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c073.marginAt_10142 (by decide +kernel)
theorem g10143 : GainClaim 40 BoxTrial.VBox10143.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10143 (by decide +kernel)
theorem g10146 : GainClaim 40 BoxTrial.GK10146.target := BoxTrial.GK10146.gain
theorem g10148 : GainClaim 40 BoxTrial.VBox10148.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10148 (by decide +kernel)
theorem g10149 : GainClaim 40 BoxTrial.VBox10149.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10149 (by decide +kernel)
theorem g10152 : GainClaim 40 BoxTrial.GK10152.target := BoxTrial.GK10152.gain
theorem g10154 : GainClaim 40 BoxTrial.VBox10154.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10154 (by decide +kernel)
theorem g10155 : GainClaim 40 BoxTrial.T10155.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10155.marginAt (by decide +kernel)
theorem g10157 : GainClaim 40 BoxTrial.GK10157.target := BoxTrial.GK10157.gain
theorem g10159 : GainClaim 40 BoxTrial.VBox10159.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10159 (by decide +kernel)
theorem g10160 : GainClaim 40 BoxTrial.GK10160.target := BoxTrial.GK10160.gain
theorem g10166 : GainClaim 40 BoxTrial.T10166.target := BoxTrial.T10166.gain
theorem g10167 : GainClaim 40 BoxTrial.T10167.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10167.marginAt (by decide +kernel)
theorem g10169 : GainClaim 40 BoxTrial.T10169.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10169.marginAt (by decide +kernel)
theorem g10170 : GainClaim 40 BoxTrial.T10170.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10170.marginAt (by decide +kernel)
theorem g10174 : GainClaim 40 BoxTrial.T10174.target := BoxTrial.T10174.gain
theorem g10175 : GainClaim 40 BoxTrial.T10175.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10175.marginAt (by decide +kernel)
theorem g10176 : GainClaim 40 BoxTrial.T10176.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10176.marginAt (by decide +kernel)
theorem g10179 : GainClaim 40 BoxTrial.T10179.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10179.marginAt (by decide +kernel)
theorem g10180 : GainClaim 40 BoxTrial.T10180.target := BoxTrial.T10180.gain
theorem g10182 : GainClaim 40 BoxTrial.T10182.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10182.marginAt (by decide +kernel)
theorem g10183 : GainClaim 40 BoxTrial.T10183.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10183.marginAt (by decide +kernel)
theorem g10186 : GainClaim 40 BoxTrial.GK10186.target := BoxTrial.GK10186.gain
theorem g10189 : GainClaim 40 BoxTrial.T10189.target := BoxTrial.T10189.gain
theorem g10190 : GainClaim 40 BoxTrial.T10190.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10190.marginAt (by decide +kernel)
theorem g10192 : GainClaim 40 BoxTrial.T10192.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10192.marginAt (by decide +kernel)
theorem g10193 : GainClaim 40 BoxTrial.T10193.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10193.marginAt (by decide +kernel)
theorem g10196 : GainClaim 40 BoxTrial.T10196.target := BoxTrial.T10196.gain
theorem g10198 : GainClaim 40 BoxTrial.T10198.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10198.marginAt (by decide +kernel)
theorem g10199 : GainClaim 40 BoxTrial.T10199.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10199.marginAt (by decide +kernel)
theorem g10202 : GainClaim 40 BoxTrial.T10202.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10202.marginAt (by decide +kernel)
theorem g10203 : GainClaim 40 BoxTrial.T10203.target := BoxTrial.T10203.gain
theorem g10205 : GainClaim 40 BoxTrial.T10205.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10205.marginAt (by decide +kernel)
theorem g10207 : GainClaim 40 BoxTrial.T10207.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10207.marginAt (by decide +kernel)
theorem g10208 : GainClaim 40 BoxTrial.T10208.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10208.marginAt (by decide +kernel)
theorem g10213 : GainClaim 40 BoxTrial.GK10213.target := BoxTrial.GK10213.gain
theorem g10215 : GainClaim 40 BoxTrial.VBox10215.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10215 (by decide +kernel)
theorem g10216 : GainClaim 40 BoxTrial.GK10216.target := BoxTrial.GK10216.gain
theorem g10219 : GainClaim 40 BoxTrial.VBox10219.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10219 (by decide +kernel)
theorem g10220 : GainClaim 40 BoxTrial.VBox10220.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10220 (by decide +kernel)
theorem g10222 : GainClaim 40 BoxTrial.VBox10222.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10222 (by decide +kernel)
theorem g10223 : GainClaim 40 BoxTrial.VBox10223.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10223 (by decide +kernel)
theorem g10227 : GainClaim 40 BoxTrial.GK10227.target := BoxTrial.GK10227.gain
theorem g10228 : GainClaim 40 BoxTrial.GK10228.target := BoxTrial.GK10228.gain
theorem g10230 : GainClaim 40 BoxTrial.T10230.target := BoxTrial.T10230.gain
theorem g10231 : GainClaim 40 BoxTrial.T10231.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10231.marginAt (by decide +kernel)
theorem g10237 : GainClaim 40 BoxTrial.GK10237.target := BoxTrial.GK10237.gain
theorem g10238 : GainClaim 40 BoxTrial.T10238.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10238.marginAt (by decide +kernel)
theorem g10240 : GainClaim 40 BoxTrial.T10240.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10240.marginAt (by decide +kernel)
theorem g10241 : GainClaim 40 BoxTrial.T10241.target := BoxTrial.T10241.gain
theorem g10244 : GainClaim 40 BoxTrial.VBox10244.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c074.marginAt_10244 (by decide +kernel)
theorem g10245 : GainClaim 40 BoxTrial.T10245.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10245.marginAt (by decide +kernel)
theorem g10247 : GainClaim 40 BoxTrial.T10247.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10247.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.T10129.target, BoxTrial.T10130.target, BoxTrial.T10132.target, BoxTrial.T10133.target, BoxTrial.VBox10137.target, BoxTrial.VBox10138.target, BoxTrial.GK10140.target, BoxTrial.VBox10142.target, BoxTrial.VBox10143.target, BoxTrial.GK10146.target, BoxTrial.VBox10148.target, BoxTrial.VBox10149.target, BoxTrial.GK10152.target, BoxTrial.VBox10154.target, BoxTrial.T10155.target, BoxTrial.GK10157.target, BoxTrial.VBox10159.target, BoxTrial.GK10160.target, BoxTrial.T10166.target, BoxTrial.T10167.target, BoxTrial.T10169.target, BoxTrial.T10170.target, BoxTrial.T10174.target, BoxTrial.T10175.target, BoxTrial.T10176.target, BoxTrial.T10179.target, BoxTrial.T10180.target, BoxTrial.T10182.target, BoxTrial.T10183.target, BoxTrial.GK10186.target, BoxTrial.T10189.target, BoxTrial.T10190.target, BoxTrial.T10192.target, BoxTrial.T10193.target, BoxTrial.T10196.target, BoxTrial.T10198.target, BoxTrial.T10199.target, BoxTrial.T10202.target, BoxTrial.T10203.target, BoxTrial.T10205.target, BoxTrial.T10207.target, BoxTrial.T10208.target, BoxTrial.GK10213.target, BoxTrial.VBox10215.target, BoxTrial.GK10216.target, BoxTrial.VBox10219.target, BoxTrial.VBox10220.target, BoxTrial.VBox10222.target, BoxTrial.VBox10223.target, BoxTrial.GK10227.target, BoxTrial.GK10228.target, BoxTrial.T10230.target, BoxTrial.T10231.target, BoxTrial.GK10237.target, BoxTrial.T10238.target, BoxTrial.T10240.target, BoxTrial.T10241.target, BoxTrial.VBox10244.target, BoxTrial.T10245.target, BoxTrial.T10247.target]
def select (n : ℕ) : Option (Fin 60) := if n < 10189 then (if n < 10157 then (if n < 10142 then (if n < 10133 then (if n < 10130 then (if n = 10129 then some 0 else none) else (if n < 10132 then (if n = 10130 then some 1 else none) else (if n = 10132 then some 2 else none))) else (if n < 10138 then (if n < 10137 then (if n = 10133 then some 3 else none) else (if n = 10137 then some 4 else none)) else (if n < 10140 then (if n = 10138 then some 5 else none) else (if n = 10140 then some 6 else none)))) else (if n < 10149 then (if n < 10146 then (if n < 10143 then (if n = 10142 then some 7 else none) else (if n = 10143 then some 8 else none)) else (if n < 10148 then (if n = 10146 then some 9 else none) else (if n = 10148 then some 10 else none))) else (if n < 10154 then (if n < 10152 then (if n = 10149 then some 11 else none) else (if n = 10152 then some 12 else none)) else (if n < 10155 then (if n = 10154 then some 13 else none) else (if n = 10155 then some 14 else none))))) else (if n < 10174 then (if n < 10166 then (if n < 10159 then (if n = 10157 then some 15 else none) else (if n < 10160 then (if n = 10159 then some 16 else none) else (if n = 10160 then some 17 else none))) else (if n < 10169 then (if n < 10167 then (if n = 10166 then some 18 else none) else (if n = 10167 then some 19 else none)) else (if n < 10170 then (if n = 10169 then some 20 else none) else (if n = 10170 then some 21 else none)))) else (if n < 10180 then (if n < 10176 then (if n < 10175 then (if n = 10174 then some 22 else none) else (if n = 10175 then some 23 else none)) else (if n < 10179 then (if n = 10176 then some 24 else none) else (if n = 10179 then some 25 else none))) else (if n < 10183 then (if n < 10182 then (if n = 10180 then some 26 else none) else (if n = 10182 then some 27 else none)) else (if n < 10186 then (if n = 10183 then some 28 else none) else (if n = 10186 then some 29 else none)))))) else (if n < 10219 then (if n < 10202 then (if n < 10193 then (if n < 10190 then (if n = 10189 then some 30 else none) else (if n < 10192 then (if n = 10190 then some 31 else none) else (if n = 10192 then some 32 else none))) else (if n < 10198 then (if n < 10196 then (if n = 10193 then some 33 else none) else (if n = 10196 then some 34 else none)) else (if n < 10199 then (if n = 10198 then some 35 else none) else (if n = 10199 then some 36 else none)))) else (if n < 10208 then (if n < 10205 then (if n < 10203 then (if n = 10202 then some 37 else none) else (if n = 10203 then some 38 else none)) else (if n < 10207 then (if n = 10205 then some 39 else none) else (if n = 10207 then some 40 else none))) else (if n < 10215 then (if n < 10213 then (if n = 10208 then some 41 else none) else (if n = 10213 then some 42 else none)) else (if n < 10216 then (if n = 10215 then some 43 else none) else (if n = 10216 then some 44 else none))))) else (if n < 10231 then (if n < 10223 then (if n < 10220 then (if n = 10219 then some 45 else none) else (if n < 10222 then (if n = 10220 then some 46 else none) else (if n = 10222 then some 47 else none))) else (if n < 10228 then (if n < 10227 then (if n = 10223 then some 48 else none) else (if n = 10227 then some 49 else none)) else (if n < 10230 then (if n = 10228 then some 50 else none) else (if n = 10230 then some 51 else none)))) else (if n < 10241 then (if n < 10238 then (if n < 10237 then (if n = 10231 then some 52 else none) else (if n = 10237 then some 53 else none)) else (if n < 10240 then (if n = 10238 then some 54 else none) else (if n = 10240 then some 55 else none))) else (if n < 10245 then (if n < 10244 then (if n = 10241 then some 56 else none) else (if n = 10244 then some 57 else none)) else (if n < 10247 then (if n = 10245 then some 58 else none) else (if n = 10247 then some 59 else none))))))
def rows : List ℕ := [10129, 10130, 10132, 10133, 10137, 10138, 10140, 10142, 10143, 10146, 10148, 10149, 10152, 10154, 10155, 10157, 10159, 10160, 10166, 10167, 10169, 10170, 10174, 10175, 10176, 10179, 10180, 10182, 10183, 10186, 10189, 10190, 10192, 10193, 10196, 10198, 10199, 10202, 10203, 10205, 10207, 10208, 10213, 10215, 10216, 10219, 10220, 10222, 10223, 10227, 10228, 10230, 10231, 10237, 10238, 10240, 10241, 10244, 10245, 10247]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g10129
  · exact g10130
  · exact g10132
  · exact g10133
  · exact g10137
  · exact g10138
  · exact g10140
  · exact g10142
  · exact g10143
  · exact g10146
  · exact g10148
  · exact g10149
  · exact g10152
  · exact g10154
  · exact g10155
  · exact g10157
  · exact g10159
  · exact g10160
  · exact g10166
  · exact g10167
  · exact g10169
  · exact g10170
  · exact g10174
  · exact g10175
  · exact g10176
  · exact g10179
  · exact g10180
  · exact g10182
  · exact g10183
  · exact g10186
  · exact g10189
  · exact g10190
  · exact g10192
  · exact g10193
  · exact g10196
  · exact g10198
  · exact g10199
  · exact g10202
  · exact g10203
  · exact g10205
  · exact g10207
  · exact g10208
  · exact g10213
  · exact g10215
  · exact g10216
  · exact g10219
  · exact g10220
  · exact g10222
  · exact g10223
  · exact g10227
  · exact g10228
  · exact g10230
  · exact g10231
  · exact g10237
  · exact g10238
  · exact g10240
  · exact g10241
  · exact g10244
  · exact g10245
  · exact g10247
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk68
