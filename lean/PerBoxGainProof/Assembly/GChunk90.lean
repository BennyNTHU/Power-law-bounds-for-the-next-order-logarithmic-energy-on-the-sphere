import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK13372
import PerBoxGainProof.Gains.GK13415
import PerBoxGainProof.Gains.GK13433
import PerBoxGainProof.Gains.GK13449
import PerBoxGainProof.Gains.GK13469
import PerBoxGainProof.Gains.GK13470
import PerBoxGainProof.Gains.GK13482
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13407
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13450
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13535
import PerBoxGainProof.Floors.TAt13400
import PerBoxGainProof.Floors.TAt13406
import PerBoxGainProof.Floors.TAt13410
import PerBoxGainProof.Floors.TAt13411
import PerBoxGainProof.Floors.TAt13413
import PerBoxGainProof.Floors.TAt13472
import PerBoxGainProof.Floors.TAt13473
import PerBoxGainProof.Floors.TAt13476
import PerBoxGainProof.Floors.VAt_c091
import PerBoxGainProof.Floors.VAt_c092
namespace BoxTrial.GChunk90
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g13341 : GainClaim 40 BoxTrial.VBox13341.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13341 (by decide +kernel)
theorem g13345 : GainClaim 40 BoxTrial.VBox13345.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13345 (by decide +kernel)
theorem g13346 : GainClaim 40 BoxTrial.VBox13346.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13346 (by decide +kernel)
theorem g13348 : GainClaim 40 BoxTrial.VBox13348.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13348 (by decide +kernel)
theorem g13349 : GainClaim 40 BoxTrial.VBox13349.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13349 (by decide +kernel)
theorem g13352 : GainClaim 40 BoxTrial.VBox13352.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13352 (by decide +kernel)
theorem g13353 : GainClaim 40 BoxTrial.VBox13353.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13353 (by decide +kernel)
theorem g13355 : GainClaim 40 BoxTrial.VBox13355.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13355 (by decide +kernel)
theorem g13361 : GainClaim 40 BoxTrial.VBox13361.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13361 (by decide +kernel)
theorem g13363 : GainClaim 40 BoxTrial.VBox13363.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13363 (by decide +kernel)
theorem g13364 : GainClaim 40 BoxTrial.VBox13364.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13364 (by decide +kernel)
theorem g13366 : GainClaim 40 BoxTrial.VBox13366.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13366 (by decide +kernel)
theorem g13368 : GainClaim 40 BoxTrial.VBox13368.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13368 (by decide +kernel)
theorem g13369 : GainClaim 40 BoxTrial.VBox13369.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13369 (by decide +kernel)
theorem g13372 : GainClaim 40 BoxTrial.GK13372.target := BoxTrial.GK13372.gain
theorem g13374 : GainClaim 40 BoxTrial.VBox13374.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13374 (by decide +kernel)
theorem g13376 : GainClaim 40 BoxTrial.VBox13376.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13376 (by decide +kernel)
theorem g13377 : GainClaim 40 BoxTrial.VBox13377.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13377 (by decide +kernel)
theorem g13380 : GainClaim 40 BoxTrial.VBox13380.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13380 (by decide +kernel)
theorem g13381 : GainClaim 40 BoxTrial.VBox13381.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13381 (by decide +kernel)
theorem g13387 : GainClaim 40 BoxTrial.VBox13387.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13387 (by decide +kernel)
theorem g13388 : GainClaim 40 BoxTrial.VBox13388.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13388 (by decide +kernel)
theorem g13397 : GainClaim 40 BoxTrial.VBox13397.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13397 (by decide +kernel)
theorem g13398 : GainClaim 40 BoxTrial.VBox13398.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c091.marginAt_13398 (by decide +kernel)
theorem g13400 : GainClaim 40 BoxTrial.T13400.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13400.marginAt (by decide +kernel)
theorem g13402 : GainClaim 40 BoxTrial.VBox13402.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13402 (by decide +kernel)
theorem g13403 : GainClaim 40 BoxTrial.VBox13403.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13403 (by decide +kernel)
theorem g13406 : GainClaim 40 BoxTrial.T13406.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13406.marginAt (by decide +kernel)
theorem g13407 : GainClaim 40 BoxTrial.T13407.target := BoxTrial.T13407.gain
theorem g13410 : GainClaim 40 BoxTrial.T13410.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13410.marginAt (by decide +kernel)
theorem g13411 : GainClaim 40 BoxTrial.T13411.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13411.marginAt (by decide +kernel)
theorem g13413 : GainClaim 40 BoxTrial.T13413.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13413.marginAt (by decide +kernel)
theorem g13415 : GainClaim 40 BoxTrial.GK13415.target := BoxTrial.GK13415.gain
theorem g13416 : GainClaim 40 BoxTrial.VBox13416.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13416 (by decide +kernel)
theorem g13420 : GainClaim 40 BoxTrial.VBox13420.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13420 (by decide +kernel)
theorem g13422 : GainClaim 40 BoxTrial.VBox13422.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13422 (by decide +kernel)
theorem g13423 : GainClaim 40 BoxTrial.VBox13423.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13423 (by decide +kernel)
theorem g13426 : GainClaim 40 BoxTrial.VBox13426.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13426 (by decide +kernel)
theorem g13427 : GainClaim 40 BoxTrial.VBox13427.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13427 (by decide +kernel)
theorem g13432 : GainClaim 40 BoxTrial.VBox13432.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13432 (by decide +kernel)
theorem g13433 : GainClaim 40 BoxTrial.GK13433.target := BoxTrial.GK13433.gain
theorem g13435 : GainClaim 40 BoxTrial.VBox13435.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13435 (by decide +kernel)
theorem g13440 : GainClaim 40 BoxTrial.VBox13440.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13440 (by decide +kernel)
theorem g13449 : GainClaim 40 BoxTrial.GK13449.target := BoxTrial.GK13449.gain
theorem g13450 : GainClaim 40 BoxTrial.T13450.target := BoxTrial.T13450.gain
theorem g13453 : GainClaim 40 BoxTrial.VBox13453.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13453 (by decide +kernel)
theorem g13454 : GainClaim 40 BoxTrial.VBox13454.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13454 (by decide +kernel)
theorem g13456 : GainClaim 40 BoxTrial.VBox13456.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13456 (by decide +kernel)
theorem g13460 : GainClaim 40 BoxTrial.VBox13460.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13460 (by decide +kernel)
theorem g13462 : GainClaim 40 BoxTrial.VBox13462.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13462 (by decide +kernel)
theorem g13469 : GainClaim 40 BoxTrial.GK13469.target := BoxTrial.GK13469.gain
theorem g13470 : GainClaim 40 BoxTrial.GK13470.target := BoxTrial.GK13470.gain
theorem g13472 : GainClaim 40 BoxTrial.T13472.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13472.marginAt (by decide +kernel)
theorem g13473 : GainClaim 40 BoxTrial.T13473.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13473.marginAt (by decide +kernel)
theorem g13476 : GainClaim 40 BoxTrial.T13476.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13476.marginAt (by decide +kernel)
theorem g13482 : GainClaim 40 BoxTrial.GK13482.target := BoxTrial.GK13482.gain
theorem g13495 : GainClaim 40 BoxTrial.VBox13495.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13495 (by decide +kernel)
theorem g13498 : GainClaim 40 BoxTrial.VBox13498.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13498 (by decide +kernel)
theorem g13513 : GainClaim 40 BoxTrial.VBox13513.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13513 (by decide +kernel)
theorem g13535 : GainClaim 40 BoxTrial.T13535.target := BoxTrial.T13535.gain
def boxes : Fin 60 → Box := ![BoxTrial.VBox13341.target, BoxTrial.VBox13345.target, BoxTrial.VBox13346.target, BoxTrial.VBox13348.target, BoxTrial.VBox13349.target, BoxTrial.VBox13352.target, BoxTrial.VBox13353.target, BoxTrial.VBox13355.target, BoxTrial.VBox13361.target, BoxTrial.VBox13363.target, BoxTrial.VBox13364.target, BoxTrial.VBox13366.target, BoxTrial.VBox13368.target, BoxTrial.VBox13369.target, BoxTrial.GK13372.target, BoxTrial.VBox13374.target, BoxTrial.VBox13376.target, BoxTrial.VBox13377.target, BoxTrial.VBox13380.target, BoxTrial.VBox13381.target, BoxTrial.VBox13387.target, BoxTrial.VBox13388.target, BoxTrial.VBox13397.target, BoxTrial.VBox13398.target, BoxTrial.T13400.target, BoxTrial.VBox13402.target, BoxTrial.VBox13403.target, BoxTrial.T13406.target, BoxTrial.T13407.target, BoxTrial.T13410.target, BoxTrial.T13411.target, BoxTrial.T13413.target, BoxTrial.GK13415.target, BoxTrial.VBox13416.target, BoxTrial.VBox13420.target, BoxTrial.VBox13422.target, BoxTrial.VBox13423.target, BoxTrial.VBox13426.target, BoxTrial.VBox13427.target, BoxTrial.VBox13432.target, BoxTrial.GK13433.target, BoxTrial.VBox13435.target, BoxTrial.VBox13440.target, BoxTrial.GK13449.target, BoxTrial.T13450.target, BoxTrial.VBox13453.target, BoxTrial.VBox13454.target, BoxTrial.VBox13456.target, BoxTrial.VBox13460.target, BoxTrial.VBox13462.target, BoxTrial.GK13469.target, BoxTrial.GK13470.target, BoxTrial.T13472.target, BoxTrial.T13473.target, BoxTrial.T13476.target, BoxTrial.GK13482.target, BoxTrial.VBox13495.target, BoxTrial.VBox13498.target, BoxTrial.VBox13513.target, BoxTrial.T13535.target]
def select (n : ℕ) : Option (Fin 60) := if n < 13411 then (if n < 13374 then (if n < 13355 then (if n < 13348 then (if n < 13345 then (if n = 13341 then some 0 else none) else (if n < 13346 then (if n = 13345 then some 1 else none) else (if n = 13346 then some 2 else none))) else (if n < 13352 then (if n < 13349 then (if n = 13348 then some 3 else none) else (if n = 13349 then some 4 else none)) else (if n < 13353 then (if n = 13352 then some 5 else none) else (if n = 13353 then some 6 else none)))) else (if n < 13366 then (if n < 13363 then (if n < 13361 then (if n = 13355 then some 7 else none) else (if n = 13361 then some 8 else none)) else (if n < 13364 then (if n = 13363 then some 9 else none) else (if n = 13364 then some 10 else none))) else (if n < 13369 then (if n < 13368 then (if n = 13366 then some 11 else none) else (if n = 13368 then some 12 else none)) else (if n < 13372 then (if n = 13369 then some 13 else none) else (if n = 13372 then some 14 else none))))) else (if n < 13397 then (if n < 13380 then (if n < 13376 then (if n = 13374 then some 15 else none) else (if n < 13377 then (if n = 13376 then some 16 else none) else (if n = 13377 then some 17 else none))) else (if n < 13387 then (if n < 13381 then (if n = 13380 then some 18 else none) else (if n = 13381 then some 19 else none)) else (if n < 13388 then (if n = 13387 then some 20 else none) else (if n = 13388 then some 21 else none)))) else (if n < 13403 then (if n < 13400 then (if n < 13398 then (if n = 13397 then some 22 else none) else (if n = 13398 then some 23 else none)) else (if n < 13402 then (if n = 13400 then some 24 else none) else (if n = 13402 then some 25 else none))) else (if n < 13407 then (if n < 13406 then (if n = 13403 then some 26 else none) else (if n = 13406 then some 27 else none)) else (if n < 13410 then (if n = 13407 then some 28 else none) else (if n = 13410 then some 29 else none)))))) else (if n < 13453 then (if n < 13426 then (if n < 13416 then (if n < 13413 then (if n = 13411 then some 30 else none) else (if n < 13415 then (if n = 13413 then some 31 else none) else (if n = 13415 then some 32 else none))) else (if n < 13422 then (if n < 13420 then (if n = 13416 then some 33 else none) else (if n = 13420 then some 34 else none)) else (if n < 13423 then (if n = 13422 then some 35 else none) else (if n = 13423 then some 36 else none)))) else (if n < 13435 then (if n < 13432 then (if n < 13427 then (if n = 13426 then some 37 else none) else (if n = 13427 then some 38 else none)) else (if n < 13433 then (if n = 13432 then some 39 else none) else (if n = 13433 then some 40 else none))) else (if n < 13449 then (if n < 13440 then (if n = 13435 then some 41 else none) else (if n = 13440 then some 42 else none)) else (if n < 13450 then (if n = 13449 then some 43 else none) else (if n = 13450 then some 44 else none))))) else (if n < 13472 then (if n < 13460 then (if n < 13454 then (if n = 13453 then some 45 else none) else (if n < 13456 then (if n = 13454 then some 46 else none) else (if n = 13456 then some 47 else none))) else (if n < 13469 then (if n < 13462 then (if n = 13460 then some 48 else none) else (if n = 13462 then some 49 else none)) else (if n < 13470 then (if n = 13469 then some 50 else none) else (if n = 13470 then some 51 else none)))) else (if n < 13495 then (if n < 13476 then (if n < 13473 then (if n = 13472 then some 52 else none) else (if n = 13473 then some 53 else none)) else (if n < 13482 then (if n = 13476 then some 54 else none) else (if n = 13482 then some 55 else none))) else (if n < 13513 then (if n < 13498 then (if n = 13495 then some 56 else none) else (if n = 13498 then some 57 else none)) else (if n < 13535 then (if n = 13513 then some 58 else none) else (if n = 13535 then some 59 else none))))))
def rows : List ℕ := [13341, 13345, 13346, 13348, 13349, 13352, 13353, 13355, 13361, 13363, 13364, 13366, 13368, 13369, 13372, 13374, 13376, 13377, 13380, 13381, 13387, 13388, 13397, 13398, 13400, 13402, 13403, 13406, 13407, 13410, 13411, 13413, 13415, 13416, 13420, 13422, 13423, 13426, 13427, 13432, 13433, 13435, 13440, 13449, 13450, 13453, 13454, 13456, 13460, 13462, 13469, 13470, 13472, 13473, 13476, 13482, 13495, 13498, 13513, 13535]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g13341
  · exact g13345
  · exact g13346
  · exact g13348
  · exact g13349
  · exact g13352
  · exact g13353
  · exact g13355
  · exact g13361
  · exact g13363
  · exact g13364
  · exact g13366
  · exact g13368
  · exact g13369
  · exact g13372
  · exact g13374
  · exact g13376
  · exact g13377
  · exact g13380
  · exact g13381
  · exact g13387
  · exact g13388
  · exact g13397
  · exact g13398
  · exact g13400
  · exact g13402
  · exact g13403
  · exact g13406
  · exact g13407
  · exact g13410
  · exact g13411
  · exact g13413
  · exact g13415
  · exact g13416
  · exact g13420
  · exact g13422
  · exact g13423
  · exact g13426
  · exact g13427
  · exact g13432
  · exact g13433
  · exact g13435
  · exact g13440
  · exact g13449
  · exact g13450
  · exact g13453
  · exact g13454
  · exact g13456
  · exact g13460
  · exact g13462
  · exact g13469
  · exact g13470
  · exact g13472
  · exact g13473
  · exact g13476
  · exact g13482
  · exact g13495
  · exact g13498
  · exact g13513
  · exact g13535
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk90
