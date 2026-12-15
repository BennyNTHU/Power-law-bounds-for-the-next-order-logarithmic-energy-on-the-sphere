import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK11497
import PerBoxGainProof.Gains.GK11554
import PerBoxGainProof.Enclosures.QMBoxes.TQ11508Q32
import PerBoxGainProof.Floors.VAt_c077
import PerBoxGainProof.Floors.VAt_c078
namespace BoxTrial.GChunk78
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g11497 : GainClaim 40 BoxTrial.GK11497.target := BoxTrial.GK11497.gain
theorem g11508 : GainClaim 40 BoxTrial.TQ11508Q32.target := BoxTrial.TQ11508Q32.gain
theorem g11522 : GainClaim 40 BoxTrial.VBox11522.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11522 (by decide +kernel)
theorem g11523 : GainClaim 40 BoxTrial.VBox11523.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11523 (by decide +kernel)
theorem g11525 : GainClaim 40 BoxTrial.VBox11525.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11525 (by decide +kernel)
theorem g11526 : GainClaim 40 BoxTrial.VBox11526.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11526 (by decide +kernel)
theorem g11529 : GainClaim 40 BoxTrial.VBox11529.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11529 (by decide +kernel)
theorem g11530 : GainClaim 40 BoxTrial.VBox11530.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11530 (by decide +kernel)
theorem g11532 : GainClaim 40 BoxTrial.VBox11532.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11532 (by decide +kernel)
theorem g11533 : GainClaim 40 BoxTrial.VBox11533.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11533 (by decide +kernel)
theorem g11537 : GainClaim 40 BoxTrial.VBox11537.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11537 (by decide +kernel)
theorem g11539 : GainClaim 40 BoxTrial.VBox11539.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11539 (by decide +kernel)
theorem g11540 : GainClaim 40 BoxTrial.VBox11540.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11540 (by decide +kernel)
theorem g11542 : GainClaim 40 BoxTrial.VBox11542.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11542 (by decide +kernel)
theorem g11544 : GainClaim 40 BoxTrial.VBox11544.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11544 (by decide +kernel)
theorem g11546 : GainClaim 40 BoxTrial.VBox11546.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11546 (by decide +kernel)
theorem g11547 : GainClaim 40 BoxTrial.VBox11547.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11547 (by decide +kernel)
theorem g11551 : GainClaim 40 BoxTrial.VBox11551.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11551 (by decide +kernel)
theorem g11552 : GainClaim 40 BoxTrial.VBox11552.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11552 (by decide +kernel)
theorem g11554 : GainClaim 40 BoxTrial.GK11554.target := BoxTrial.GK11554.gain
theorem g11556 : GainClaim 40 BoxTrial.VBox11556.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11556 (by decide +kernel)
theorem g11557 : GainClaim 40 BoxTrial.VBox11557.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11557 (by decide +kernel)
theorem g11560 : GainClaim 40 BoxTrial.VBox11560.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11560 (by decide +kernel)
theorem g11561 : GainClaim 40 BoxTrial.VBox11561.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11561 (by decide +kernel)
theorem g11564 : GainClaim 40 BoxTrial.VBox11564.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11564 (by decide +kernel)
theorem g11565 : GainClaim 40 BoxTrial.VBox11565.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11565 (by decide +kernel)
theorem g11567 : GainClaim 40 BoxTrial.VBox11567.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11567 (by decide +kernel)
theorem g11573 : GainClaim 40 BoxTrial.VBox11573.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11573 (by decide +kernel)
theorem g11574 : GainClaim 40 BoxTrial.VBox11574.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_11574 (by decide +kernel)
theorem g11576 : GainClaim 40 BoxTrial.VBox11576.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11576 (by decide +kernel)
theorem g11578 : GainClaim 40 BoxTrial.VBox11578.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11578 (by decide +kernel)
theorem g11580 : GainClaim 40 BoxTrial.VBox11580.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11580 (by decide +kernel)
theorem g11581 : GainClaim 40 BoxTrial.VBox11581.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11581 (by decide +kernel)
theorem g11584 : GainClaim 40 BoxTrial.VBox11584.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11584 (by decide +kernel)
theorem g11586 : GainClaim 40 BoxTrial.VBox11586.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11586 (by decide +kernel)
theorem g11587 : GainClaim 40 BoxTrial.VBox11587.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11587 (by decide +kernel)
theorem g11590 : GainClaim 40 BoxTrial.VBox11590.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11590 (by decide +kernel)
theorem g11591 : GainClaim 40 BoxTrial.VBox11591.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11591 (by decide +kernel)
theorem g11594 : GainClaim 40 BoxTrial.VBox11594.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11594 (by decide +kernel)
theorem g11595 : GainClaim 40 BoxTrial.VBox11595.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11595 (by decide +kernel)
theorem g11597 : GainClaim 40 BoxTrial.VBox11597.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11597 (by decide +kernel)
theorem g11603 : GainClaim 40 BoxTrial.VBox11603.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11603 (by decide +kernel)
theorem g11604 : GainClaim 40 BoxTrial.VBox11604.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11604 (by decide +kernel)
theorem g11607 : GainClaim 40 BoxTrial.VBox11607.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11607 (by decide +kernel)
theorem g11613 : GainClaim 40 BoxTrial.VBox11613.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11613 (by decide +kernel)
theorem g11621 : GainClaim 40 BoxTrial.VBox11621.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11621 (by decide +kernel)
theorem g11622 : GainClaim 40 BoxTrial.VBox11622.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11622 (by decide +kernel)
theorem g11624 : GainClaim 40 BoxTrial.VBox11624.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11624 (by decide +kernel)
theorem g11633 : GainClaim 40 BoxTrial.VBox11633.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11633 (by decide +kernel)
theorem g11634 : GainClaim 40 BoxTrial.VBox11634.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11634 (by decide +kernel)
theorem g11636 : GainClaim 40 BoxTrial.VBox11636.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11636 (by decide +kernel)
theorem g11638 : GainClaim 40 BoxTrial.VBox11638.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11638 (by decide +kernel)
theorem g11639 : GainClaim 40 BoxTrial.VBox11639.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11639 (by decide +kernel)
theorem g11642 : GainClaim 40 BoxTrial.VBox11642.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11642 (by decide +kernel)
theorem g11643 : GainClaim 40 BoxTrial.VBox11643.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11643 (by decide +kernel)
theorem g11646 : GainClaim 40 BoxTrial.VBox11646.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11646 (by decide +kernel)
theorem g11647 : GainClaim 40 BoxTrial.VBox11647.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11647 (by decide +kernel)
theorem g11649 : GainClaim 40 BoxTrial.VBox11649.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11649 (by decide +kernel)
theorem g11650 : GainClaim 40 BoxTrial.VBox11650.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11650 (by decide +kernel)
theorem g11655 : GainClaim 40 BoxTrial.VBox11655.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11655 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.GK11497.target, BoxTrial.TQ11508Q32.target, BoxTrial.VBox11522.target, BoxTrial.VBox11523.target, BoxTrial.VBox11525.target, BoxTrial.VBox11526.target, BoxTrial.VBox11529.target, BoxTrial.VBox11530.target, BoxTrial.VBox11532.target, BoxTrial.VBox11533.target, BoxTrial.VBox11537.target, BoxTrial.VBox11539.target, BoxTrial.VBox11540.target, BoxTrial.VBox11542.target, BoxTrial.VBox11544.target, BoxTrial.VBox11546.target, BoxTrial.VBox11547.target, BoxTrial.VBox11551.target, BoxTrial.VBox11552.target, BoxTrial.GK11554.target, BoxTrial.VBox11556.target, BoxTrial.VBox11557.target, BoxTrial.VBox11560.target, BoxTrial.VBox11561.target, BoxTrial.VBox11564.target, BoxTrial.VBox11565.target, BoxTrial.VBox11567.target, BoxTrial.VBox11573.target, BoxTrial.VBox11574.target, BoxTrial.VBox11576.target, BoxTrial.VBox11578.target, BoxTrial.VBox11580.target, BoxTrial.VBox11581.target, BoxTrial.VBox11584.target, BoxTrial.VBox11586.target, BoxTrial.VBox11587.target, BoxTrial.VBox11590.target, BoxTrial.VBox11591.target, BoxTrial.VBox11594.target, BoxTrial.VBox11595.target, BoxTrial.VBox11597.target, BoxTrial.VBox11603.target, BoxTrial.VBox11604.target, BoxTrial.VBox11607.target, BoxTrial.VBox11613.target, BoxTrial.VBox11621.target, BoxTrial.VBox11622.target, BoxTrial.VBox11624.target, BoxTrial.VBox11633.target, BoxTrial.VBox11634.target, BoxTrial.VBox11636.target, BoxTrial.VBox11638.target, BoxTrial.VBox11639.target, BoxTrial.VBox11642.target, BoxTrial.VBox11643.target, BoxTrial.VBox11646.target, BoxTrial.VBox11647.target, BoxTrial.VBox11649.target, BoxTrial.VBox11650.target, BoxTrial.VBox11655.target]
def select (n : ℕ) : Option (Fin 60) := if n < 11578 then (if n < 11546 then (if n < 11530 then (if n < 11523 then (if n < 11508 then (if n = 11497 then some 0 else none) else (if n < 11522 then (if n = 11508 then some 1 else none) else (if n = 11522 then some 2 else none))) else (if n < 11526 then (if n < 11525 then (if n = 11523 then some 3 else none) else (if n = 11525 then some 4 else none)) else (if n < 11529 then (if n = 11526 then some 5 else none) else (if n = 11529 then some 6 else none)))) else (if n < 11539 then (if n < 11533 then (if n < 11532 then (if n = 11530 then some 7 else none) else (if n = 11532 then some 8 else none)) else (if n < 11537 then (if n = 11533 then some 9 else none) else (if n = 11537 then some 10 else none))) else (if n < 11542 then (if n < 11540 then (if n = 11539 then some 11 else none) else (if n = 11540 then some 12 else none)) else (if n < 11544 then (if n = 11542 then some 13 else none) else (if n = 11544 then some 14 else none))))) else (if n < 11560 then (if n < 11552 then (if n < 11547 then (if n = 11546 then some 15 else none) else (if n < 11551 then (if n = 11547 then some 16 else none) else (if n = 11551 then some 17 else none))) else (if n < 11556 then (if n < 11554 then (if n = 11552 then some 18 else none) else (if n = 11554 then some 19 else none)) else (if n < 11557 then (if n = 11556 then some 20 else none) else (if n = 11557 then some 21 else none)))) else (if n < 11567 then (if n < 11564 then (if n < 11561 then (if n = 11560 then some 22 else none) else (if n = 11561 then some 23 else none)) else (if n < 11565 then (if n = 11564 then some 24 else none) else (if n = 11565 then some 25 else none))) else (if n < 11574 then (if n < 11573 then (if n = 11567 then some 26 else none) else (if n = 11573 then some 27 else none)) else (if n < 11576 then (if n = 11574 then some 28 else none) else (if n = 11576 then some 29 else none)))))) else (if n < 11621 then (if n < 11591 then (if n < 11584 then (if n < 11580 then (if n = 11578 then some 30 else none) else (if n < 11581 then (if n = 11580 then some 31 else none) else (if n = 11581 then some 32 else none))) else (if n < 11587 then (if n < 11586 then (if n = 11584 then some 33 else none) else (if n = 11586 then some 34 else none)) else (if n < 11590 then (if n = 11587 then some 35 else none) else (if n = 11590 then some 36 else none)))) else (if n < 11603 then (if n < 11595 then (if n < 11594 then (if n = 11591 then some 37 else none) else (if n = 11594 then some 38 else none)) else (if n < 11597 then (if n = 11595 then some 39 else none) else (if n = 11597 then some 40 else none))) else (if n < 11607 then (if n < 11604 then (if n = 11603 then some 41 else none) else (if n = 11604 then some 42 else none)) else (if n < 11613 then (if n = 11607 then some 43 else none) else (if n = 11613 then some 44 else none))))) else (if n < 11639 then (if n < 11633 then (if n < 11622 then (if n = 11621 then some 45 else none) else (if n < 11624 then (if n = 11622 then some 46 else none) else (if n = 11624 then some 47 else none))) else (if n < 11636 then (if n < 11634 then (if n = 11633 then some 48 else none) else (if n = 11634 then some 49 else none)) else (if n < 11638 then (if n = 11636 then some 50 else none) else (if n = 11638 then some 51 else none)))) else (if n < 11647 then (if n < 11643 then (if n < 11642 then (if n = 11639 then some 52 else none) else (if n = 11642 then some 53 else none)) else (if n < 11646 then (if n = 11643 then some 54 else none) else (if n = 11646 then some 55 else none))) else (if n < 11650 then (if n < 11649 then (if n = 11647 then some 56 else none) else (if n = 11649 then some 57 else none)) else (if n < 11655 then (if n = 11650 then some 58 else none) else (if n = 11655 then some 59 else none))))))
def rows : List ℕ := [11497, 11508, 11522, 11523, 11525, 11526, 11529, 11530, 11532, 11533, 11537, 11539, 11540, 11542, 11544, 11546, 11547, 11551, 11552, 11554, 11556, 11557, 11560, 11561, 11564, 11565, 11567, 11573, 11574, 11576, 11578, 11580, 11581, 11584, 11586, 11587, 11590, 11591, 11594, 11595, 11597, 11603, 11604, 11607, 11613, 11621, 11622, 11624, 11633, 11634, 11636, 11638, 11639, 11642, 11643, 11646, 11647, 11649, 11650, 11655]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g11497
  · exact g11508
  · exact g11522
  · exact g11523
  · exact g11525
  · exact g11526
  · exact g11529
  · exact g11530
  · exact g11532
  · exact g11533
  · exact g11537
  · exact g11539
  · exact g11540
  · exact g11542
  · exact g11544
  · exact g11546
  · exact g11547
  · exact g11551
  · exact g11552
  · exact g11554
  · exact g11556
  · exact g11557
  · exact g11560
  · exact g11561
  · exact g11564
  · exact g11565
  · exact g11567
  · exact g11573
  · exact g11574
  · exact g11576
  · exact g11578
  · exact g11580
  · exact g11581
  · exact g11584
  · exact g11586
  · exact g11587
  · exact g11590
  · exact g11591
  · exact g11594
  · exact g11595
  · exact g11597
  · exact g11603
  · exact g11604
  · exact g11607
  · exact g11613
  · exact g11621
  · exact g11622
  · exact g11624
  · exact g11633
  · exact g11634
  · exact g11636
  · exact g11638
  · exact g11639
  · exact g11642
  · exact g11643
  · exact g11646
  · exact g11647
  · exact g11649
  · exact g11650
  · exact g11655
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk78
