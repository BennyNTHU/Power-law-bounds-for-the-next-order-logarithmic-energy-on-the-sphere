import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK16355
import PerBoxGainProof.Gains.GK16356
import PerBoxGainProof.Gains.GK16360
import PerBoxGainProof.Gains.GK16365
import PerBoxGainProof.Gains.GK16366
import PerBoxGainProof.Gains.GK16368
import PerBoxGainProof.Gains.GK16381
import PerBoxGainProof.Gains.GK16399
import PerBoxGainProof.Gains.GK16402
import PerBoxGainProof.Gains.GK16403
import PerBoxGainProof.Gains.GK16406
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16352
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16353
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16378
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16400
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16412
import PerBoxGainProof.Enclosures.QMBoxes.TQ16494Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16496Q32
import PerBoxGainProof.Floors.TQAt16493Q32
import PerBoxGainProof.Floors.VAt_c099
import PerBoxGainProof.Floors.VAt_c100
namespace BoxTrial.GChunk109
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g16349 : GainClaim 40 BoxTrial.VBox16349.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16349 (by decide +kernel)
theorem g16352 : GainClaim 40 BoxTrial.T16352.target := BoxTrial.T16352.gain
theorem g16353 : GainClaim 40 BoxTrial.T16353.target := BoxTrial.T16353.gain
theorem g16355 : GainClaim 40 BoxTrial.GK16355.target := BoxTrial.GK16355.gain
theorem g16356 : GainClaim 40 BoxTrial.GK16356.target := BoxTrial.GK16356.gain
theorem g16360 : GainClaim 40 BoxTrial.GK16360.target := BoxTrial.GK16360.gain
theorem g16361 : GainClaim 40 BoxTrial.VBox16361.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16361 (by decide +kernel)
theorem g16362 : GainClaim 40 BoxTrial.VBox16362.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16362 (by decide +kernel)
theorem g16365 : GainClaim 40 BoxTrial.GK16365.target := BoxTrial.GK16365.gain
theorem g16366 : GainClaim 40 BoxTrial.GK16366.target := BoxTrial.GK16366.gain
theorem g16368 : GainClaim 40 BoxTrial.GK16368.target := BoxTrial.GK16368.gain
theorem g16374 : GainClaim 40 BoxTrial.VBox16374.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16374 (by decide +kernel)
theorem g16375 : GainClaim 40 BoxTrial.VBox16375.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16375 (by decide +kernel)
theorem g16378 : GainClaim 40 BoxTrial.T16378.target := BoxTrial.T16378.gain
theorem g16379 : GainClaim 40 BoxTrial.VBox16379.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16379 (by decide +kernel)
theorem g16381 : GainClaim 40 BoxTrial.GK16381.target := BoxTrial.GK16381.gain
theorem g16382 : GainClaim 40 BoxTrial.VBox16382.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16382 (by decide +kernel)
theorem g16385 : GainClaim 40 BoxTrial.VBox16385.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16385 (by decide +kernel)
theorem g16386 : GainClaim 40 BoxTrial.VBox16386.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16386 (by decide +kernel)
theorem g16389 : GainClaim 40 BoxTrial.VBox16389.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16389 (by decide +kernel)
theorem g16390 : GainClaim 40 BoxTrial.VBox16390.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16390 (by decide +kernel)
theorem g16392 : GainClaim 40 BoxTrial.VBox16392.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16392 (by decide +kernel)
theorem g16393 : GainClaim 40 BoxTrial.VBox16393.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16393 (by decide +kernel)
theorem g16399 : GainClaim 40 BoxTrial.GK16399.target := BoxTrial.GK16399.gain
theorem g16400 : GainClaim 40 BoxTrial.T16400.target := BoxTrial.T16400.gain
theorem g16402 : GainClaim 40 BoxTrial.GK16402.target := BoxTrial.GK16402.gain
theorem g16403 : GainClaim 40 BoxTrial.GK16403.target := BoxTrial.GK16403.gain
theorem g16406 : GainClaim 40 BoxTrial.GK16406.target := BoxTrial.GK16406.gain
theorem g16412 : GainClaim 40 BoxTrial.T16412.target := BoxTrial.T16412.gain
theorem g16420 : GainClaim 40 BoxTrial.VBox16420.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16420 (by decide +kernel)
theorem g16421 : GainClaim 40 BoxTrial.VBox16421.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16421 (by decide +kernel)
theorem g16422 : GainClaim 40 BoxTrial.VBox16422.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16422 (by decide +kernel)
theorem g16430 : GainClaim 40 BoxTrial.VBox16430.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16430 (by decide +kernel)
theorem g16431 : GainClaim 40 BoxTrial.VBox16431.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16431 (by decide +kernel)
theorem g16433 : GainClaim 40 BoxTrial.VBox16433.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16433 (by decide +kernel)
theorem g16434 : GainClaim 40 BoxTrial.VBox16434.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16434 (by decide +kernel)
theorem g16437 : GainClaim 40 BoxTrial.VBox16437.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16437 (by decide +kernel)
theorem g16438 : GainClaim 40 BoxTrial.VBox16438.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16438 (by decide +kernel)
theorem g16440 : GainClaim 40 BoxTrial.VBox16440.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16440 (by decide +kernel)
theorem g16441 : GainClaim 40 BoxTrial.VBox16441.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16441 (by decide +kernel)
theorem g16446 : GainClaim 40 BoxTrial.VBox16446.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16446 (by decide +kernel)
theorem g16447 : GainClaim 40 BoxTrial.VBox16447.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16447 (by decide +kernel)
theorem g16450 : GainClaim 40 BoxTrial.VBox16450.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16450 (by decide +kernel)
theorem g16451 : GainClaim 40 BoxTrial.VBox16451.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16451 (by decide +kernel)
theorem g16452 : GainClaim 40 BoxTrial.VBox16452.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16452 (by decide +kernel)
theorem g16455 : GainClaim 40 BoxTrial.VBox16455.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16455 (by decide +kernel)
theorem g16456 : GainClaim 40 BoxTrial.VBox16456.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16456 (by decide +kernel)
theorem g16460 : GainClaim 40 BoxTrial.VBox16460.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16460 (by decide +kernel)
theorem g16462 : GainClaim 40 BoxTrial.VBox16462.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16462 (by decide +kernel)
theorem g16463 : GainClaim 40 BoxTrial.VBox16463.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16463 (by decide +kernel)
theorem g16465 : GainClaim 40 BoxTrial.VBox16465.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16465 (by decide +kernel)
theorem g16471 : GainClaim 40 BoxTrial.VBox16471.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16471 (by decide +kernel)
theorem g16472 : GainClaim 40 BoxTrial.VBox16472.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16472 (by decide +kernel)
theorem g16474 : GainClaim 40 BoxTrial.VBox16474.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16474 (by decide +kernel)
theorem g16478 : GainClaim 40 BoxTrial.VBox16478.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16478 (by decide +kernel)
theorem g16479 : GainClaim 40 BoxTrial.VBox16479.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16479 (by decide +kernel)
theorem g16481 : GainClaim 40 BoxTrial.VBox16481.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16481 (by decide +kernel)
theorem g16493 : GainClaim 40 BoxTrial.TQ16493Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16493Q32.marginAt (by decide +kernel)
theorem g16494 : GainClaim 40 BoxTrial.TQ16494Q32.target := BoxTrial.TQ16494Q32.gain
theorem g16496 : GainClaim 40 BoxTrial.TQ16496Q32.target := BoxTrial.TQ16496Q32.gain
def boxes : Fin 60 → Box := ![BoxTrial.VBox16349.target, BoxTrial.T16352.target, BoxTrial.T16353.target, BoxTrial.GK16355.target, BoxTrial.GK16356.target, BoxTrial.GK16360.target, BoxTrial.VBox16361.target, BoxTrial.VBox16362.target, BoxTrial.GK16365.target, BoxTrial.GK16366.target, BoxTrial.GK16368.target, BoxTrial.VBox16374.target, BoxTrial.VBox16375.target, BoxTrial.T16378.target, BoxTrial.VBox16379.target, BoxTrial.GK16381.target, BoxTrial.VBox16382.target, BoxTrial.VBox16385.target, BoxTrial.VBox16386.target, BoxTrial.VBox16389.target, BoxTrial.VBox16390.target, BoxTrial.VBox16392.target, BoxTrial.VBox16393.target, BoxTrial.GK16399.target, BoxTrial.T16400.target, BoxTrial.GK16402.target, BoxTrial.GK16403.target, BoxTrial.GK16406.target, BoxTrial.T16412.target, BoxTrial.VBox16420.target, BoxTrial.VBox16421.target, BoxTrial.VBox16422.target, BoxTrial.VBox16430.target, BoxTrial.VBox16431.target, BoxTrial.VBox16433.target, BoxTrial.VBox16434.target, BoxTrial.VBox16437.target, BoxTrial.VBox16438.target, BoxTrial.VBox16440.target, BoxTrial.VBox16441.target, BoxTrial.VBox16446.target, BoxTrial.VBox16447.target, BoxTrial.VBox16450.target, BoxTrial.VBox16451.target, BoxTrial.VBox16452.target, BoxTrial.VBox16455.target, BoxTrial.VBox16456.target, BoxTrial.VBox16460.target, BoxTrial.VBox16462.target, BoxTrial.VBox16463.target, BoxTrial.VBox16465.target, BoxTrial.VBox16471.target, BoxTrial.VBox16472.target, BoxTrial.VBox16474.target, BoxTrial.VBox16478.target, BoxTrial.VBox16479.target, BoxTrial.VBox16481.target, BoxTrial.TQ16493Q32.target, BoxTrial.TQ16494Q32.target, BoxTrial.TQ16496Q32.target]
def select (n : ℕ) : Option (Fin 60) := if n < 16421 then (if n < 16381 then (if n < 16362 then (if n < 16355 then (if n < 16352 then (if n = 16349 then some 0 else none) else (if n < 16353 then (if n = 16352 then some 1 else none) else (if n = 16353 then some 2 else none))) else (if n < 16360 then (if n < 16356 then (if n = 16355 then some 3 else none) else (if n = 16356 then some 4 else none)) else (if n < 16361 then (if n = 16360 then some 5 else none) else (if n = 16361 then some 6 else none)))) else (if n < 16374 then (if n < 16366 then (if n < 16365 then (if n = 16362 then some 7 else none) else (if n = 16365 then some 8 else none)) else (if n < 16368 then (if n = 16366 then some 9 else none) else (if n = 16368 then some 10 else none))) else (if n < 16378 then (if n < 16375 then (if n = 16374 then some 11 else none) else (if n = 16375 then some 12 else none)) else (if n < 16379 then (if n = 16378 then some 13 else none) else (if n = 16379 then some 14 else none))))) else (if n < 16393 then (if n < 16386 then (if n < 16382 then (if n = 16381 then some 15 else none) else (if n < 16385 then (if n = 16382 then some 16 else none) else (if n = 16385 then some 17 else none))) else (if n < 16390 then (if n < 16389 then (if n = 16386 then some 18 else none) else (if n = 16389 then some 19 else none)) else (if n < 16392 then (if n = 16390 then some 20 else none) else (if n = 16392 then some 21 else none)))) else (if n < 16403 then (if n < 16400 then (if n < 16399 then (if n = 16393 then some 22 else none) else (if n = 16399 then some 23 else none)) else (if n < 16402 then (if n = 16400 then some 24 else none) else (if n = 16402 then some 25 else none))) else (if n < 16412 then (if n < 16406 then (if n = 16403 then some 26 else none) else (if n = 16406 then some 27 else none)) else (if n < 16420 then (if n = 16412 then some 28 else none) else (if n = 16420 then some 29 else none)))))) else (if n < 16455 then (if n < 16438 then (if n < 16431 then (if n < 16422 then (if n = 16421 then some 30 else none) else (if n < 16430 then (if n = 16422 then some 31 else none) else (if n = 16430 then some 32 else none))) else (if n < 16434 then (if n < 16433 then (if n = 16431 then some 33 else none) else (if n = 16433 then some 34 else none)) else (if n < 16437 then (if n = 16434 then some 35 else none) else (if n = 16437 then some 36 else none)))) else (if n < 16447 then (if n < 16441 then (if n < 16440 then (if n = 16438 then some 37 else none) else (if n = 16440 then some 38 else none)) else (if n < 16446 then (if n = 16441 then some 39 else none) else (if n = 16446 then some 40 else none))) else (if n < 16451 then (if n < 16450 then (if n = 16447 then some 41 else none) else (if n = 16450 then some 42 else none)) else (if n < 16452 then (if n = 16451 then some 43 else none) else (if n = 16452 then some 44 else none))))) else (if n < 16472 then (if n < 16462 then (if n < 16456 then (if n = 16455 then some 45 else none) else (if n < 16460 then (if n = 16456 then some 46 else none) else (if n = 16460 then some 47 else none))) else (if n < 16465 then (if n < 16463 then (if n = 16462 then some 48 else none) else (if n = 16463 then some 49 else none)) else (if n < 16471 then (if n = 16465 then some 50 else none) else (if n = 16471 then some 51 else none)))) else (if n < 16481 then (if n < 16478 then (if n < 16474 then (if n = 16472 then some 52 else none) else (if n = 16474 then some 53 else none)) else (if n < 16479 then (if n = 16478 then some 54 else none) else (if n = 16479 then some 55 else none))) else (if n < 16494 then (if n < 16493 then (if n = 16481 then some 56 else none) else (if n = 16493 then some 57 else none)) else (if n < 16496 then (if n = 16494 then some 58 else none) else (if n = 16496 then some 59 else none))))))
def rows : List ℕ := [16349, 16352, 16353, 16355, 16356, 16360, 16361, 16362, 16365, 16366, 16368, 16374, 16375, 16378, 16379, 16381, 16382, 16385, 16386, 16389, 16390, 16392, 16393, 16399, 16400, 16402, 16403, 16406, 16412, 16420, 16421, 16422, 16430, 16431, 16433, 16434, 16437, 16438, 16440, 16441, 16446, 16447, 16450, 16451, 16452, 16455, 16456, 16460, 16462, 16463, 16465, 16471, 16472, 16474, 16478, 16479, 16481, 16493, 16494, 16496]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g16349
  · exact g16352
  · exact g16353
  · exact g16355
  · exact g16356
  · exact g16360
  · exact g16361
  · exact g16362
  · exact g16365
  · exact g16366
  · exact g16368
  · exact g16374
  · exact g16375
  · exact g16378
  · exact g16379
  · exact g16381
  · exact g16382
  · exact g16385
  · exact g16386
  · exact g16389
  · exact g16390
  · exact g16392
  · exact g16393
  · exact g16399
  · exact g16400
  · exact g16402
  · exact g16403
  · exact g16406
  · exact g16412
  · exact g16420
  · exact g16421
  · exact g16422
  · exact g16430
  · exact g16431
  · exact g16433
  · exact g16434
  · exact g16437
  · exact g16438
  · exact g16440
  · exact g16441
  · exact g16446
  · exact g16447
  · exact g16450
  · exact g16451
  · exact g16452
  · exact g16455
  · exact g16456
  · exact g16460
  · exact g16462
  · exact g16463
  · exact g16465
  · exact g16471
  · exact g16472
  · exact g16474
  · exact g16478
  · exact g16479
  · exact g16481
  · exact g16493
  · exact g16494
  · exact g16496
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk109
