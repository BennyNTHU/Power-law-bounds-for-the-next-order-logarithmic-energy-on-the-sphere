import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK10560
import PerBoxGainProof.Gains.GK10563
import PerBoxGainProof.Gains.GK10568
import PerBoxGainProof.Gains.GK10573
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10590
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10645
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10656
import PerBoxGainProof.Floors.TAt10569
import PerBoxGainProof.Floors.TAt10574
import PerBoxGainProof.Floors.TAt10591
import PerBoxGainProof.Floors.TAt10595
import PerBoxGainProof.Floors.TAt10597
import PerBoxGainProof.Floors.TAt10599
import PerBoxGainProof.Floors.TAt10600
import PerBoxGainProof.Floors.TAt10602
import PerBoxGainProof.Floors.TAt10604
import PerBoxGainProof.Floors.TAt10606
import PerBoxGainProof.Floors.TAt10607
import PerBoxGainProof.Floors.TAt10611
import PerBoxGainProof.Floors.TAt10612
import PerBoxGainProof.Floors.TAt10615
import PerBoxGainProof.Floors.TAt10616
import PerBoxGainProof.Floors.TAt10622
import PerBoxGainProof.Floors.TAt10623
import PerBoxGainProof.Floors.TAt10626
import PerBoxGainProof.Floors.TAt10627
import PerBoxGainProof.Floors.TAt10630
import PerBoxGainProof.Floors.TAt10646
import PerBoxGainProof.Floors.TAt10652
import PerBoxGainProof.Floors.TAt10655
import PerBoxGainProof.Floors.TAt10658
import PerBoxGainProof.Floors.TAt10659
import PerBoxGainProof.Floors.TQAt10618Q32
import PerBoxGainProof.Floors.TQAt10619Q32
import PerBoxGainProof.Floors.TQAt10629Q32
import PerBoxGainProof.Floors.VAt_c076
import PerBoxGainProof.Floors.VAt_c077
namespace BoxTrial.GChunk71
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g10544 : GainClaim 40 BoxTrial.VBox10544.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10544 (by decide +kernel)
theorem g10545 : GainClaim 40 BoxTrial.VBox10545.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10545 (by decide +kernel)
theorem g10547 : GainClaim 40 BoxTrial.VBox10547.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10547 (by decide +kernel)
theorem g10548 : GainClaim 40 BoxTrial.VBox10548.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10548 (by decide +kernel)
theorem g10551 : GainClaim 40 BoxTrial.VBox10551.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10551 (by decide +kernel)
theorem g10552 : GainClaim 40 BoxTrial.VBox10552.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10552 (by decide +kernel)
theorem g10554 : GainClaim 40 BoxTrial.VBox10554.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10554 (by decide +kernel)
theorem g10555 : GainClaim 40 BoxTrial.VBox10555.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10555 (by decide +kernel)
theorem g10559 : GainClaim 40 BoxTrial.VBox10559.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10559 (by decide +kernel)
theorem g10560 : GainClaim 40 BoxTrial.GK10560.target := BoxTrial.GK10560.gain
theorem g10562 : GainClaim 40 BoxTrial.VBox10562.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10562 (by decide +kernel)
theorem g10563 : GainClaim 40 BoxTrial.GK10563.target := BoxTrial.GK10563.gain
theorem g10566 : GainClaim 40 BoxTrial.VBox10566.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10566 (by decide +kernel)
theorem g10568 : GainClaim 40 BoxTrial.GK10568.target := BoxTrial.GK10568.gain
theorem g10569 : GainClaim 40 BoxTrial.T10569.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10569.marginAt (by decide +kernel)
theorem g10571 : GainClaim 40 BoxTrial.VBox10571.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10571 (by decide +kernel)
theorem g10573 : GainClaim 40 BoxTrial.GK10573.target := BoxTrial.GK10573.gain
theorem g10574 : GainClaim 40 BoxTrial.T10574.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10574.marginAt (by decide +kernel)
theorem g10580 : GainClaim 40 BoxTrial.VBox10580.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c076.marginAt_10580 (by decide +kernel)
theorem g10581 : GainClaim 40 BoxTrial.VBox10581.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10581 (by decide +kernel)
theorem g10583 : GainClaim 40 BoxTrial.VBox10583.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10583 (by decide +kernel)
theorem g10584 : GainClaim 40 BoxTrial.VBox10584.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10584 (by decide +kernel)
theorem g10587 : GainClaim 40 BoxTrial.VBox10587.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10587 (by decide +kernel)
theorem g10588 : GainClaim 40 BoxTrial.VBox10588.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10588 (by decide +kernel)
theorem g10590 : GainClaim 40 BoxTrial.T10590.target := BoxTrial.T10590.gain
theorem g10591 : GainClaim 40 BoxTrial.T10591.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10591.marginAt (by decide +kernel)
theorem g10595 : GainClaim 40 BoxTrial.T10595.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10595.marginAt (by decide +kernel)
theorem g10597 : GainClaim 40 BoxTrial.T10597.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10597.marginAt (by decide +kernel)
theorem g10599 : GainClaim 40 BoxTrial.T10599.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10599.marginAt (by decide +kernel)
theorem g10600 : GainClaim 40 BoxTrial.T10600.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10600.marginAt (by decide +kernel)
theorem g10602 : GainClaim 40 BoxTrial.T10602.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10602.marginAt (by decide +kernel)
theorem g10604 : GainClaim 40 BoxTrial.T10604.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10604.marginAt (by decide +kernel)
theorem g10606 : GainClaim 40 BoxTrial.T10606.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10606.marginAt (by decide +kernel)
theorem g10607 : GainClaim 40 BoxTrial.T10607.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10607.marginAt (by decide +kernel)
theorem g10611 : GainClaim 40 BoxTrial.T10611.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10611.marginAt (by decide +kernel)
theorem g10612 : GainClaim 40 BoxTrial.T10612.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10612.marginAt (by decide +kernel)
theorem g10615 : GainClaim 40 BoxTrial.T10615.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10615.marginAt (by decide +kernel)
theorem g10616 : GainClaim 40 BoxTrial.T10616.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10616.marginAt (by decide +kernel)
theorem g10618 : GainClaim 40 BoxTrial.TQ10618Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10618Q32.marginAt (by decide +kernel)
theorem g10619 : GainClaim 40 BoxTrial.TQ10619Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10619Q32.marginAt (by decide +kernel)
theorem g10622 : GainClaim 40 BoxTrial.T10622.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10622.marginAt (by decide +kernel)
theorem g10623 : GainClaim 40 BoxTrial.T10623.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10623.marginAt (by decide +kernel)
theorem g10626 : GainClaim 40 BoxTrial.T10626.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10626.marginAt (by decide +kernel)
theorem g10627 : GainClaim 40 BoxTrial.T10627.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10627.marginAt (by decide +kernel)
theorem g10629 : GainClaim 40 BoxTrial.TQ10629Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10629Q32.marginAt (by decide +kernel)
theorem g10630 : GainClaim 40 BoxTrial.T10630.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10630.marginAt (by decide +kernel)
theorem g10635 : GainClaim 40 BoxTrial.VBox10635.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10635 (by decide +kernel)
theorem g10636 : GainClaim 40 BoxTrial.VBox10636.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10636 (by decide +kernel)
theorem g10638 : GainClaim 40 BoxTrial.VBox10638.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10638 (by decide +kernel)
theorem g10639 : GainClaim 40 BoxTrial.VBox10639.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10639 (by decide +kernel)
theorem g10642 : GainClaim 40 BoxTrial.VBox10642.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10642 (by decide +kernel)
theorem g10643 : GainClaim 40 BoxTrial.VBox10643.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10643 (by decide +kernel)
theorem g10645 : GainClaim 40 BoxTrial.T10645.target := BoxTrial.T10645.gain
theorem g10646 : GainClaim 40 BoxTrial.T10646.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10646.marginAt (by decide +kernel)
theorem g10651 : GainClaim 40 BoxTrial.VBox10651.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10651 (by decide +kernel)
theorem g10652 : GainClaim 40 BoxTrial.T10652.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10652.marginAt (by decide +kernel)
theorem g10655 : GainClaim 40 BoxTrial.T10655.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10655.marginAt (by decide +kernel)
theorem g10656 : GainClaim 40 BoxTrial.T10656.target := BoxTrial.T10656.gain
theorem g10658 : GainClaim 40 BoxTrial.T10658.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10658.marginAt (by decide +kernel)
theorem g10659 : GainClaim 40 BoxTrial.T10659.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10659.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VBox10544.target, BoxTrial.VBox10545.target, BoxTrial.VBox10547.target, BoxTrial.VBox10548.target, BoxTrial.VBox10551.target, BoxTrial.VBox10552.target, BoxTrial.VBox10554.target, BoxTrial.VBox10555.target, BoxTrial.VBox10559.target, BoxTrial.GK10560.target, BoxTrial.VBox10562.target, BoxTrial.GK10563.target, BoxTrial.VBox10566.target, BoxTrial.GK10568.target, BoxTrial.T10569.target, BoxTrial.VBox10571.target, BoxTrial.GK10573.target, BoxTrial.T10574.target, BoxTrial.VBox10580.target, BoxTrial.VBox10581.target, BoxTrial.VBox10583.target, BoxTrial.VBox10584.target, BoxTrial.VBox10587.target, BoxTrial.VBox10588.target, BoxTrial.T10590.target, BoxTrial.T10591.target, BoxTrial.T10595.target, BoxTrial.T10597.target, BoxTrial.T10599.target, BoxTrial.T10600.target, BoxTrial.T10602.target, BoxTrial.T10604.target, BoxTrial.T10606.target, BoxTrial.T10607.target, BoxTrial.T10611.target, BoxTrial.T10612.target, BoxTrial.T10615.target, BoxTrial.T10616.target, BoxTrial.TQ10618Q32.target, BoxTrial.TQ10619Q32.target, BoxTrial.T10622.target, BoxTrial.T10623.target, BoxTrial.T10626.target, BoxTrial.T10627.target, BoxTrial.TQ10629Q32.target, BoxTrial.T10630.target, BoxTrial.VBox10635.target, BoxTrial.VBox10636.target, BoxTrial.VBox10638.target, BoxTrial.VBox10639.target, BoxTrial.VBox10642.target, BoxTrial.VBox10643.target, BoxTrial.T10645.target, BoxTrial.T10646.target, BoxTrial.VBox10651.target, BoxTrial.T10652.target, BoxTrial.T10655.target, BoxTrial.T10656.target, BoxTrial.T10658.target, BoxTrial.T10659.target]
def select (n : ℕ) : Option (Fin 60) := if n < 10602 then (if n < 10571 then (if n < 10555 then (if n < 10548 then (if n < 10545 then (if n = 10544 then some 0 else none) else (if n < 10547 then (if n = 10545 then some 1 else none) else (if n = 10547 then some 2 else none))) else (if n < 10552 then (if n < 10551 then (if n = 10548 then some 3 else none) else (if n = 10551 then some 4 else none)) else (if n < 10554 then (if n = 10552 then some 5 else none) else (if n = 10554 then some 6 else none)))) else (if n < 10563 then (if n < 10560 then (if n < 10559 then (if n = 10555 then some 7 else none) else (if n = 10559 then some 8 else none)) else (if n < 10562 then (if n = 10560 then some 9 else none) else (if n = 10562 then some 10 else none))) else (if n < 10568 then (if n < 10566 then (if n = 10563 then some 11 else none) else (if n = 10566 then some 12 else none)) else (if n < 10569 then (if n = 10568 then some 13 else none) else (if n = 10569 then some 14 else none))))) else (if n < 10587 then (if n < 10580 then (if n < 10573 then (if n = 10571 then some 15 else none) else (if n < 10574 then (if n = 10573 then some 16 else none) else (if n = 10574 then some 17 else none))) else (if n < 10583 then (if n < 10581 then (if n = 10580 then some 18 else none) else (if n = 10581 then some 19 else none)) else (if n < 10584 then (if n = 10583 then some 20 else none) else (if n = 10584 then some 21 else none)))) else (if n < 10595 then (if n < 10590 then (if n < 10588 then (if n = 10587 then some 22 else none) else (if n = 10588 then some 23 else none)) else (if n < 10591 then (if n = 10590 then some 24 else none) else (if n = 10591 then some 25 else none))) else (if n < 10599 then (if n < 10597 then (if n = 10595 then some 26 else none) else (if n = 10597 then some 27 else none)) else (if n < 10600 then (if n = 10599 then some 28 else none) else (if n = 10600 then some 29 else none)))))) else (if n < 10630 then (if n < 10616 then (if n < 10607 then (if n < 10604 then (if n = 10602 then some 30 else none) else (if n < 10606 then (if n = 10604 then some 31 else none) else (if n = 10606 then some 32 else none))) else (if n < 10612 then (if n < 10611 then (if n = 10607 then some 33 else none) else (if n = 10611 then some 34 else none)) else (if n < 10615 then (if n = 10612 then some 35 else none) else (if n = 10615 then some 36 else none)))) else (if n < 10623 then (if n < 10619 then (if n < 10618 then (if n = 10616 then some 37 else none) else (if n = 10618 then some 38 else none)) else (if n < 10622 then (if n = 10619 then some 39 else none) else (if n = 10622 then some 40 else none))) else (if n < 10627 then (if n < 10626 then (if n = 10623 then some 41 else none) else (if n = 10626 then some 42 else none)) else (if n < 10629 then (if n = 10627 then some 43 else none) else (if n = 10629 then some 44 else none))))) else (if n < 10645 then (if n < 10638 then (if n < 10635 then (if n = 10630 then some 45 else none) else (if n < 10636 then (if n = 10635 then some 46 else none) else (if n = 10636 then some 47 else none))) else (if n < 10642 then (if n < 10639 then (if n = 10638 then some 48 else none) else (if n = 10639 then some 49 else none)) else (if n < 10643 then (if n = 10642 then some 50 else none) else (if n = 10643 then some 51 else none)))) else (if n < 10655 then (if n < 10651 then (if n < 10646 then (if n = 10645 then some 52 else none) else (if n = 10646 then some 53 else none)) else (if n < 10652 then (if n = 10651 then some 54 else none) else (if n = 10652 then some 55 else none))) else (if n < 10658 then (if n < 10656 then (if n = 10655 then some 56 else none) else (if n = 10656 then some 57 else none)) else (if n < 10659 then (if n = 10658 then some 58 else none) else (if n = 10659 then some 59 else none))))))
def rows : List ℕ := [10544, 10545, 10547, 10548, 10551, 10552, 10554, 10555, 10559, 10560, 10562, 10563, 10566, 10568, 10569, 10571, 10573, 10574, 10580, 10581, 10583, 10584, 10587, 10588, 10590, 10591, 10595, 10597, 10599, 10600, 10602, 10604, 10606, 10607, 10611, 10612, 10615, 10616, 10618, 10619, 10622, 10623, 10626, 10627, 10629, 10630, 10635, 10636, 10638, 10639, 10642, 10643, 10645, 10646, 10651, 10652, 10655, 10656, 10658, 10659]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g10544
  · exact g10545
  · exact g10547
  · exact g10548
  · exact g10551
  · exact g10552
  · exact g10554
  · exact g10555
  · exact g10559
  · exact g10560
  · exact g10562
  · exact g10563
  · exact g10566
  · exact g10568
  · exact g10569
  · exact g10571
  · exact g10573
  · exact g10574
  · exact g10580
  · exact g10581
  · exact g10583
  · exact g10584
  · exact g10587
  · exact g10588
  · exact g10590
  · exact g10591
  · exact g10595
  · exact g10597
  · exact g10599
  · exact g10600
  · exact g10602
  · exact g10604
  · exact g10606
  · exact g10607
  · exact g10611
  · exact g10612
  · exact g10615
  · exact g10616
  · exact g10618
  · exact g10619
  · exact g10622
  · exact g10623
  · exact g10626
  · exact g10627
  · exact g10629
  · exact g10630
  · exact g10635
  · exact g10636
  · exact g10638
  · exact g10639
  · exact g10642
  · exact g10643
  · exact g10645
  · exact g10646
  · exact g10651
  · exact g10652
  · exact g10655
  · exact g10656
  · exact g10658
  · exact g10659
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk71
