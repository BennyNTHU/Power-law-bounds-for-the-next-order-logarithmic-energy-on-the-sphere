import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK16499
import PerBoxGainProof.Gains.GK16500
import PerBoxGainProof.Gains.GK16504
import PerBoxGainProof.Gains.GK16524
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16521
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16522
import PerBoxGainProof.Enclosures.QMBoxes.TQ16512Q32
import PerBoxGainProof.Floors.TQAt16497Q32
import PerBoxGainProof.Floors.VAt_c100
import PerBoxGainProof.Floors.VAt_c101
namespace BoxTrial.GChunk110
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g16497 : GainClaim 40 BoxTrial.TQ16497Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16497Q32.marginAt (by decide +kernel)
theorem g16499 : GainClaim 40 BoxTrial.GK16499.target := BoxTrial.GK16499.gain
theorem g16500 : GainClaim 40 BoxTrial.GK16500.target := BoxTrial.GK16500.gain
theorem g16504 : GainClaim 40 BoxTrial.GK16504.target := BoxTrial.GK16504.gain
theorem g16512 : GainClaim 40 BoxTrial.TQ16512Q32.target := BoxTrial.TQ16512Q32.gain
theorem g16521 : GainClaim 40 BoxTrial.T16521.target := BoxTrial.T16521.gain
theorem g16522 : GainClaim 40 BoxTrial.T16522.target := BoxTrial.T16522.gain
theorem g16524 : GainClaim 40 BoxTrial.GK16524.target := BoxTrial.GK16524.gain
theorem g16538 : GainClaim 40 BoxTrial.VBox16538.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16538 (by decide +kernel)
theorem g16540 : GainClaim 40 BoxTrial.VBox16540.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16540 (by decide +kernel)
theorem g16545 : GainClaim 40 BoxTrial.VBox16545.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16545 (by decide +kernel)
theorem g16551 : GainClaim 40 BoxTrial.VBox16551.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16551 (by decide +kernel)
theorem g16567 : GainClaim 40 BoxTrial.VBox16567.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16567 (by decide +kernel)
theorem g16568 : GainClaim 40 BoxTrial.VBox16568.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16568 (by decide +kernel)
theorem g16570 : GainClaim 40 BoxTrial.VBox16570.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16570 (by decide +kernel)
theorem g16571 : GainClaim 40 BoxTrial.VBox16571.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16571 (by decide +kernel)
theorem g16574 : GainClaim 40 BoxTrial.VBox16574.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16574 (by decide +kernel)
theorem g16576 : GainClaim 40 BoxTrial.VBox16576.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16576 (by decide +kernel)
theorem g16577 : GainClaim 40 BoxTrial.VBox16577.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c100.marginAt_16577 (by decide +kernel)
theorem g16579 : GainClaim 40 BoxTrial.VBox16579.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16579 (by decide +kernel)
theorem g16581 : GainClaim 40 BoxTrial.VBox16581.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16581 (by decide +kernel)
theorem g16582 : GainClaim 40 BoxTrial.VBox16582.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16582 (by decide +kernel)
theorem g16587 : GainClaim 40 BoxTrial.VBox16587.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16587 (by decide +kernel)
theorem g16588 : GainClaim 40 BoxTrial.VBox16588.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16588 (by decide +kernel)
theorem g16590 : GainClaim 40 BoxTrial.VBox16590.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16590 (by decide +kernel)
theorem g16591 : GainClaim 40 BoxTrial.VBox16591.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16591 (by decide +kernel)
theorem g16594 : GainClaim 40 BoxTrial.VBox16594.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16594 (by decide +kernel)
theorem g16595 : GainClaim 40 BoxTrial.VBox16595.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16595 (by decide +kernel)
theorem g16597 : GainClaim 40 BoxTrial.VBox16597.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16597 (by decide +kernel)
theorem g16598 : GainClaim 40 BoxTrial.VBox16598.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16598 (by decide +kernel)
theorem g16602 : GainClaim 40 BoxTrial.VBox16602.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16602 (by decide +kernel)
theorem g16603 : GainClaim 40 BoxTrial.VBox16603.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16603 (by decide +kernel)
theorem g16605 : GainClaim 40 BoxTrial.VBox16605.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16605 (by decide +kernel)
theorem g16606 : GainClaim 40 BoxTrial.VBox16606.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16606 (by decide +kernel)
theorem g16609 : GainClaim 40 BoxTrial.VBox16609.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16609 (by decide +kernel)
theorem g16610 : GainClaim 40 BoxTrial.VBox16610.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16610 (by decide +kernel)
theorem g16612 : GainClaim 40 BoxTrial.VBox16612.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16612 (by decide +kernel)
theorem g16613 : GainClaim 40 BoxTrial.VBox16613.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16613 (by decide +kernel)
theorem g16618 : GainClaim 40 BoxTrial.VBox16618.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16618 (by decide +kernel)
theorem g16619 : GainClaim 40 BoxTrial.VBox16619.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16619 (by decide +kernel)
theorem g16621 : GainClaim 40 BoxTrial.VBox16621.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16621 (by decide +kernel)
theorem g16622 : GainClaim 40 BoxTrial.VBox16622.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16622 (by decide +kernel)
theorem g16625 : GainClaim 40 BoxTrial.VBox16625.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16625 (by decide +kernel)
theorem g16627 : GainClaim 40 BoxTrial.VBox16627.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16627 (by decide +kernel)
theorem g16628 : GainClaim 40 BoxTrial.VBox16628.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16628 (by decide +kernel)
theorem g16630 : GainClaim 40 BoxTrial.VBox16630.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16630 (by decide +kernel)
theorem g16632 : GainClaim 40 BoxTrial.VBox16632.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16632 (by decide +kernel)
theorem g16633 : GainClaim 40 BoxTrial.VBox16633.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16633 (by decide +kernel)
theorem g16638 : GainClaim 40 BoxTrial.VBox16638.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16638 (by decide +kernel)
theorem g16639 : GainClaim 40 BoxTrial.VBox16639.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16639 (by decide +kernel)
theorem g16641 : GainClaim 40 BoxTrial.VBox16641.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16641 (by decide +kernel)
theorem g16642 : GainClaim 40 BoxTrial.VBox16642.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16642 (by decide +kernel)
theorem g16645 : GainClaim 40 BoxTrial.VBox16645.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16645 (by decide +kernel)
theorem g16646 : GainClaim 40 BoxTrial.VBox16646.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16646 (by decide +kernel)
theorem g16648 : GainClaim 40 BoxTrial.VBox16648.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16648 (by decide +kernel)
theorem g16649 : GainClaim 40 BoxTrial.VBox16649.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16649 (by decide +kernel)
theorem g16653 : GainClaim 40 BoxTrial.VBox16653.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16653 (by decide +kernel)
theorem g16654 : GainClaim 40 BoxTrial.VBox16654.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16654 (by decide +kernel)
theorem g16656 : GainClaim 40 BoxTrial.VBox16656.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16656 (by decide +kernel)
theorem g16657 : GainClaim 40 BoxTrial.VBox16657.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c101.marginAt_16657 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.TQ16497Q32.target, BoxTrial.GK16499.target, BoxTrial.GK16500.target, BoxTrial.GK16504.target, BoxTrial.TQ16512Q32.target, BoxTrial.T16521.target, BoxTrial.T16522.target, BoxTrial.GK16524.target, BoxTrial.VBox16538.target, BoxTrial.VBox16540.target, BoxTrial.VBox16545.target, BoxTrial.VBox16551.target, BoxTrial.VBox16567.target, BoxTrial.VBox16568.target, BoxTrial.VBox16570.target, BoxTrial.VBox16571.target, BoxTrial.VBox16574.target, BoxTrial.VBox16576.target, BoxTrial.VBox16577.target, BoxTrial.VBox16579.target, BoxTrial.VBox16581.target, BoxTrial.VBox16582.target, BoxTrial.VBox16587.target, BoxTrial.VBox16588.target, BoxTrial.VBox16590.target, BoxTrial.VBox16591.target, BoxTrial.VBox16594.target, BoxTrial.VBox16595.target, BoxTrial.VBox16597.target, BoxTrial.VBox16598.target, BoxTrial.VBox16602.target, BoxTrial.VBox16603.target, BoxTrial.VBox16605.target, BoxTrial.VBox16606.target, BoxTrial.VBox16609.target, BoxTrial.VBox16610.target, BoxTrial.VBox16612.target, BoxTrial.VBox16613.target, BoxTrial.VBox16618.target, BoxTrial.VBox16619.target, BoxTrial.VBox16621.target, BoxTrial.VBox16622.target, BoxTrial.VBox16625.target, BoxTrial.VBox16627.target, BoxTrial.VBox16628.target, BoxTrial.VBox16630.target, BoxTrial.VBox16632.target, BoxTrial.VBox16633.target, BoxTrial.VBox16638.target, BoxTrial.VBox16639.target, BoxTrial.VBox16641.target, BoxTrial.VBox16642.target, BoxTrial.VBox16645.target, BoxTrial.VBox16646.target, BoxTrial.VBox16648.target, BoxTrial.VBox16649.target, BoxTrial.VBox16653.target, BoxTrial.VBox16654.target, BoxTrial.VBox16656.target, BoxTrial.VBox16657.target]
def select (n : ℕ) : Option (Fin 60) := if n < 16602 then (if n < 16571 then (if n < 16524 then (if n < 16504 then (if n < 16499 then (if n = 16497 then some 0 else none) else (if n < 16500 then (if n = 16499 then some 1 else none) else (if n = 16500 then some 2 else none))) else (if n < 16521 then (if n < 16512 then (if n = 16504 then some 3 else none) else (if n = 16512 then some 4 else none)) else (if n < 16522 then (if n = 16521 then some 5 else none) else (if n = 16522 then some 6 else none)))) else (if n < 16551 then (if n < 16540 then (if n < 16538 then (if n = 16524 then some 7 else none) else (if n = 16538 then some 8 else none)) else (if n < 16545 then (if n = 16540 then some 9 else none) else (if n = 16545 then some 10 else none))) else (if n < 16568 then (if n < 16567 then (if n = 16551 then some 11 else none) else (if n = 16567 then some 12 else none)) else (if n < 16570 then (if n = 16568 then some 13 else none) else (if n = 16570 then some 14 else none))))) else (if n < 16587 then (if n < 16577 then (if n < 16574 then (if n = 16571 then some 15 else none) else (if n < 16576 then (if n = 16574 then some 16 else none) else (if n = 16576 then some 17 else none))) else (if n < 16581 then (if n < 16579 then (if n = 16577 then some 18 else none) else (if n = 16579 then some 19 else none)) else (if n < 16582 then (if n = 16581 then some 20 else none) else (if n = 16582 then some 21 else none)))) else (if n < 16594 then (if n < 16590 then (if n < 16588 then (if n = 16587 then some 22 else none) else (if n = 16588 then some 23 else none)) else (if n < 16591 then (if n = 16590 then some 24 else none) else (if n = 16591 then some 25 else none))) else (if n < 16597 then (if n < 16595 then (if n = 16594 then some 26 else none) else (if n = 16595 then some 27 else none)) else (if n < 16598 then (if n = 16597 then some 28 else none) else (if n = 16598 then some 29 else none)))))) else (if n < 16630 then (if n < 16613 then (if n < 16606 then (if n < 16603 then (if n = 16602 then some 30 else none) else (if n < 16605 then (if n = 16603 then some 31 else none) else (if n = 16605 then some 32 else none))) else (if n < 16610 then (if n < 16609 then (if n = 16606 then some 33 else none) else (if n = 16609 then some 34 else none)) else (if n < 16612 then (if n = 16610 then some 35 else none) else (if n = 16612 then some 36 else none)))) else (if n < 16622 then (if n < 16619 then (if n < 16618 then (if n = 16613 then some 37 else none) else (if n = 16618 then some 38 else none)) else (if n < 16621 then (if n = 16619 then some 39 else none) else (if n = 16621 then some 40 else none))) else (if n < 16627 then (if n < 16625 then (if n = 16622 then some 41 else none) else (if n = 16625 then some 42 else none)) else (if n < 16628 then (if n = 16627 then some 43 else none) else (if n = 16628 then some 44 else none))))) else (if n < 16645 then (if n < 16638 then (if n < 16632 then (if n = 16630 then some 45 else none) else (if n < 16633 then (if n = 16632 then some 46 else none) else (if n = 16633 then some 47 else none))) else (if n < 16641 then (if n < 16639 then (if n = 16638 then some 48 else none) else (if n = 16639 then some 49 else none)) else (if n < 16642 then (if n = 16641 then some 50 else none) else (if n = 16642 then some 51 else none)))) else (if n < 16653 then (if n < 16648 then (if n < 16646 then (if n = 16645 then some 52 else none) else (if n = 16646 then some 53 else none)) else (if n < 16649 then (if n = 16648 then some 54 else none) else (if n = 16649 then some 55 else none))) else (if n < 16656 then (if n < 16654 then (if n = 16653 then some 56 else none) else (if n = 16654 then some 57 else none)) else (if n < 16657 then (if n = 16656 then some 58 else none) else (if n = 16657 then some 59 else none))))))
def rows : List ℕ := [16497, 16499, 16500, 16504, 16512, 16521, 16522, 16524, 16538, 16540, 16545, 16551, 16567, 16568, 16570, 16571, 16574, 16576, 16577, 16579, 16581, 16582, 16587, 16588, 16590, 16591, 16594, 16595, 16597, 16598, 16602, 16603, 16605, 16606, 16609, 16610, 16612, 16613, 16618, 16619, 16621, 16622, 16625, 16627, 16628, 16630, 16632, 16633, 16638, 16639, 16641, 16642, 16645, 16646, 16648, 16649, 16653, 16654, 16656, 16657]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g16497
  · exact g16499
  · exact g16500
  · exact g16504
  · exact g16512
  · exact g16521
  · exact g16522
  · exact g16524
  · exact g16538
  · exact g16540
  · exact g16545
  · exact g16551
  · exact g16567
  · exact g16568
  · exact g16570
  · exact g16571
  · exact g16574
  · exact g16576
  · exact g16577
  · exact g16579
  · exact g16581
  · exact g16582
  · exact g16587
  · exact g16588
  · exact g16590
  · exact g16591
  · exact g16594
  · exact g16595
  · exact g16597
  · exact g16598
  · exact g16602
  · exact g16603
  · exact g16605
  · exact g16606
  · exact g16609
  · exact g16610
  · exact g16612
  · exact g16613
  · exact g16618
  · exact g16619
  · exact g16621
  · exact g16622
  · exact g16625
  · exact g16627
  · exact g16628
  · exact g16630
  · exact g16632
  · exact g16633
  · exact g16638
  · exact g16639
  · exact g16641
  · exact g16642
  · exact g16645
  · exact g16646
  · exact g16648
  · exact g16649
  · exact g16653
  · exact g16654
  · exact g16656
  · exact g16657
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk110
