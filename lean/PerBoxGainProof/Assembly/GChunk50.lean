import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK7594
import PerBoxGainProof.Gains.GK7602
import PerBoxGainProof.Gains.GK7603
import PerBoxGainProof.Gains.GK7612
import PerBoxGainProof.Gains.GK7615
import PerBoxGainProof.Gains.GK7616
import PerBoxGainProof.Gains.GK7626
import PerBoxGainProof.Gains.GK7638
import PerBoxGainProof.Gains.GK7646
import PerBoxGainProof.Gains.GK7663
import PerBoxGainProof.Gains.GK7670
import PerBoxGainProof.Gains.GK7674
import PerBoxGainProof.Gains.GK7677
import PerBoxGainProof.Gains.GK7692
import PerBoxGainProof.Gains.GK7707
import PerBoxGainProof.Gains.GK7721
import PerBoxGainProof.Floors.TAt7635
import PerBoxGainProof.Floors.TAt7649
import PerBoxGainProof.Floors.TAt7650
import PerBoxGainProof.Floors.TAt7654
import PerBoxGainProof.Floors.TAt7657
import PerBoxGainProof.Floors.TAt7660
import PerBoxGainProof.Floors.TAt7668
import PerBoxGainProof.Floors.TAt7671
import PerBoxGainProof.Floors.TAt7675
import PerBoxGainProof.Floors.TAt7678
import PerBoxGainProof.Floors.TAt7695
import PerBoxGainProof.Floors.TAt7719
import PerBoxGainProof.Floors.TAt7722
import PerBoxGainProof.Floors.VAt_c056
import PerBoxGainProof.Floors.VAt_c057
namespace BoxTrial.GChunk50
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g7594 : GainClaim 40 BoxTrial.GK7594.target := BoxTrial.GK7594.gain
theorem g7597 : GainClaim 40 BoxTrial.VBox7597.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7597 (by decide +kernel)
theorem g7598 : GainClaim 40 BoxTrial.VBox7598.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7598 (by decide +kernel)
theorem g7600 : GainClaim 40 BoxTrial.VBox7600.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7600 (by decide +kernel)
theorem g7602 : GainClaim 40 BoxTrial.GK7602.target := BoxTrial.GK7602.gain
theorem g7603 : GainClaim 40 BoxTrial.GK7603.target := BoxTrial.GK7603.gain
theorem g7612 : GainClaim 40 BoxTrial.GK7612.target := BoxTrial.GK7612.gain
theorem g7615 : GainClaim 40 BoxTrial.GK7615.target := BoxTrial.GK7615.gain
theorem g7616 : GainClaim 40 BoxTrial.GK7616.target := BoxTrial.GK7616.gain
theorem g7621 : GainClaim 40 BoxTrial.VBox7621.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7621 (by decide +kernel)
theorem g7622 : GainClaim 40 BoxTrial.VBox7622.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7622 (by decide +kernel)
theorem g7625 : GainClaim 40 BoxTrial.VBox7625.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7625 (by decide +kernel)
theorem g7626 : GainClaim 40 BoxTrial.GK7626.target := BoxTrial.GK7626.gain
theorem g7628 : GainClaim 40 BoxTrial.VBox7628.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7628 (by decide +kernel)
theorem g7629 : GainClaim 40 BoxTrial.VBox7629.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7629 (by decide +kernel)
theorem g7635 : GainClaim 40 BoxTrial.T7635.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7635.marginAt (by decide +kernel)
theorem g7637 : GainClaim 40 BoxTrial.VBox7637.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7637 (by decide +kernel)
theorem g7638 : GainClaim 40 BoxTrial.GK7638.target := BoxTrial.GK7638.gain
theorem g7645 : GainClaim 40 BoxTrial.VBox7645.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7645 (by decide +kernel)
theorem g7646 : GainClaim 40 BoxTrial.GK7646.target := BoxTrial.GK7646.gain
theorem g7649 : GainClaim 40 BoxTrial.T7649.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7649.marginAt (by decide +kernel)
theorem g7650 : GainClaim 40 BoxTrial.T7650.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7650.marginAt (by decide +kernel)
theorem g7653 : GainClaim 40 BoxTrial.VBox7653.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7653 (by decide +kernel)
theorem g7654 : GainClaim 40 BoxTrial.T7654.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7654.marginAt (by decide +kernel)
theorem g7656 : GainClaim 40 BoxTrial.VBox7656.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7656 (by decide +kernel)
theorem g7657 : GainClaim 40 BoxTrial.T7657.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7657.marginAt (by decide +kernel)
theorem g7660 : GainClaim 40 BoxTrial.T7660.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7660.marginAt (by decide +kernel)
theorem g7662 : GainClaim 40 BoxTrial.VBox7662.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7662 (by decide +kernel)
theorem g7663 : GainClaim 40 BoxTrial.GK7663.target := BoxTrial.GK7663.gain
theorem g7667 : GainClaim 40 BoxTrial.VBox7667.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7667 (by decide +kernel)
theorem g7668 : GainClaim 40 BoxTrial.T7668.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7668.marginAt (by decide +kernel)
theorem g7670 : GainClaim 40 BoxTrial.GK7670.target := BoxTrial.GK7670.gain
theorem g7671 : GainClaim 40 BoxTrial.T7671.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7671.marginAt (by decide +kernel)
theorem g7674 : GainClaim 40 BoxTrial.GK7674.target := BoxTrial.GK7674.gain
theorem g7675 : GainClaim 40 BoxTrial.T7675.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7675.marginAt (by decide +kernel)
theorem g7677 : GainClaim 40 BoxTrial.GK7677.target := BoxTrial.GK7677.gain
theorem g7678 : GainClaim 40 BoxTrial.T7678.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7678.marginAt (by decide +kernel)
theorem g7683 : GainClaim 40 BoxTrial.VBox7683.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7683 (by decide +kernel)
theorem g7684 : GainClaim 40 BoxTrial.VBox7684.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7684 (by decide +kernel)
theorem g7686 : GainClaim 40 BoxTrial.VBox7686.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7686 (by decide +kernel)
theorem g7687 : GainClaim 40 BoxTrial.VBox7687.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7687 (by decide +kernel)
theorem g7691 : GainClaim 40 BoxTrial.VBox7691.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7691 (by decide +kernel)
theorem g7692 : GainClaim 40 BoxTrial.GK7692.target := BoxTrial.GK7692.gain
theorem g7694 : GainClaim 40 BoxTrial.VBox7694.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7694 (by decide +kernel)
theorem g7695 : GainClaim 40 BoxTrial.T7695.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7695.marginAt (by decide +kernel)
theorem g7698 : GainClaim 40 BoxTrial.VBox7698.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7698 (by decide +kernel)
theorem g7699 : GainClaim 40 BoxTrial.VBox7699.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7699 (by decide +kernel)
theorem g7701 : GainClaim 40 BoxTrial.VBox7701.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7701 (by decide +kernel)
theorem g7702 : GainClaim 40 BoxTrial.VBox7702.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7702 (by decide +kernel)
theorem g7706 : GainClaim 40 BoxTrial.VBox7706.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c056.marginAt_7706 (by decide +kernel)
theorem g7707 : GainClaim 40 BoxTrial.GK7707.target := BoxTrial.GK7707.gain
theorem g7710 : GainClaim 40 BoxTrial.VBox7710.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7710 (by decide +kernel)
theorem g7711 : GainClaim 40 BoxTrial.VBox7711.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7711 (by decide +kernel)
theorem g7713 : GainClaim 40 BoxTrial.VBox7713.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7713 (by decide +kernel)
theorem g7714 : GainClaim 40 BoxTrial.VBox7714.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7714 (by decide +kernel)
theorem g7718 : GainClaim 40 BoxTrial.VBox7718.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7718 (by decide +kernel)
theorem g7719 : GainClaim 40 BoxTrial.T7719.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7719.marginAt (by decide +kernel)
theorem g7721 : GainClaim 40 BoxTrial.GK7721.target := BoxTrial.GK7721.gain
theorem g7722 : GainClaim 40 BoxTrial.T7722.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7722.marginAt (by decide +kernel)
theorem g7725 : GainClaim 40 BoxTrial.VBox7725.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7725 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.GK7594.target, BoxTrial.VBox7597.target, BoxTrial.VBox7598.target, BoxTrial.VBox7600.target, BoxTrial.GK7602.target, BoxTrial.GK7603.target, BoxTrial.GK7612.target, BoxTrial.GK7615.target, BoxTrial.GK7616.target, BoxTrial.VBox7621.target, BoxTrial.VBox7622.target, BoxTrial.VBox7625.target, BoxTrial.GK7626.target, BoxTrial.VBox7628.target, BoxTrial.VBox7629.target, BoxTrial.T7635.target, BoxTrial.VBox7637.target, BoxTrial.GK7638.target, BoxTrial.VBox7645.target, BoxTrial.GK7646.target, BoxTrial.T7649.target, BoxTrial.T7650.target, BoxTrial.VBox7653.target, BoxTrial.T7654.target, BoxTrial.VBox7656.target, BoxTrial.T7657.target, BoxTrial.T7660.target, BoxTrial.VBox7662.target, BoxTrial.GK7663.target, BoxTrial.VBox7667.target, BoxTrial.T7668.target, BoxTrial.GK7670.target, BoxTrial.T7671.target, BoxTrial.GK7674.target, BoxTrial.T7675.target, BoxTrial.GK7677.target, BoxTrial.T7678.target, BoxTrial.VBox7683.target, BoxTrial.VBox7684.target, BoxTrial.VBox7686.target, BoxTrial.VBox7687.target, BoxTrial.VBox7691.target, BoxTrial.GK7692.target, BoxTrial.VBox7694.target, BoxTrial.T7695.target, BoxTrial.VBox7698.target, BoxTrial.VBox7699.target, BoxTrial.VBox7701.target, BoxTrial.VBox7702.target, BoxTrial.VBox7706.target, BoxTrial.GK7707.target, BoxTrial.VBox7710.target, BoxTrial.VBox7711.target, BoxTrial.VBox7713.target, BoxTrial.VBox7714.target, BoxTrial.VBox7718.target, BoxTrial.T7719.target, BoxTrial.GK7721.target, BoxTrial.T7722.target, BoxTrial.VBox7725.target]
def select (n : ℕ) : Option (Fin 60) := if n < 7668 then (if n < 7635 then (if n < 7615 then (if n < 7600 then (if n < 7597 then (if n = 7594 then some 0 else none) else (if n < 7598 then (if n = 7597 then some 1 else none) else (if n = 7598 then some 2 else none))) else (if n < 7603 then (if n < 7602 then (if n = 7600 then some 3 else none) else (if n = 7602 then some 4 else none)) else (if n < 7612 then (if n = 7603 then some 5 else none) else (if n = 7612 then some 6 else none)))) else (if n < 7625 then (if n < 7621 then (if n < 7616 then (if n = 7615 then some 7 else none) else (if n = 7616 then some 8 else none)) else (if n < 7622 then (if n = 7621 then some 9 else none) else (if n = 7622 then some 10 else none))) else (if n < 7628 then (if n < 7626 then (if n = 7625 then some 11 else none) else (if n = 7626 then some 12 else none)) else (if n < 7629 then (if n = 7628 then some 13 else none) else (if n = 7629 then some 14 else none))))) else (if n < 7653 then (if n < 7645 then (if n < 7637 then (if n = 7635 then some 15 else none) else (if n < 7638 then (if n = 7637 then some 16 else none) else (if n = 7638 then some 17 else none))) else (if n < 7649 then (if n < 7646 then (if n = 7645 then some 18 else none) else (if n = 7646 then some 19 else none)) else (if n < 7650 then (if n = 7649 then some 20 else none) else (if n = 7650 then some 21 else none)))) else (if n < 7660 then (if n < 7656 then (if n < 7654 then (if n = 7653 then some 22 else none) else (if n = 7654 then some 23 else none)) else (if n < 7657 then (if n = 7656 then some 24 else none) else (if n = 7657 then some 25 else none))) else (if n < 7663 then (if n < 7662 then (if n = 7660 then some 26 else none) else (if n = 7662 then some 27 else none)) else (if n < 7667 then (if n = 7663 then some 28 else none) else (if n = 7667 then some 29 else none)))))) else (if n < 7698 then (if n < 7683 then (if n < 7674 then (if n < 7670 then (if n = 7668 then some 30 else none) else (if n < 7671 then (if n = 7670 then some 31 else none) else (if n = 7671 then some 32 else none))) else (if n < 7677 then (if n < 7675 then (if n = 7674 then some 33 else none) else (if n = 7675 then some 34 else none)) else (if n < 7678 then (if n = 7677 then some 35 else none) else (if n = 7678 then some 36 else none)))) else (if n < 7691 then (if n < 7686 then (if n < 7684 then (if n = 7683 then some 37 else none) else (if n = 7684 then some 38 else none)) else (if n < 7687 then (if n = 7686 then some 39 else none) else (if n = 7687 then some 40 else none))) else (if n < 7694 then (if n < 7692 then (if n = 7691 then some 41 else none) else (if n = 7692 then some 42 else none)) else (if n < 7695 then (if n = 7694 then some 43 else none) else (if n = 7695 then some 44 else none))))) else (if n < 7711 then (if n < 7702 then (if n < 7699 then (if n = 7698 then some 45 else none) else (if n < 7701 then (if n = 7699 then some 46 else none) else (if n = 7701 then some 47 else none))) else (if n < 7707 then (if n < 7706 then (if n = 7702 then some 48 else none) else (if n = 7706 then some 49 else none)) else (if n < 7710 then (if n = 7707 then some 50 else none) else (if n = 7710 then some 51 else none)))) else (if n < 7719 then (if n < 7714 then (if n < 7713 then (if n = 7711 then some 52 else none) else (if n = 7713 then some 53 else none)) else (if n < 7718 then (if n = 7714 then some 54 else none) else (if n = 7718 then some 55 else none))) else (if n < 7722 then (if n < 7721 then (if n = 7719 then some 56 else none) else (if n = 7721 then some 57 else none)) else (if n < 7725 then (if n = 7722 then some 58 else none) else (if n = 7725 then some 59 else none))))))
def rows : List ℕ := [7594, 7597, 7598, 7600, 7602, 7603, 7612, 7615, 7616, 7621, 7622, 7625, 7626, 7628, 7629, 7635, 7637, 7638, 7645, 7646, 7649, 7650, 7653, 7654, 7656, 7657, 7660, 7662, 7663, 7667, 7668, 7670, 7671, 7674, 7675, 7677, 7678, 7683, 7684, 7686, 7687, 7691, 7692, 7694, 7695, 7698, 7699, 7701, 7702, 7706, 7707, 7710, 7711, 7713, 7714, 7718, 7719, 7721, 7722, 7725]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g7594
  · exact g7597
  · exact g7598
  · exact g7600
  · exact g7602
  · exact g7603
  · exact g7612
  · exact g7615
  · exact g7616
  · exact g7621
  · exact g7622
  · exact g7625
  · exact g7626
  · exact g7628
  · exact g7629
  · exact g7635
  · exact g7637
  · exact g7638
  · exact g7645
  · exact g7646
  · exact g7649
  · exact g7650
  · exact g7653
  · exact g7654
  · exact g7656
  · exact g7657
  · exact g7660
  · exact g7662
  · exact g7663
  · exact g7667
  · exact g7668
  · exact g7670
  · exact g7671
  · exact g7674
  · exact g7675
  · exact g7677
  · exact g7678
  · exact g7683
  · exact g7684
  · exact g7686
  · exact g7687
  · exact g7691
  · exact g7692
  · exact g7694
  · exact g7695
  · exact g7698
  · exact g7699
  · exact g7701
  · exact g7702
  · exact g7706
  · exact g7707
  · exact g7710
  · exact g7711
  · exact g7713
  · exact g7714
  · exact g7718
  · exact g7719
  · exact g7721
  · exact g7722
  · exact g7725
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk50
