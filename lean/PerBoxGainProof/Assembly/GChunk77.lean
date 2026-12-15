import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK11338
import PerBoxGainProof.Gains.GK11339
import PerBoxGainProof.Gains.GK11341
import PerBoxGainProof.Gains.GK11343
import PerBoxGainProof.Gains.GK11354
import PerBoxGainProof.Gains.GK11359
import PerBoxGainProof.Gains.GK11361
import PerBoxGainProof.Gains.GK11366
import PerBoxGainProof.Gains.GK11371
import PerBoxGainProof.Gains.GK11372
import PerBoxGainProof.Gains.GK11374
import PerBoxGainProof.Gains.GK11375
import PerBoxGainProof.Gains.GK11378
import PerBoxGainProof.Gains.GK11379
import PerBoxGainProof.Gains.GK11381
import PerBoxGainProof.Gains.GK11382
import PerBoxGainProof.Gains.GK11385
import PerBoxGainProof.Gains.GK11391
import PerBoxGainProof.Gains.GK11392
import PerBoxGainProof.Gains.GK11451
import PerBoxGainProof.Gains.GK11452
import PerBoxGainProof.Gains.GK11454
import PerBoxGainProof.Gains.GK11455
import PerBoxGainProof.Gains.GK11458
import PerBoxGainProof.Gains.GK11461
import PerBoxGainProof.Gains.GK11466
import PerBoxGainProof.Gains.GK11469
import PerBoxGainProof.Gains.GK11477
import PerBoxGainProof.Gains.GK11478
import PerBoxGainProof.Gains.GK11480
import PerBoxGainProof.Gains.GK11485
import PerBoxGainProof.Gains.GK11487
import PerBoxGainProof.Gains.GK11488
import PerBoxGainProof.Gains.GK11490
import PerBoxGainProof.Gains.GK11492
import PerBoxGainProof.Gains.GK11496
import PerBoxGainProof.Gains.QKTQ11346Q32
import PerBoxGainProof.Gains.QKTQ11387Q32
import PerBoxGainProof.Gains.QKTQ11396Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ11404Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ11407Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ11410Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ11419Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ11432Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ11438Q32
import PerBoxGainProof.Floors.TQAt11345Q32
import PerBoxGainProof.Floors.TQAt11352Q32
import PerBoxGainProof.Floors.TQAt11353Q32
import PerBoxGainProof.Floors.TQAt11357Q32
import PerBoxGainProof.Floors.TQAt11358Q32
import PerBoxGainProof.Floors.TQAt11364Q32
import PerBoxGainProof.Floors.TQAt11365Q32
import PerBoxGainProof.Floors.TQAt11395Q32
import PerBoxGainProof.Floors.TQAt11403Q32
import PerBoxGainProof.Floors.TQAt11406Q32
import PerBoxGainProof.Floors.TQAt11413Q32
import PerBoxGainProof.Floors.TQAt11424Q32
import PerBoxGainProof.Floors.TQAt11434Q32
import PerBoxGainProof.Floors.TQAt11439Q32
import PerBoxGainProof.Floors.TQAt11441Q32
namespace BoxTrial.GChunk77
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g11338 : GainClaim 40 BoxTrial.GK11338.target := BoxTrial.GK11338.gain
theorem g11339 : GainClaim 40 BoxTrial.GK11339.target := BoxTrial.GK11339.gain
theorem g11341 : GainClaim 40 BoxTrial.GK11341.target := BoxTrial.GK11341.gain
theorem g11343 : GainClaim 40 BoxTrial.GK11343.target := BoxTrial.GK11343.gain
theorem g11345 : GainClaim 40 BoxTrial.TQ11345Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11345Q32.marginAt (by decide +kernel)
theorem g11346 : GainClaim 40 BoxTrial.QKTQ11346Q32.target := BoxTrial.QKTQ11346Q32.gain
theorem g11352 : GainClaim 40 BoxTrial.TQ11352Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11352Q32.marginAt (by decide +kernel)
theorem g11353 : GainClaim 40 BoxTrial.TQ11353Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11353Q32.marginAt (by decide +kernel)
theorem g11354 : GainClaim 40 BoxTrial.GK11354.target := BoxTrial.GK11354.gain
theorem g11357 : GainClaim 40 BoxTrial.TQ11357Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11357Q32.marginAt (by decide +kernel)
theorem g11358 : GainClaim 40 BoxTrial.TQ11358Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11358Q32.marginAt (by decide +kernel)
theorem g11359 : GainClaim 40 BoxTrial.GK11359.target := BoxTrial.GK11359.gain
theorem g11361 : GainClaim 40 BoxTrial.GK11361.target := BoxTrial.GK11361.gain
theorem g11364 : GainClaim 40 BoxTrial.TQ11364Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11364Q32.marginAt (by decide +kernel)
theorem g11365 : GainClaim 40 BoxTrial.TQ11365Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11365Q32.marginAt (by decide +kernel)
theorem g11366 : GainClaim 40 BoxTrial.GK11366.target := BoxTrial.GK11366.gain
theorem g11371 : GainClaim 40 BoxTrial.GK11371.target := BoxTrial.GK11371.gain
theorem g11372 : GainClaim 40 BoxTrial.GK11372.target := BoxTrial.GK11372.gain
theorem g11374 : GainClaim 40 BoxTrial.GK11374.target := BoxTrial.GK11374.gain
theorem g11375 : GainClaim 40 BoxTrial.GK11375.target := BoxTrial.GK11375.gain
theorem g11378 : GainClaim 40 BoxTrial.GK11378.target := BoxTrial.GK11378.gain
theorem g11379 : GainClaim 40 BoxTrial.GK11379.target := BoxTrial.GK11379.gain
theorem g11381 : GainClaim 40 BoxTrial.GK11381.target := BoxTrial.GK11381.gain
theorem g11382 : GainClaim 40 BoxTrial.GK11382.target := BoxTrial.GK11382.gain
theorem g11385 : GainClaim 40 BoxTrial.GK11385.target := BoxTrial.GK11385.gain
theorem g11387 : GainClaim 40 BoxTrial.QKTQ11387Q32.target := BoxTrial.QKTQ11387Q32.gain
theorem g11391 : GainClaim 40 BoxTrial.GK11391.target := BoxTrial.GK11391.gain
theorem g11392 : GainClaim 40 BoxTrial.GK11392.target := BoxTrial.GK11392.gain
theorem g11395 : GainClaim 40 BoxTrial.TQ11395Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11395Q32.marginAt (by decide +kernel)
theorem g11396 : GainClaim 40 BoxTrial.QKTQ11396Q32.target := BoxTrial.QKTQ11396Q32.gain
theorem g11403 : GainClaim 40 BoxTrial.TQ11403Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11403Q32.marginAt (by decide +kernel)
theorem g11404 : GainClaim 40 BoxTrial.TQ11404Q32.target := BoxTrial.TQ11404Q32.gain
theorem g11406 : GainClaim 40 BoxTrial.TQ11406Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11406Q32.marginAt (by decide +kernel)
theorem g11407 : GainClaim 40 BoxTrial.TQ11407Q32.target := BoxTrial.TQ11407Q32.gain
theorem g11410 : GainClaim 40 BoxTrial.TQ11410Q32.target := BoxTrial.TQ11410Q32.gain
theorem g11413 : GainClaim 40 BoxTrial.TQ11413Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11413Q32.marginAt (by decide +kernel)
theorem g11419 : GainClaim 40 BoxTrial.TQ11419Q32.target := BoxTrial.TQ11419Q32.gain
theorem g11424 : GainClaim 40 BoxTrial.TQ11424Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11424Q32.marginAt (by decide +kernel)
theorem g11432 : GainClaim 40 BoxTrial.TQ11432Q32.target := BoxTrial.TQ11432Q32.gain
theorem g11434 : GainClaim 40 BoxTrial.TQ11434Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11434Q32.marginAt (by decide +kernel)
theorem g11438 : GainClaim 40 BoxTrial.TQ11438Q32.target := BoxTrial.TQ11438Q32.gain
theorem g11439 : GainClaim 40 BoxTrial.TQ11439Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11439Q32.marginAt (by decide +kernel)
theorem g11441 : GainClaim 40 BoxTrial.TQ11441Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11441Q32.marginAt (by decide +kernel)
theorem g11451 : GainClaim 40 BoxTrial.GK11451.target := BoxTrial.GK11451.gain
theorem g11452 : GainClaim 40 BoxTrial.GK11452.target := BoxTrial.GK11452.gain
theorem g11454 : GainClaim 40 BoxTrial.GK11454.target := BoxTrial.GK11454.gain
theorem g11455 : GainClaim 40 BoxTrial.GK11455.target := BoxTrial.GK11455.gain
theorem g11458 : GainClaim 40 BoxTrial.GK11458.target := BoxTrial.GK11458.gain
theorem g11461 : GainClaim 40 BoxTrial.GK11461.target := BoxTrial.GK11461.gain
theorem g11466 : GainClaim 40 BoxTrial.GK11466.target := BoxTrial.GK11466.gain
theorem g11469 : GainClaim 40 BoxTrial.GK11469.target := BoxTrial.GK11469.gain
theorem g11477 : GainClaim 40 BoxTrial.GK11477.target := BoxTrial.GK11477.gain
theorem g11478 : GainClaim 40 BoxTrial.GK11478.target := BoxTrial.GK11478.gain
theorem g11480 : GainClaim 40 BoxTrial.GK11480.target := BoxTrial.GK11480.gain
theorem g11485 : GainClaim 40 BoxTrial.GK11485.target := BoxTrial.GK11485.gain
theorem g11487 : GainClaim 40 BoxTrial.GK11487.target := BoxTrial.GK11487.gain
theorem g11488 : GainClaim 40 BoxTrial.GK11488.target := BoxTrial.GK11488.gain
theorem g11490 : GainClaim 40 BoxTrial.GK11490.target := BoxTrial.GK11490.gain
theorem g11492 : GainClaim 40 BoxTrial.GK11492.target := BoxTrial.GK11492.gain
theorem g11496 : GainClaim 40 BoxTrial.GK11496.target := BoxTrial.GK11496.gain
def boxes : Fin 60 → Box := ![BoxTrial.GK11338.target, BoxTrial.GK11339.target, BoxTrial.GK11341.target, BoxTrial.GK11343.target, BoxTrial.TQ11345Q32.target, BoxTrial.QKTQ11346Q32.target, BoxTrial.TQ11352Q32.target, BoxTrial.TQ11353Q32.target, BoxTrial.GK11354.target, BoxTrial.TQ11357Q32.target, BoxTrial.TQ11358Q32.target, BoxTrial.GK11359.target, BoxTrial.GK11361.target, BoxTrial.TQ11364Q32.target, BoxTrial.TQ11365Q32.target, BoxTrial.GK11366.target, BoxTrial.GK11371.target, BoxTrial.GK11372.target, BoxTrial.GK11374.target, BoxTrial.GK11375.target, BoxTrial.GK11378.target, BoxTrial.GK11379.target, BoxTrial.GK11381.target, BoxTrial.GK11382.target, BoxTrial.GK11385.target, BoxTrial.QKTQ11387Q32.target, BoxTrial.GK11391.target, BoxTrial.GK11392.target, BoxTrial.TQ11395Q32.target, BoxTrial.QKTQ11396Q32.target, BoxTrial.TQ11403Q32.target, BoxTrial.TQ11404Q32.target, BoxTrial.TQ11406Q32.target, BoxTrial.TQ11407Q32.target, BoxTrial.TQ11410Q32.target, BoxTrial.TQ11413Q32.target, BoxTrial.TQ11419Q32.target, BoxTrial.TQ11424Q32.target, BoxTrial.TQ11432Q32.target, BoxTrial.TQ11434Q32.target, BoxTrial.TQ11438Q32.target, BoxTrial.TQ11439Q32.target, BoxTrial.TQ11441Q32.target, BoxTrial.GK11451.target, BoxTrial.GK11452.target, BoxTrial.GK11454.target, BoxTrial.GK11455.target, BoxTrial.GK11458.target, BoxTrial.GK11461.target, BoxTrial.GK11466.target, BoxTrial.GK11469.target, BoxTrial.GK11477.target, BoxTrial.GK11478.target, BoxTrial.GK11480.target, BoxTrial.GK11485.target, BoxTrial.GK11487.target, BoxTrial.GK11488.target, BoxTrial.GK11490.target, BoxTrial.GK11492.target, BoxTrial.GK11496.target]
def select (n : ℕ) : Option (Fin 60) := if n < 11403 then (if n < 11366 then (if n < 11353 then (if n < 11343 then (if n < 11339 then (if n = 11338 then some 0 else none) else (if n < 11341 then (if n = 11339 then some 1 else none) else (if n = 11341 then some 2 else none))) else (if n < 11346 then (if n < 11345 then (if n = 11343 then some 3 else none) else (if n = 11345 then some 4 else none)) else (if n < 11352 then (if n = 11346 then some 5 else none) else (if n = 11352 then some 6 else none)))) else (if n < 11359 then (if n < 11357 then (if n < 11354 then (if n = 11353 then some 7 else none) else (if n = 11354 then some 8 else none)) else (if n < 11358 then (if n = 11357 then some 9 else none) else (if n = 11358 then some 10 else none))) else (if n < 11364 then (if n < 11361 then (if n = 11359 then some 11 else none) else (if n = 11361 then some 12 else none)) else (if n < 11365 then (if n = 11364 then some 13 else none) else (if n = 11365 then some 14 else none))))) else (if n < 11381 then (if n < 11374 then (if n < 11371 then (if n = 11366 then some 15 else none) else (if n < 11372 then (if n = 11371 then some 16 else none) else (if n = 11372 then some 17 else none))) else (if n < 11378 then (if n < 11375 then (if n = 11374 then some 18 else none) else (if n = 11375 then some 19 else none)) else (if n < 11379 then (if n = 11378 then some 20 else none) else (if n = 11379 then some 21 else none)))) else (if n < 11391 then (if n < 11385 then (if n < 11382 then (if n = 11381 then some 22 else none) else (if n = 11382 then some 23 else none)) else (if n < 11387 then (if n = 11385 then some 24 else none) else (if n = 11387 then some 25 else none))) else (if n < 11395 then (if n < 11392 then (if n = 11391 then some 26 else none) else (if n = 11392 then some 27 else none)) else (if n < 11396 then (if n = 11395 then some 28 else none) else (if n = 11396 then some 29 else none)))))) else (if n < 11454 then (if n < 11424 then (if n < 11407 then (if n < 11404 then (if n = 11403 then some 30 else none) else (if n < 11406 then (if n = 11404 then some 31 else none) else (if n = 11406 then some 32 else none))) else (if n < 11413 then (if n < 11410 then (if n = 11407 then some 33 else none) else (if n = 11410 then some 34 else none)) else (if n < 11419 then (if n = 11413 then some 35 else none) else (if n = 11419 then some 36 else none)))) else (if n < 11439 then (if n < 11434 then (if n < 11432 then (if n = 11424 then some 37 else none) else (if n = 11432 then some 38 else none)) else (if n < 11438 then (if n = 11434 then some 39 else none) else (if n = 11438 then some 40 else none))) else (if n < 11451 then (if n < 11441 then (if n = 11439 then some 41 else none) else (if n = 11441 then some 42 else none)) else (if n < 11452 then (if n = 11451 then some 43 else none) else (if n = 11452 then some 44 else none))))) else (if n < 11478 then (if n < 11461 then (if n < 11455 then (if n = 11454 then some 45 else none) else (if n < 11458 then (if n = 11455 then some 46 else none) else (if n = 11458 then some 47 else none))) else (if n < 11469 then (if n < 11466 then (if n = 11461 then some 48 else none) else (if n = 11466 then some 49 else none)) else (if n < 11477 then (if n = 11469 then some 50 else none) else (if n = 11477 then some 51 else none)))) else (if n < 11488 then (if n < 11485 then (if n < 11480 then (if n = 11478 then some 52 else none) else (if n = 11480 then some 53 else none)) else (if n < 11487 then (if n = 11485 then some 54 else none) else (if n = 11487 then some 55 else none))) else (if n < 11492 then (if n < 11490 then (if n = 11488 then some 56 else none) else (if n = 11490 then some 57 else none)) else (if n < 11496 then (if n = 11492 then some 58 else none) else (if n = 11496 then some 59 else none))))))
def rows : List ℕ := [11338, 11339, 11341, 11343, 11345, 11346, 11352, 11353, 11354, 11357, 11358, 11359, 11361, 11364, 11365, 11366, 11371, 11372, 11374, 11375, 11378, 11379, 11381, 11382, 11385, 11387, 11391, 11392, 11395, 11396, 11403, 11404, 11406, 11407, 11410, 11413, 11419, 11424, 11432, 11434, 11438, 11439, 11441, 11451, 11452, 11454, 11455, 11458, 11461, 11466, 11469, 11477, 11478, 11480, 11485, 11487, 11488, 11490, 11492, 11496]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g11338
  · exact g11339
  · exact g11341
  · exact g11343
  · exact g11345
  · exact g11346
  · exact g11352
  · exact g11353
  · exact g11354
  · exact g11357
  · exact g11358
  · exact g11359
  · exact g11361
  · exact g11364
  · exact g11365
  · exact g11366
  · exact g11371
  · exact g11372
  · exact g11374
  · exact g11375
  · exact g11378
  · exact g11379
  · exact g11381
  · exact g11382
  · exact g11385
  · exact g11387
  · exact g11391
  · exact g11392
  · exact g11395
  · exact g11396
  · exact g11403
  · exact g11404
  · exact g11406
  · exact g11407
  · exact g11410
  · exact g11413
  · exact g11419
  · exact g11424
  · exact g11432
  · exact g11434
  · exact g11438
  · exact g11439
  · exact g11441
  · exact g11451
  · exact g11452
  · exact g11454
  · exact g11455
  · exact g11458
  · exact g11461
  · exact g11466
  · exact g11469
  · exact g11477
  · exact g11478
  · exact g11480
  · exact g11485
  · exact g11487
  · exact g11488
  · exact g11490
  · exact g11492
  · exact g11496
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk77
