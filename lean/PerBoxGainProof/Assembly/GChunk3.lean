import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK475
import PerBoxGainProof.Gains.GK478
import PerBoxGainProof.Gains.GK479
import PerBoxGainProof.Gains.GK483
import PerBoxGainProof.Gains.GK504
import PerBoxGainProof.Floors.VAt_c002
import PerBoxGainProof.Floors.VAt_c003
namespace BoxTrial.GChunk3
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g462 : GainClaim 40 BoxTrial.VBox462.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_462 (by decide +kernel)
theorem g468 : GainClaim 40 BoxTrial.VBox468.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_468 (by decide +kernel)
theorem g469 : GainClaim 40 BoxTrial.VBox469.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_469 (by decide +kernel)
theorem g471 : GainClaim 40 BoxTrial.VBox471.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_471 (by decide +kernel)
theorem g472 : GainClaim 40 BoxTrial.VBox472.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_472 (by decide +kernel)
theorem g475 : GainClaim 40 BoxTrial.GK475.target := BoxTrial.GK475.gain
theorem g476 : GainClaim 40 BoxTrial.VBox476.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_476 (by decide +kernel)
theorem g478 : GainClaim 40 BoxTrial.GK478.target := BoxTrial.GK478.gain
theorem g479 : GainClaim 40 BoxTrial.GK479.target := BoxTrial.GK479.gain
theorem g483 : GainClaim 40 BoxTrial.GK483.target := BoxTrial.GK483.gain
theorem g486 : GainClaim 40 BoxTrial.VBox486.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_486 (by decide +kernel)
theorem g487 : GainClaim 40 BoxTrial.VBox487.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_487 (by decide +kernel)
theorem g489 : GainClaim 40 BoxTrial.VBox489.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_489 (by decide +kernel)
theorem g490 : GainClaim 40 BoxTrial.VBox490.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_490 (by decide +kernel)
theorem g493 : GainClaim 40 BoxTrial.VBox493.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_493 (by decide +kernel)
theorem g494 : GainClaim 40 BoxTrial.VBox494.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_494 (by decide +kernel)
theorem g497 : GainClaim 40 BoxTrial.VBox497.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_497 (by decide +kernel)
theorem g498 : GainClaim 40 BoxTrial.VBox498.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_498 (by decide +kernel)
theorem g500 : GainClaim 40 BoxTrial.VBox500.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_500 (by decide +kernel)
theorem g501 : GainClaim 40 BoxTrial.VBox501.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_501 (by decide +kernel)
theorem g504 : GainClaim 40 BoxTrial.GK504.target := BoxTrial.GK504.gain
theorem g507 : GainClaim 40 BoxTrial.VBox507.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_507 (by decide +kernel)
theorem g508 : GainClaim 40 BoxTrial.VBox508.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_508 (by decide +kernel)
theorem g510 : GainClaim 40 BoxTrial.VBox510.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_510 (by decide +kernel)
theorem g511 : GainClaim 40 BoxTrial.VBox511.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_511 (by decide +kernel)
theorem g514 : GainClaim 40 BoxTrial.VBox514.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_514 (by decide +kernel)
theorem g515 : GainClaim 40 BoxTrial.VBox515.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_515 (by decide +kernel)
theorem g518 : GainClaim 40 BoxTrial.VBox518.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_518 (by decide +kernel)
theorem g519 : GainClaim 40 BoxTrial.VBox519.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_519 (by decide +kernel)
theorem g521 : GainClaim 40 BoxTrial.VBox521.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_521 (by decide +kernel)
theorem g522 : GainClaim 40 BoxTrial.VBox522.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_522 (by decide +kernel)
theorem g527 : GainClaim 40 BoxTrial.VBox527.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c002.marginAt_527 (by decide +kernel)
theorem g529 : GainClaim 40 BoxTrial.VBox529.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_529 (by decide +kernel)
theorem g530 : GainClaim 40 BoxTrial.VBox530.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_530 (by decide +kernel)
theorem g533 : GainClaim 40 BoxTrial.VBox533.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_533 (by decide +kernel)
theorem g534 : GainClaim 40 BoxTrial.VBox534.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_534 (by decide +kernel)
theorem g537 : GainClaim 40 BoxTrial.VBox537.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_537 (by decide +kernel)
theorem g538 : GainClaim 40 BoxTrial.VBox538.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_538 (by decide +kernel)
theorem g540 : GainClaim 40 BoxTrial.VBox540.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_540 (by decide +kernel)
theorem g541 : GainClaim 40 BoxTrial.VBox541.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_541 (by decide +kernel)
theorem g544 : GainClaim 40 BoxTrial.VBox544.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_544 (by decide +kernel)
theorem g546 : GainClaim 40 BoxTrial.VBox546.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_546 (by decide +kernel)
theorem g548 : GainClaim 40 BoxTrial.VBox548.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_548 (by decide +kernel)
theorem g549 : GainClaim 40 BoxTrial.VBox549.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_549 (by decide +kernel)
theorem g552 : GainClaim 40 BoxTrial.VBox552.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_552 (by decide +kernel)
theorem g553 : GainClaim 40 BoxTrial.VBox553.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_553 (by decide +kernel)
theorem g556 : GainClaim 40 BoxTrial.VBox556.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_556 (by decide +kernel)
theorem g557 : GainClaim 40 BoxTrial.VBox557.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_557 (by decide +kernel)
theorem g559 : GainClaim 40 BoxTrial.VBox559.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_559 (by decide +kernel)
theorem g560 : GainClaim 40 BoxTrial.VBox560.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_560 (by decide +kernel)
theorem g566 : GainClaim 40 BoxTrial.VBox566.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_566 (by decide +kernel)
theorem g567 : GainClaim 40 BoxTrial.VBox567.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_567 (by decide +kernel)
theorem g569 : GainClaim 40 BoxTrial.VBox569.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_569 (by decide +kernel)
theorem g570 : GainClaim 40 BoxTrial.VBox570.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_570 (by decide +kernel)
theorem g573 : GainClaim 40 BoxTrial.VBox573.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_573 (by decide +kernel)
theorem g575 : GainClaim 40 BoxTrial.VBox575.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_575 (by decide +kernel)
theorem g576 : GainClaim 40 BoxTrial.VBox576.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_576 (by decide +kernel)
theorem g578 : GainClaim 40 BoxTrial.VBox578.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_578 (by decide +kernel)
theorem g580 : GainClaim 40 BoxTrial.VBox580.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_580 (by decide +kernel)
theorem g581 : GainClaim 40 BoxTrial.VBox581.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c003.marginAt_581 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VBox462.target, BoxTrial.VBox468.target, BoxTrial.VBox469.target, BoxTrial.VBox471.target, BoxTrial.VBox472.target, BoxTrial.GK475.target, BoxTrial.VBox476.target, BoxTrial.GK478.target, BoxTrial.GK479.target, BoxTrial.GK483.target, BoxTrial.VBox486.target, BoxTrial.VBox487.target, BoxTrial.VBox489.target, BoxTrial.VBox490.target, BoxTrial.VBox493.target, BoxTrial.VBox494.target, BoxTrial.VBox497.target, BoxTrial.VBox498.target, BoxTrial.VBox500.target, BoxTrial.VBox501.target, BoxTrial.GK504.target, BoxTrial.VBox507.target, BoxTrial.VBox508.target, BoxTrial.VBox510.target, BoxTrial.VBox511.target, BoxTrial.VBox514.target, BoxTrial.VBox515.target, BoxTrial.VBox518.target, BoxTrial.VBox519.target, BoxTrial.VBox521.target, BoxTrial.VBox522.target, BoxTrial.VBox527.target, BoxTrial.VBox529.target, BoxTrial.VBox530.target, BoxTrial.VBox533.target, BoxTrial.VBox534.target, BoxTrial.VBox537.target, BoxTrial.VBox538.target, BoxTrial.VBox540.target, BoxTrial.VBox541.target, BoxTrial.VBox544.target, BoxTrial.VBox546.target, BoxTrial.VBox548.target, BoxTrial.VBox549.target, BoxTrial.VBox552.target, BoxTrial.VBox553.target, BoxTrial.VBox556.target, BoxTrial.VBox557.target, BoxTrial.VBox559.target, BoxTrial.VBox560.target, BoxTrial.VBox566.target, BoxTrial.VBox567.target, BoxTrial.VBox569.target, BoxTrial.VBox570.target, BoxTrial.VBox573.target, BoxTrial.VBox575.target, BoxTrial.VBox576.target, BoxTrial.VBox578.target, BoxTrial.VBox580.target, BoxTrial.VBox581.target]
def select (n : ℕ) : Option (Fin 60) := if n < 522 then (if n < 494 then (if n < 478 then (if n < 471 then (if n < 468 then (if n = 462 then some 0 else none) else (if n < 469 then (if n = 468 then some 1 else none) else (if n = 469 then some 2 else none))) else (if n < 475 then (if n < 472 then (if n = 471 then some 3 else none) else (if n = 472 then some 4 else none)) else (if n < 476 then (if n = 475 then some 5 else none) else (if n = 476 then some 6 else none)))) else (if n < 487 then (if n < 483 then (if n < 479 then (if n = 478 then some 7 else none) else (if n = 479 then some 8 else none)) else (if n < 486 then (if n = 483 then some 9 else none) else (if n = 486 then some 10 else none))) else (if n < 490 then (if n < 489 then (if n = 487 then some 11 else none) else (if n = 489 then some 12 else none)) else (if n < 493 then (if n = 490 then some 13 else none) else (if n = 493 then some 14 else none))))) else (if n < 508 then (if n < 500 then (if n < 497 then (if n = 494 then some 15 else none) else (if n < 498 then (if n = 497 then some 16 else none) else (if n = 498 then some 17 else none))) else (if n < 504 then (if n < 501 then (if n = 500 then some 18 else none) else (if n = 501 then some 19 else none)) else (if n < 507 then (if n = 504 then some 20 else none) else (if n = 507 then some 21 else none)))) else (if n < 515 then (if n < 511 then (if n < 510 then (if n = 508 then some 22 else none) else (if n = 510 then some 23 else none)) else (if n < 514 then (if n = 511 then some 24 else none) else (if n = 514 then some 25 else none))) else (if n < 519 then (if n < 518 then (if n = 515 then some 26 else none) else (if n = 518 then some 27 else none)) else (if n < 521 then (if n = 519 then some 28 else none) else (if n = 521 then some 29 else none)))))) else (if n < 553 then (if n < 538 then (if n < 530 then (if n < 527 then (if n = 522 then some 30 else none) else (if n < 529 then (if n = 527 then some 31 else none) else (if n = 529 then some 32 else none))) else (if n < 534 then (if n < 533 then (if n = 530 then some 33 else none) else (if n = 533 then some 34 else none)) else (if n < 537 then (if n = 534 then some 35 else none) else (if n = 537 then some 36 else none)))) else (if n < 546 then (if n < 541 then (if n < 540 then (if n = 538 then some 37 else none) else (if n = 540 then some 38 else none)) else (if n < 544 then (if n = 541 then some 39 else none) else (if n = 544 then some 40 else none))) else (if n < 549 then (if n < 548 then (if n = 546 then some 41 else none) else (if n = 548 then some 42 else none)) else (if n < 552 then (if n = 549 then some 43 else none) else (if n = 552 then some 44 else none))))) else (if n < 569 then (if n < 559 then (if n < 556 then (if n = 553 then some 45 else none) else (if n < 557 then (if n = 556 then some 46 else none) else (if n = 557 then some 47 else none))) else (if n < 566 then (if n < 560 then (if n = 559 then some 48 else none) else (if n = 560 then some 49 else none)) else (if n < 567 then (if n = 566 then some 50 else none) else (if n = 567 then some 51 else none)))) else (if n < 576 then (if n < 573 then (if n < 570 then (if n = 569 then some 52 else none) else (if n = 570 then some 53 else none)) else (if n < 575 then (if n = 573 then some 54 else none) else (if n = 575 then some 55 else none))) else (if n < 580 then (if n < 578 then (if n = 576 then some 56 else none) else (if n = 578 then some 57 else none)) else (if n < 581 then (if n = 580 then some 58 else none) else (if n = 581 then some 59 else none))))))
def rows : List ℕ := [462, 468, 469, 471, 472, 475, 476, 478, 479, 483, 486, 487, 489, 490, 493, 494, 497, 498, 500, 501, 504, 507, 508, 510, 511, 514, 515, 518, 519, 521, 522, 527, 529, 530, 533, 534, 537, 538, 540, 541, 544, 546, 548, 549, 552, 553, 556, 557, 559, 560, 566, 567, 569, 570, 573, 575, 576, 578, 580, 581]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g462
  · exact g468
  · exact g469
  · exact g471
  · exact g472
  · exact g475
  · exact g476
  · exact g478
  · exact g479
  · exact g483
  · exact g486
  · exact g487
  · exact g489
  · exact g490
  · exact g493
  · exact g494
  · exact g497
  · exact g498
  · exact g500
  · exact g501
  · exact g504
  · exact g507
  · exact g508
  · exact g510
  · exact g511
  · exact g514
  · exact g515
  · exact g518
  · exact g519
  · exact g521
  · exact g522
  · exact g527
  · exact g529
  · exact g530
  · exact g533
  · exact g534
  · exact g537
  · exact g538
  · exact g540
  · exact g541
  · exact g544
  · exact g546
  · exact g548
  · exact g549
  · exact g552
  · exact g553
  · exact g556
  · exact g557
  · exact g559
  · exact g560
  · exact g566
  · exact g567
  · exact g569
  · exact g570
  · exact g573
  · exact g575
  · exact g576
  · exact g578
  · exact g580
  · exact g581
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk3
