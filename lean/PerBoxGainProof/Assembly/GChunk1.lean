import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Enclosures.QMBoxes.TQ174Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ185Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ188Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ190Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ236Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ237Q32
import PerBoxGainProof.Floors.TQAt171Q32
import PerBoxGainProof.Floors.TQAt186Q32
import PerBoxGainProof.Floors.VAt_c000
import PerBoxGainProof.Floors.VAt_c001
namespace BoxTrial.GChunk1
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g164 : GainClaim 40 BoxTrial.VBox164.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_164 (by decide +kernel)
theorem g165 : GainClaim 40 BoxTrial.VBox165.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_165 (by decide +kernel)
theorem g170 : GainClaim 40 BoxTrial.VBox170.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_170 (by decide +kernel)
theorem g171 : GainClaim 40 BoxTrial.TQ171Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt171Q32.marginAt (by decide +kernel)
theorem g174 : GainClaim 40 BoxTrial.TQ174Q32.target := BoxTrial.TQ174Q32.gain
theorem g177 : GainClaim 40 BoxTrial.VBox177.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_177 (by decide +kernel)
theorem g178 : GainClaim 40 BoxTrial.VBox178.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_178 (by decide +kernel)
theorem g181 : GainClaim 40 BoxTrial.VBox181.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_181 (by decide +kernel)
theorem g185 : GainClaim 40 BoxTrial.TQ185Q32.target := BoxTrial.TQ185Q32.gain
theorem g186 : GainClaim 40 BoxTrial.TQ186Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt186Q32.marginAt (by decide +kernel)
theorem g188 : GainClaim 40 BoxTrial.TQ188Q32.target := BoxTrial.TQ188Q32.gain
theorem g190 : GainClaim 40 BoxTrial.TQ190Q32.target := BoxTrial.TQ190Q32.gain
theorem g191 : GainClaim 40 BoxTrial.VBox191.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_191 (by decide +kernel)
theorem g194 : GainClaim 40 BoxTrial.VBox194.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_194 (by decide +kernel)
theorem g195 : GainClaim 40 BoxTrial.VBox195.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_195 (by decide +kernel)
theorem g197 : GainClaim 40 BoxTrial.VBox197.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_197 (by decide +kernel)
theorem g199 : GainClaim 40 BoxTrial.VBox199.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_199 (by decide +kernel)
theorem g200 : GainClaim 40 BoxTrial.VBox200.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_200 (by decide +kernel)
theorem g214 : GainClaim 40 BoxTrial.VBox214.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_214 (by decide +kernel)
theorem g217 : GainClaim 40 BoxTrial.VBox217.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_217 (by decide +kernel)
theorem g230 : GainClaim 40 BoxTrial.VBox230.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_230 (by decide +kernel)
theorem g236 : GainClaim 40 BoxTrial.TQ236Q32.target := BoxTrial.TQ236Q32.gain
theorem g237 : GainClaim 40 BoxTrial.TQ237Q32.target := BoxTrial.TQ237Q32.gain
theorem g239 : GainClaim 40 BoxTrial.VBox239.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_239 (by decide +kernel)
theorem g240 : GainClaim 40 BoxTrial.VBox240.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_240 (by decide +kernel)
theorem g246 : GainClaim 40 BoxTrial.VBox246.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_246 (by decide +kernel)
theorem g252 : GainClaim 40 BoxTrial.VBox252.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_252 (by decide +kernel)
theorem g255 : GainClaim 40 BoxTrial.VBox255.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_255 (by decide +kernel)
theorem g256 : GainClaim 40 BoxTrial.VBox256.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_256 (by decide +kernel)
theorem g261 : GainClaim 40 BoxTrial.VBox261.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_261 (by decide +kernel)
theorem g262 : GainClaim 40 BoxTrial.VBox262.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_262 (by decide +kernel)
theorem g264 : GainClaim 40 BoxTrial.VBox264.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_264 (by decide +kernel)
theorem g265 : GainClaim 40 BoxTrial.VBox265.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_265 (by decide +kernel)
theorem g270 : GainClaim 40 BoxTrial.VBox270.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_270 (by decide +kernel)
theorem g274 : GainClaim 40 BoxTrial.VBox274.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_274 (by decide +kernel)
theorem g277 : GainClaim 40 BoxTrial.VBox277.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_277 (by decide +kernel)
theorem g278 : GainClaim 40 BoxTrial.VBox278.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_278 (by decide +kernel)
theorem g289 : GainClaim 40 BoxTrial.VBox289.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_289 (by decide +kernel)
theorem g290 : GainClaim 40 BoxTrial.VBox290.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_290 (by decide +kernel)
theorem g292 : GainClaim 40 BoxTrial.VBox292.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_292 (by decide +kernel)
theorem g293 : GainClaim 40 BoxTrial.VBox293.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_293 (by decide +kernel)
theorem g296 : GainClaim 40 BoxTrial.VBox296.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_296 (by decide +kernel)
theorem g297 : GainClaim 40 BoxTrial.VBox297.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_297 (by decide +kernel)
theorem g299 : GainClaim 40 BoxTrial.VBox299.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_299 (by decide +kernel)
theorem g300 : GainClaim 40 BoxTrial.VBox300.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_300 (by decide +kernel)
theorem g304 : GainClaim 40 BoxTrial.VBox304.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_304 (by decide +kernel)
theorem g306 : GainClaim 40 BoxTrial.VBox306.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_306 (by decide +kernel)
theorem g307 : GainClaim 40 BoxTrial.VBox307.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_307 (by decide +kernel)
theorem g310 : GainClaim 40 BoxTrial.VBox310.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_310 (by decide +kernel)
theorem g311 : GainClaim 40 BoxTrial.VBox311.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_311 (by decide +kernel)
theorem g314 : GainClaim 40 BoxTrial.VBox314.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_314 (by decide +kernel)
theorem g315 : GainClaim 40 BoxTrial.VBox315.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_315 (by decide +kernel)
theorem g317 : GainClaim 40 BoxTrial.VBox317.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_317 (by decide +kernel)
theorem g318 : GainClaim 40 BoxTrial.VBox318.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_318 (by decide +kernel)
theorem g321 : GainClaim 40 BoxTrial.VBox321.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_321 (by decide +kernel)
theorem g323 : GainClaim 40 BoxTrial.VBox323.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_323 (by decide +kernel)
theorem g325 : GainClaim 40 BoxTrial.VBox325.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_325 (by decide +kernel)
theorem g326 : GainClaim 40 BoxTrial.VBox326.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_326 (by decide +kernel)
theorem g329 : GainClaim 40 BoxTrial.VBox329.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_329 (by decide +kernel)
theorem g330 : GainClaim 40 BoxTrial.VBox330.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c001.marginAt_330 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VBox164.target, BoxTrial.VBox165.target, BoxTrial.VBox170.target, BoxTrial.TQ171Q32.target, BoxTrial.TQ174Q32.target, BoxTrial.VBox177.target, BoxTrial.VBox178.target, BoxTrial.VBox181.target, BoxTrial.TQ185Q32.target, BoxTrial.TQ186Q32.target, BoxTrial.TQ188Q32.target, BoxTrial.TQ190Q32.target, BoxTrial.VBox191.target, BoxTrial.VBox194.target, BoxTrial.VBox195.target, BoxTrial.VBox197.target, BoxTrial.VBox199.target, BoxTrial.VBox200.target, BoxTrial.VBox214.target, BoxTrial.VBox217.target, BoxTrial.VBox230.target, BoxTrial.TQ236Q32.target, BoxTrial.TQ237Q32.target, BoxTrial.VBox239.target, BoxTrial.VBox240.target, BoxTrial.VBox246.target, BoxTrial.VBox252.target, BoxTrial.VBox255.target, BoxTrial.VBox256.target, BoxTrial.VBox261.target, BoxTrial.VBox262.target, BoxTrial.VBox264.target, BoxTrial.VBox265.target, BoxTrial.VBox270.target, BoxTrial.VBox274.target, BoxTrial.VBox277.target, BoxTrial.VBox278.target, BoxTrial.VBox289.target, BoxTrial.VBox290.target, BoxTrial.VBox292.target, BoxTrial.VBox293.target, BoxTrial.VBox296.target, BoxTrial.VBox297.target, BoxTrial.VBox299.target, BoxTrial.VBox300.target, BoxTrial.VBox304.target, BoxTrial.VBox306.target, BoxTrial.VBox307.target, BoxTrial.VBox310.target, BoxTrial.VBox311.target, BoxTrial.VBox314.target, BoxTrial.VBox315.target, BoxTrial.VBox317.target, BoxTrial.VBox318.target, BoxTrial.VBox321.target, BoxTrial.VBox323.target, BoxTrial.VBox325.target, BoxTrial.VBox326.target, BoxTrial.VBox329.target, BoxTrial.VBox330.target]
def select (n : ℕ) : Option (Fin 60) := if n < 262 then (if n < 197 then (if n < 181 then (if n < 171 then (if n < 165 then (if n = 164 then some 0 else none) else (if n < 170 then (if n = 165 then some 1 else none) else (if n = 170 then some 2 else none))) else (if n < 177 then (if n < 174 then (if n = 171 then some 3 else none) else (if n = 174 then some 4 else none)) else (if n < 178 then (if n = 177 then some 5 else none) else (if n = 178 then some 6 else none)))) else (if n < 190 then (if n < 186 then (if n < 185 then (if n = 181 then some 7 else none) else (if n = 185 then some 8 else none)) else (if n < 188 then (if n = 186 then some 9 else none) else (if n = 188 then some 10 else none))) else (if n < 194 then (if n < 191 then (if n = 190 then some 11 else none) else (if n = 191 then some 12 else none)) else (if n < 195 then (if n = 194 then some 13 else none) else (if n = 195 then some 14 else none))))) else (if n < 237 then (if n < 214 then (if n < 199 then (if n = 197 then some 15 else none) else (if n < 200 then (if n = 199 then some 16 else none) else (if n = 200 then some 17 else none))) else (if n < 230 then (if n < 217 then (if n = 214 then some 18 else none) else (if n = 217 then some 19 else none)) else (if n < 236 then (if n = 230 then some 20 else none) else (if n = 236 then some 21 else none)))) else (if n < 252 then (if n < 240 then (if n < 239 then (if n = 237 then some 22 else none) else (if n = 239 then some 23 else none)) else (if n < 246 then (if n = 240 then some 24 else none) else (if n = 246 then some 25 else none))) else (if n < 256 then (if n < 255 then (if n = 252 then some 26 else none) else (if n = 255 then some 27 else none)) else (if n < 261 then (if n = 256 then some 28 else none) else (if n = 261 then some 29 else none)))))) else (if n < 304 then (if n < 289 then (if n < 270 then (if n < 264 then (if n = 262 then some 30 else none) else (if n < 265 then (if n = 264 then some 31 else none) else (if n = 265 then some 32 else none))) else (if n < 277 then (if n < 274 then (if n = 270 then some 33 else none) else (if n = 274 then some 34 else none)) else (if n < 278 then (if n = 277 then some 35 else none) else (if n = 278 then some 36 else none)))) else (if n < 296 then (if n < 292 then (if n < 290 then (if n = 289 then some 37 else none) else (if n = 290 then some 38 else none)) else (if n < 293 then (if n = 292 then some 39 else none) else (if n = 293 then some 40 else none))) else (if n < 299 then (if n < 297 then (if n = 296 then some 41 else none) else (if n = 297 then some 42 else none)) else (if n < 300 then (if n = 299 then some 43 else none) else (if n = 300 then some 44 else none))))) else (if n < 317 then (if n < 310 then (if n < 306 then (if n = 304 then some 45 else none) else (if n < 307 then (if n = 306 then some 46 else none) else (if n = 307 then some 47 else none))) else (if n < 314 then (if n < 311 then (if n = 310 then some 48 else none) else (if n = 311 then some 49 else none)) else (if n < 315 then (if n = 314 then some 50 else none) else (if n = 315 then some 51 else none)))) else (if n < 325 then (if n < 321 then (if n < 318 then (if n = 317 then some 52 else none) else (if n = 318 then some 53 else none)) else (if n < 323 then (if n = 321 then some 54 else none) else (if n = 323 then some 55 else none))) else (if n < 329 then (if n < 326 then (if n = 325 then some 56 else none) else (if n = 326 then some 57 else none)) else (if n < 330 then (if n = 329 then some 58 else none) else (if n = 330 then some 59 else none))))))
def rows : List ℕ := [164, 165, 170, 171, 174, 177, 178, 181, 185, 186, 188, 190, 191, 194, 195, 197, 199, 200, 214, 217, 230, 236, 237, 239, 240, 246, 252, 255, 256, 261, 262, 264, 265, 270, 274, 277, 278, 289, 290, 292, 293, 296, 297, 299, 300, 304, 306, 307, 310, 311, 314, 315, 317, 318, 321, 323, 325, 326, 329, 330]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g164
  · exact g165
  · exact g170
  · exact g171
  · exact g174
  · exact g177
  · exact g178
  · exact g181
  · exact g185
  · exact g186
  · exact g188
  · exact g190
  · exact g191
  · exact g194
  · exact g195
  · exact g197
  · exact g199
  · exact g200
  · exact g214
  · exact g217
  · exact g230
  · exact g236
  · exact g237
  · exact g239
  · exact g240
  · exact g246
  · exact g252
  · exact g255
  · exact g256
  · exact g261
  · exact g262
  · exact g264
  · exact g265
  · exact g270
  · exact g274
  · exact g277
  · exact g278
  · exact g289
  · exact g290
  · exact g292
  · exact g293
  · exact g296
  · exact g297
  · exact g299
  · exact g300
  · exact g304
  · exact g306
  · exact g307
  · exact g310
  · exact g311
  · exact g314
  · exact g315
  · exact g317
  · exact g318
  · exact g321
  · exact g323
  · exact g325
  · exact g326
  · exact g329
  · exact g330
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk1
