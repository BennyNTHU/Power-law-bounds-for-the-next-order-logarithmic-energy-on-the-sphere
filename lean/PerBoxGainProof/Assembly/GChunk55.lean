import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK8302
import PerBoxGainProof.Gains.GK8314
import PerBoxGainProof.Gains.GK8348
import PerBoxGainProof.Floors.TAt8315
import PerBoxGainProof.Floors.VAt_c059
import PerBoxGainProof.Floors.VAt_c060
namespace BoxTrial.GChunk55
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g8301 : GainClaim 40 BoxTrial.VBox8301.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8301 (by decide +kernel)
theorem g8302 : GainClaim 40 BoxTrial.GK8302.target := BoxTrial.GK8302.gain
theorem g8304 : GainClaim 40 BoxTrial.VBox8304.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8304 (by decide +kernel)
theorem g8306 : GainClaim 40 BoxTrial.VBox8306.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8306 (by decide +kernel)
theorem g8308 : GainClaim 40 BoxTrial.VBox8308.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8308 (by decide +kernel)
theorem g8309 : GainClaim 40 BoxTrial.VBox8309.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8309 (by decide +kernel)
theorem g8312 : GainClaim 40 BoxTrial.VBox8312.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8312 (by decide +kernel)
theorem g8314 : GainClaim 40 BoxTrial.GK8314.target := BoxTrial.GK8314.gain
theorem g8315 : GainClaim 40 BoxTrial.T8315.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8315.marginAt (by decide +kernel)
theorem g8317 : GainClaim 40 BoxTrial.VBox8317.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8317 (by decide +kernel)
theorem g8320 : GainClaim 40 BoxTrial.VBox8320.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8320 (by decide +kernel)
theorem g8321 : GainClaim 40 BoxTrial.VBox8321.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8321 (by decide +kernel)
theorem g8323 : GainClaim 40 BoxTrial.VBox8323.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8323 (by decide +kernel)
theorem g8324 : GainClaim 40 BoxTrial.VBox8324.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8324 (by decide +kernel)
theorem g8329 : GainClaim 40 BoxTrial.VBox8329.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8329 (by decide +kernel)
theorem g8331 : GainClaim 40 BoxTrial.VBox8331.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8331 (by decide +kernel)
theorem g8332 : GainClaim 40 BoxTrial.VBox8332.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8332 (by decide +kernel)
theorem g8335 : GainClaim 40 BoxTrial.VBox8335.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8335 (by decide +kernel)
theorem g8336 : GainClaim 40 BoxTrial.VBox8336.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8336 (by decide +kernel)
theorem g8338 : GainClaim 40 BoxTrial.VBox8338.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8338 (by decide +kernel)
theorem g8339 : GainClaim 40 BoxTrial.VBox8339.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8339 (by decide +kernel)
theorem g8343 : GainClaim 40 BoxTrial.VBox8343.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8343 (by decide +kernel)
theorem g8344 : GainClaim 40 BoxTrial.VBox8344.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8344 (by decide +kernel)
theorem g8346 : GainClaim 40 BoxTrial.VBox8346.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c059.marginAt_8346 (by decide +kernel)
theorem g8348 : GainClaim 40 BoxTrial.GK8348.target := BoxTrial.GK8348.gain
theorem g8349 : GainClaim 40 BoxTrial.VBox8349.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8349 (by decide +kernel)
theorem g8352 : GainClaim 40 BoxTrial.VBox8352.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8352 (by decide +kernel)
theorem g8353 : GainClaim 40 BoxTrial.VBox8353.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8353 (by decide +kernel)
theorem g8355 : GainClaim 40 BoxTrial.VBox8355.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8355 (by decide +kernel)
theorem g8357 : GainClaim 40 BoxTrial.VBox8357.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8357 (by decide +kernel)
theorem g8358 : GainClaim 40 BoxTrial.VBox8358.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8358 (by decide +kernel)
theorem g8363 : GainClaim 40 BoxTrial.VBox8363.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8363 (by decide +kernel)
theorem g8364 : GainClaim 40 BoxTrial.VBox8364.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8364 (by decide +kernel)
theorem g8366 : GainClaim 40 BoxTrial.VBox8366.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8366 (by decide +kernel)
theorem g8367 : GainClaim 40 BoxTrial.VBox8367.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8367 (by decide +kernel)
theorem g8370 : GainClaim 40 BoxTrial.VBox8370.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8370 (by decide +kernel)
theorem g8371 : GainClaim 40 BoxTrial.VBox8371.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8371 (by decide +kernel)
theorem g8373 : GainClaim 40 BoxTrial.VBox8373.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8373 (by decide +kernel)
theorem g8374 : GainClaim 40 BoxTrial.VBox8374.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8374 (by decide +kernel)
theorem g8378 : GainClaim 40 BoxTrial.VBox8378.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8378 (by decide +kernel)
theorem g8381 : GainClaim 40 BoxTrial.VBox8381.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8381 (by decide +kernel)
theorem g8382 : GainClaim 40 BoxTrial.VBox8382.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8382 (by decide +kernel)
theorem g8384 : GainClaim 40 BoxTrial.VBox8384.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8384 (by decide +kernel)
theorem g8385 : GainClaim 40 BoxTrial.VBox8385.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8385 (by decide +kernel)
theorem g8388 : GainClaim 40 BoxTrial.VBox8388.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8388 (by decide +kernel)
theorem g8389 : GainClaim 40 BoxTrial.VBox8389.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8389 (by decide +kernel)
theorem g8392 : GainClaim 40 BoxTrial.VBox8392.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8392 (by decide +kernel)
theorem g8393 : GainClaim 40 BoxTrial.VBox8393.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8393 (by decide +kernel)
theorem g8395 : GainClaim 40 BoxTrial.VBox8395.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8395 (by decide +kernel)
theorem g8396 : GainClaim 40 BoxTrial.VBox8396.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8396 (by decide +kernel)
theorem g8400 : GainClaim 40 BoxTrial.VBox8400.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8400 (by decide +kernel)
theorem g8401 : GainClaim 40 BoxTrial.VBox8401.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8401 (by decide +kernel)
theorem g8404 : GainClaim 40 BoxTrial.VBox8404.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8404 (by decide +kernel)
theorem g8405 : GainClaim 40 BoxTrial.VBox8405.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8405 (by decide +kernel)
theorem g8407 : GainClaim 40 BoxTrial.VBox8407.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8407 (by decide +kernel)
theorem g8408 : GainClaim 40 BoxTrial.VBox8408.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8408 (by decide +kernel)
theorem g8411 : GainClaim 40 BoxTrial.VBox8411.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8411 (by decide +kernel)
theorem g8412 : GainClaim 40 BoxTrial.VBox8412.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8412 (by decide +kernel)
theorem g8415 : GainClaim 40 BoxTrial.VBox8415.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8415 (by decide +kernel)
theorem g8416 : GainClaim 40 BoxTrial.VBox8416.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c060.marginAt_8416 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VBox8301.target, BoxTrial.GK8302.target, BoxTrial.VBox8304.target, BoxTrial.VBox8306.target, BoxTrial.VBox8308.target, BoxTrial.VBox8309.target, BoxTrial.VBox8312.target, BoxTrial.GK8314.target, BoxTrial.T8315.target, BoxTrial.VBox8317.target, BoxTrial.VBox8320.target, BoxTrial.VBox8321.target, BoxTrial.VBox8323.target, BoxTrial.VBox8324.target, BoxTrial.VBox8329.target, BoxTrial.VBox8331.target, BoxTrial.VBox8332.target, BoxTrial.VBox8335.target, BoxTrial.VBox8336.target, BoxTrial.VBox8338.target, BoxTrial.VBox8339.target, BoxTrial.VBox8343.target, BoxTrial.VBox8344.target, BoxTrial.VBox8346.target, BoxTrial.GK8348.target, BoxTrial.VBox8349.target, BoxTrial.VBox8352.target, BoxTrial.VBox8353.target, BoxTrial.VBox8355.target, BoxTrial.VBox8357.target, BoxTrial.VBox8358.target, BoxTrial.VBox8363.target, BoxTrial.VBox8364.target, BoxTrial.VBox8366.target, BoxTrial.VBox8367.target, BoxTrial.VBox8370.target, BoxTrial.VBox8371.target, BoxTrial.VBox8373.target, BoxTrial.VBox8374.target, BoxTrial.VBox8378.target, BoxTrial.VBox8381.target, BoxTrial.VBox8382.target, BoxTrial.VBox8384.target, BoxTrial.VBox8385.target, BoxTrial.VBox8388.target, BoxTrial.VBox8389.target, BoxTrial.VBox8392.target, BoxTrial.VBox8393.target, BoxTrial.VBox8395.target, BoxTrial.VBox8396.target, BoxTrial.VBox8400.target, BoxTrial.VBox8401.target, BoxTrial.VBox8404.target, BoxTrial.VBox8405.target, BoxTrial.VBox8407.target, BoxTrial.VBox8408.target, BoxTrial.VBox8411.target, BoxTrial.VBox8412.target, BoxTrial.VBox8415.target, BoxTrial.VBox8416.target]
def select (n : ℕ) : Option (Fin 60) := if n < 8358 then (if n < 8331 then (if n < 8314 then (if n < 8306 then (if n < 8302 then (if n = 8301 then some 0 else none) else (if n < 8304 then (if n = 8302 then some 1 else none) else (if n = 8304 then some 2 else none))) else (if n < 8309 then (if n < 8308 then (if n = 8306 then some 3 else none) else (if n = 8308 then some 4 else none)) else (if n < 8312 then (if n = 8309 then some 5 else none) else (if n = 8312 then some 6 else none)))) else (if n < 8321 then (if n < 8317 then (if n < 8315 then (if n = 8314 then some 7 else none) else (if n = 8315 then some 8 else none)) else (if n < 8320 then (if n = 8317 then some 9 else none) else (if n = 8320 then some 10 else none))) else (if n < 8324 then (if n < 8323 then (if n = 8321 then some 11 else none) else (if n = 8323 then some 12 else none)) else (if n < 8329 then (if n = 8324 then some 13 else none) else (if n = 8329 then some 14 else none))))) else (if n < 8344 then (if n < 8336 then (if n < 8332 then (if n = 8331 then some 15 else none) else (if n < 8335 then (if n = 8332 then some 16 else none) else (if n = 8335 then some 17 else none))) else (if n < 8339 then (if n < 8338 then (if n = 8336 then some 18 else none) else (if n = 8338 then some 19 else none)) else (if n < 8343 then (if n = 8339 then some 20 else none) else (if n = 8343 then some 21 else none)))) else (if n < 8352 then (if n < 8348 then (if n < 8346 then (if n = 8344 then some 22 else none) else (if n = 8346 then some 23 else none)) else (if n < 8349 then (if n = 8348 then some 24 else none) else (if n = 8349 then some 25 else none))) else (if n < 8355 then (if n < 8353 then (if n = 8352 then some 26 else none) else (if n = 8353 then some 27 else none)) else (if n < 8357 then (if n = 8355 then some 28 else none) else (if n = 8357 then some 29 else none)))))) else (if n < 8389 then (if n < 8373 then (if n < 8366 then (if n < 8363 then (if n = 8358 then some 30 else none) else (if n < 8364 then (if n = 8363 then some 31 else none) else (if n = 8364 then some 32 else none))) else (if n < 8370 then (if n < 8367 then (if n = 8366 then some 33 else none) else (if n = 8367 then some 34 else none)) else (if n < 8371 then (if n = 8370 then some 35 else none) else (if n = 8371 then some 36 else none)))) else (if n < 8382 then (if n < 8378 then (if n < 8374 then (if n = 8373 then some 37 else none) else (if n = 8374 then some 38 else none)) else (if n < 8381 then (if n = 8378 then some 39 else none) else (if n = 8381 then some 40 else none))) else (if n < 8385 then (if n < 8384 then (if n = 8382 then some 41 else none) else (if n = 8384 then some 42 else none)) else (if n < 8388 then (if n = 8385 then some 43 else none) else (if n = 8388 then some 44 else none))))) else (if n < 8404 then (if n < 8395 then (if n < 8392 then (if n = 8389 then some 45 else none) else (if n < 8393 then (if n = 8392 then some 46 else none) else (if n = 8393 then some 47 else none))) else (if n < 8400 then (if n < 8396 then (if n = 8395 then some 48 else none) else (if n = 8396 then some 49 else none)) else (if n < 8401 then (if n = 8400 then some 50 else none) else (if n = 8401 then some 51 else none)))) else (if n < 8411 then (if n < 8407 then (if n < 8405 then (if n = 8404 then some 52 else none) else (if n = 8405 then some 53 else none)) else (if n < 8408 then (if n = 8407 then some 54 else none) else (if n = 8408 then some 55 else none))) else (if n < 8415 then (if n < 8412 then (if n = 8411 then some 56 else none) else (if n = 8412 then some 57 else none)) else (if n < 8416 then (if n = 8415 then some 58 else none) else (if n = 8416 then some 59 else none))))))
def rows : List ℕ := [8301, 8302, 8304, 8306, 8308, 8309, 8312, 8314, 8315, 8317, 8320, 8321, 8323, 8324, 8329, 8331, 8332, 8335, 8336, 8338, 8339, 8343, 8344, 8346, 8348, 8349, 8352, 8353, 8355, 8357, 8358, 8363, 8364, 8366, 8367, 8370, 8371, 8373, 8374, 8378, 8381, 8382, 8384, 8385, 8388, 8389, 8392, 8393, 8395, 8396, 8400, 8401, 8404, 8405, 8407, 8408, 8411, 8412, 8415, 8416]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g8301
  · exact g8302
  · exact g8304
  · exact g8306
  · exact g8308
  · exact g8309
  · exact g8312
  · exact g8314
  · exact g8315
  · exact g8317
  · exact g8320
  · exact g8321
  · exact g8323
  · exact g8324
  · exact g8329
  · exact g8331
  · exact g8332
  · exact g8335
  · exact g8336
  · exact g8338
  · exact g8339
  · exact g8343
  · exact g8344
  · exact g8346
  · exact g8348
  · exact g8349
  · exact g8352
  · exact g8353
  · exact g8355
  · exact g8357
  · exact g8358
  · exact g8363
  · exact g8364
  · exact g8366
  · exact g8367
  · exact g8370
  · exact g8371
  · exact g8373
  · exact g8374
  · exact g8378
  · exact g8381
  · exact g8382
  · exact g8384
  · exact g8385
  · exact g8388
  · exact g8389
  · exact g8392
  · exact g8393
  · exact g8395
  · exact g8396
  · exact g8400
  · exact g8401
  · exact g8404
  · exact g8405
  · exact g8407
  · exact g8408
  · exact g8411
  · exact g8412
  · exact g8415
  · exact g8416
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk55
