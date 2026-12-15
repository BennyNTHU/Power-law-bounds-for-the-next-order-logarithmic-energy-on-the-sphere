import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK16234
import PerBoxGainProof.Gains.GK16241
import PerBoxGainProof.Gains.GK16244
import PerBoxGainProof.Gains.GK16245
import PerBoxGainProof.Gains.GK16253
import PerBoxGainProof.Gains.GK16260
import PerBoxGainProof.Gains.GK16261
import PerBoxGainProof.Gains.GK16263
import PerBoxGainProof.Gains.GK16297
import PerBoxGainProof.Gains.GK16298
import PerBoxGainProof.Gains.GK16302
import PerBoxGainProof.Gains.GK16305
import PerBoxGainProof.Gains.GK16318
import PerBoxGainProof.Gains.GK16319
import PerBoxGainProof.Gains.GK16333
import PerBoxGainProof.Gains.GK16334
import PerBoxGainProof.Gains.GK16336
import PerBoxGainProof.Gains.GK16337
import PerBoxGainProof.Gains.GK16341
import PerBoxGainProof.Gains.GK16348
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16174
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16177
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16178
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16181
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16195
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16196
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16198
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16271
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16301
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16304
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16321
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16322
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16328
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16329
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16343
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16344
import PerBoxGainProof.Enclosures.QMBoxes.TQ16325Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16326Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16340Q32
import PerBoxGainProof.Floors.VAt_c099
namespace BoxTrial.GChunk108
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g16165 : GainClaim 40 BoxTrial.VBox16165.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16165 (by decide +kernel)
theorem g16167 : GainClaim 40 BoxTrial.VBox16167.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16167 (by decide +kernel)
theorem g16174 : GainClaim 40 BoxTrial.T16174.target := BoxTrial.T16174.gain
theorem g16175 : GainClaim 40 BoxTrial.VBox16175.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16175 (by decide +kernel)
theorem g16177 : GainClaim 40 BoxTrial.T16177.target := BoxTrial.T16177.gain
theorem g16178 : GainClaim 40 BoxTrial.T16178.target := BoxTrial.T16178.gain
theorem g16181 : GainClaim 40 BoxTrial.T16181.target := BoxTrial.T16181.gain
theorem g16187 : GainClaim 40 BoxTrial.VBox16187.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16187 (by decide +kernel)
theorem g16195 : GainClaim 40 BoxTrial.T16195.target := BoxTrial.T16195.gain
theorem g16196 : GainClaim 40 BoxTrial.T16196.target := BoxTrial.T16196.gain
theorem g16198 : GainClaim 40 BoxTrial.T16198.target := BoxTrial.T16198.gain
theorem g16207 : GainClaim 40 BoxTrial.VBox16207.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16207 (by decide +kernel)
theorem g16208 : GainClaim 40 BoxTrial.VBox16208.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16208 (by decide +kernel)
theorem g16211 : GainClaim 40 BoxTrial.VBox16211.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16211 (by decide +kernel)
theorem g16217 : GainClaim 40 BoxTrial.VBox16217.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16217 (by decide +kernel)
theorem g16224 : GainClaim 40 BoxTrial.VBox16224.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16224 (by decide +kernel)
theorem g16225 : GainClaim 40 BoxTrial.VBox16225.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16225 (by decide +kernel)
theorem g16234 : GainClaim 40 BoxTrial.GK16234.target := BoxTrial.GK16234.gain
theorem g16236 : GainClaim 40 BoxTrial.VBox16236.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16236 (by decide +kernel)
theorem g16237 : GainClaim 40 BoxTrial.VBox16237.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16237 (by decide +kernel)
theorem g16241 : GainClaim 40 BoxTrial.GK16241.target := BoxTrial.GK16241.gain
theorem g16242 : GainClaim 40 BoxTrial.VBox16242.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16242 (by decide +kernel)
theorem g16244 : GainClaim 40 BoxTrial.GK16244.target := BoxTrial.GK16244.gain
theorem g16245 : GainClaim 40 BoxTrial.GK16245.target := BoxTrial.GK16245.gain
theorem g16248 : GainClaim 40 BoxTrial.VBox16248.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16248 (by decide +kernel)
theorem g16253 : GainClaim 40 BoxTrial.GK16253.target := BoxTrial.GK16253.gain
theorem g16255 : GainClaim 40 BoxTrial.VBox16255.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16255 (by decide +kernel)
theorem g16256 : GainClaim 40 BoxTrial.VBox16256.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16256 (by decide +kernel)
theorem g16260 : GainClaim 40 BoxTrial.GK16260.target := BoxTrial.GK16260.gain
theorem g16261 : GainClaim 40 BoxTrial.GK16261.target := BoxTrial.GK16261.gain
theorem g16263 : GainClaim 40 BoxTrial.GK16263.target := BoxTrial.GK16263.gain
theorem g16271 : GainClaim 40 BoxTrial.T16271.target := BoxTrial.T16271.gain
theorem g16282 : GainClaim 40 BoxTrial.VBox16282.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16282 (by decide +kernel)
theorem g16297 : GainClaim 40 BoxTrial.GK16297.target := BoxTrial.GK16297.gain
theorem g16298 : GainClaim 40 BoxTrial.GK16298.target := BoxTrial.GK16298.gain
theorem g16301 : GainClaim 40 BoxTrial.T16301.target := BoxTrial.T16301.gain
theorem g16302 : GainClaim 40 BoxTrial.GK16302.target := BoxTrial.GK16302.gain
theorem g16304 : GainClaim 40 BoxTrial.T16304.target := BoxTrial.T16304.gain
theorem g16305 : GainClaim 40 BoxTrial.GK16305.target := BoxTrial.GK16305.gain
theorem g16308 : GainClaim 40 BoxTrial.VBox16308.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16308 (by decide +kernel)
theorem g16309 : GainClaim 40 BoxTrial.VBox16309.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16309 (by decide +kernel)
theorem g16311 : GainClaim 40 BoxTrial.VBox16311.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16311 (by decide +kernel)
theorem g16312 : GainClaim 40 BoxTrial.VBox16312.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16312 (by decide +kernel)
theorem g16318 : GainClaim 40 BoxTrial.GK16318.target := BoxTrial.GK16318.gain
theorem g16319 : GainClaim 40 BoxTrial.GK16319.target := BoxTrial.GK16319.gain
theorem g16321 : GainClaim 40 BoxTrial.T16321.target := BoxTrial.T16321.gain
theorem g16322 : GainClaim 40 BoxTrial.T16322.target := BoxTrial.T16322.gain
theorem g16325 : GainClaim 40 BoxTrial.TQ16325Q32.target := BoxTrial.TQ16325Q32.gain
theorem g16326 : GainClaim 40 BoxTrial.TQ16326Q32.target := BoxTrial.TQ16326Q32.gain
theorem g16328 : GainClaim 40 BoxTrial.T16328.target := BoxTrial.T16328.gain
theorem g16329 : GainClaim 40 BoxTrial.T16329.target := BoxTrial.T16329.gain
theorem g16333 : GainClaim 40 BoxTrial.GK16333.target := BoxTrial.GK16333.gain
theorem g16334 : GainClaim 40 BoxTrial.GK16334.target := BoxTrial.GK16334.gain
theorem g16336 : GainClaim 40 BoxTrial.GK16336.target := BoxTrial.GK16336.gain
theorem g16337 : GainClaim 40 BoxTrial.GK16337.target := BoxTrial.GK16337.gain
theorem g16340 : GainClaim 40 BoxTrial.TQ16340Q32.target := BoxTrial.TQ16340Q32.gain
theorem g16341 : GainClaim 40 BoxTrial.GK16341.target := BoxTrial.GK16341.gain
theorem g16343 : GainClaim 40 BoxTrial.T16343.target := BoxTrial.T16343.gain
theorem g16344 : GainClaim 40 BoxTrial.T16344.target := BoxTrial.T16344.gain
theorem g16348 : GainClaim 40 BoxTrial.GK16348.target := BoxTrial.GK16348.gain
def boxes : Fin 60 → Box := ![BoxTrial.VBox16165.target, BoxTrial.VBox16167.target, BoxTrial.T16174.target, BoxTrial.VBox16175.target, BoxTrial.T16177.target, BoxTrial.T16178.target, BoxTrial.T16181.target, BoxTrial.VBox16187.target, BoxTrial.T16195.target, BoxTrial.T16196.target, BoxTrial.T16198.target, BoxTrial.VBox16207.target, BoxTrial.VBox16208.target, BoxTrial.VBox16211.target, BoxTrial.VBox16217.target, BoxTrial.VBox16224.target, BoxTrial.VBox16225.target, BoxTrial.GK16234.target, BoxTrial.VBox16236.target, BoxTrial.VBox16237.target, BoxTrial.GK16241.target, BoxTrial.VBox16242.target, BoxTrial.GK16244.target, BoxTrial.GK16245.target, BoxTrial.VBox16248.target, BoxTrial.GK16253.target, BoxTrial.VBox16255.target, BoxTrial.VBox16256.target, BoxTrial.GK16260.target, BoxTrial.GK16261.target, BoxTrial.GK16263.target, BoxTrial.T16271.target, BoxTrial.VBox16282.target, BoxTrial.GK16297.target, BoxTrial.GK16298.target, BoxTrial.T16301.target, BoxTrial.GK16302.target, BoxTrial.T16304.target, BoxTrial.GK16305.target, BoxTrial.VBox16308.target, BoxTrial.VBox16309.target, BoxTrial.VBox16311.target, BoxTrial.VBox16312.target, BoxTrial.GK16318.target, BoxTrial.GK16319.target, BoxTrial.T16321.target, BoxTrial.T16322.target, BoxTrial.TQ16325Q32.target, BoxTrial.TQ16326Q32.target, BoxTrial.T16328.target, BoxTrial.T16329.target, BoxTrial.GK16333.target, BoxTrial.GK16334.target, BoxTrial.GK16336.target, BoxTrial.GK16337.target, BoxTrial.TQ16340Q32.target, BoxTrial.GK16341.target, BoxTrial.T16343.target, BoxTrial.T16344.target, BoxTrial.GK16348.target]
def select (n : ℕ) : Option (Fin 60) := if n < 16263 then (if n < 16224 then (if n < 16187 then (if n < 16175 then (if n < 16167 then (if n = 16165 then some 0 else none) else (if n < 16174 then (if n = 16167 then some 1 else none) else (if n = 16174 then some 2 else none))) else (if n < 16178 then (if n < 16177 then (if n = 16175 then some 3 else none) else (if n = 16177 then some 4 else none)) else (if n < 16181 then (if n = 16178 then some 5 else none) else (if n = 16181 then some 6 else none)))) else (if n < 16207 then (if n < 16196 then (if n < 16195 then (if n = 16187 then some 7 else none) else (if n = 16195 then some 8 else none)) else (if n < 16198 then (if n = 16196 then some 9 else none) else (if n = 16198 then some 10 else none))) else (if n < 16211 then (if n < 16208 then (if n = 16207 then some 11 else none) else (if n = 16208 then some 12 else none)) else (if n < 16217 then (if n = 16211 then some 13 else none) else (if n = 16217 then some 14 else none))))) else (if n < 16244 then (if n < 16236 then (if n < 16225 then (if n = 16224 then some 15 else none) else (if n < 16234 then (if n = 16225 then some 16 else none) else (if n = 16234 then some 17 else none))) else (if n < 16241 then (if n < 16237 then (if n = 16236 then some 18 else none) else (if n = 16237 then some 19 else none)) else (if n < 16242 then (if n = 16241 then some 20 else none) else (if n = 16242 then some 21 else none)))) else (if n < 16255 then (if n < 16248 then (if n < 16245 then (if n = 16244 then some 22 else none) else (if n = 16245 then some 23 else none)) else (if n < 16253 then (if n = 16248 then some 24 else none) else (if n = 16253 then some 25 else none))) else (if n < 16260 then (if n < 16256 then (if n = 16255 then some 26 else none) else (if n = 16256 then some 27 else none)) else (if n < 16261 then (if n = 16260 then some 28 else none) else (if n = 16261 then some 29 else none)))))) else (if n < 16321 then (if n < 16304 then (if n < 16297 then (if n < 16271 then (if n = 16263 then some 30 else none) else (if n < 16282 then (if n = 16271 then some 31 else none) else (if n = 16282 then some 32 else none))) else (if n < 16301 then (if n < 16298 then (if n = 16297 then some 33 else none) else (if n = 16298 then some 34 else none)) else (if n < 16302 then (if n = 16301 then some 35 else none) else (if n = 16302 then some 36 else none)))) else (if n < 16311 then (if n < 16308 then (if n < 16305 then (if n = 16304 then some 37 else none) else (if n = 16305 then some 38 else none)) else (if n < 16309 then (if n = 16308 then some 39 else none) else (if n = 16309 then some 40 else none))) else (if n < 16318 then (if n < 16312 then (if n = 16311 then some 41 else none) else (if n = 16312 then some 42 else none)) else (if n < 16319 then (if n = 16318 then some 43 else none) else (if n = 16319 then some 44 else none))))) else (if n < 16334 then (if n < 16326 then (if n < 16322 then (if n = 16321 then some 45 else none) else (if n < 16325 then (if n = 16322 then some 46 else none) else (if n = 16325 then some 47 else none))) else (if n < 16329 then (if n < 16328 then (if n = 16326 then some 48 else none) else (if n = 16328 then some 49 else none)) else (if n < 16333 then (if n = 16329 then some 50 else none) else (if n = 16333 then some 51 else none)))) else (if n < 16341 then (if n < 16337 then (if n < 16336 then (if n = 16334 then some 52 else none) else (if n = 16336 then some 53 else none)) else (if n < 16340 then (if n = 16337 then some 54 else none) else (if n = 16340 then some 55 else none))) else (if n < 16344 then (if n < 16343 then (if n = 16341 then some 56 else none) else (if n = 16343 then some 57 else none)) else (if n < 16348 then (if n = 16344 then some 58 else none) else (if n = 16348 then some 59 else none))))))
def rows : List ℕ := [16165, 16167, 16174, 16175, 16177, 16178, 16181, 16187, 16195, 16196, 16198, 16207, 16208, 16211, 16217, 16224, 16225, 16234, 16236, 16237, 16241, 16242, 16244, 16245, 16248, 16253, 16255, 16256, 16260, 16261, 16263, 16271, 16282, 16297, 16298, 16301, 16302, 16304, 16305, 16308, 16309, 16311, 16312, 16318, 16319, 16321, 16322, 16325, 16326, 16328, 16329, 16333, 16334, 16336, 16337, 16340, 16341, 16343, 16344, 16348]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g16165
  · exact g16167
  · exact g16174
  · exact g16175
  · exact g16177
  · exact g16178
  · exact g16181
  · exact g16187
  · exact g16195
  · exact g16196
  · exact g16198
  · exact g16207
  · exact g16208
  · exact g16211
  · exact g16217
  · exact g16224
  · exact g16225
  · exact g16234
  · exact g16236
  · exact g16237
  · exact g16241
  · exact g16242
  · exact g16244
  · exact g16245
  · exact g16248
  · exact g16253
  · exact g16255
  · exact g16256
  · exact g16260
  · exact g16261
  · exact g16263
  · exact g16271
  · exact g16282
  · exact g16297
  · exact g16298
  · exact g16301
  · exact g16302
  · exact g16304
  · exact g16305
  · exact g16308
  · exact g16309
  · exact g16311
  · exact g16312
  · exact g16318
  · exact g16319
  · exact g16321
  · exact g16322
  · exact g16325
  · exact g16326
  · exact g16328
  · exact g16329
  · exact g16333
  · exact g16334
  · exact g16336
  · exact g16337
  · exact g16340
  · exact g16341
  · exact g16343
  · exact g16344
  · exact g16348
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk108
