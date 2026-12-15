import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK15630
import PerBoxGainProof.Gains.GK15631
import PerBoxGainProof.Gains.GK15636
import PerBoxGainProof.Gains.GK15637
import PerBoxGainProof.Gains.GK15639
import PerBoxGainProof.Gains.GK15640
import PerBoxGainProof.Gains.GK15644
import PerBoxGainProof.Gains.GK15648
import PerBoxGainProof.Gains.GK15649
import PerBoxGainProof.Gains.GK15650
import PerBoxGainProof.Gains.GK15652
import PerBoxGainProof.Gains.GK15653
import PerBoxGainProof.Gains.GK15655
import PerBoxGainProof.Gains.GK15656
import PerBoxGainProof.Gains.GK15659
import PerBoxGainProof.Gains.GK15660
import PerBoxGainProof.Gains.GK15662
import PerBoxGainProof.Gains.GK15663
import PerBoxGainProof.Gains.GK15666
import PerBoxGainProof.Gains.GK15667
import PerBoxGainProof.Gains.GK15670
import PerBoxGainProof.Gains.GK15673
import PerBoxGainProof.Gains.GK15678
import PerBoxGainProof.Gains.GK15683
import PerBoxGainProof.Gains.GK15706
import PerBoxGainProof.Gains.GK15707
import PerBoxGainProof.Gains.GK15719
import PerBoxGainProof.Gains.GK15720
import PerBoxGainProof.Gains.GK15725
import PerBoxGainProof.Gains.GK15726
import PerBoxGainProof.Gains.GK15729
import PerBoxGainProof.Gains.GK15735
import PerBoxGainProof.Gains.GK15741
import PerBoxGainProof.Gains.GK15742
import PerBoxGainProof.Gains.GK15745
import PerBoxGainProof.Gains.GK15746
import PerBoxGainProof.Gains.GK15747
import PerBoxGainProof.Gains.GK15749
import PerBoxGainProof.Gains.GK15753
import PerBoxGainProof.Gains.GK15754
import PerBoxGainProof.Gains.GK15756
import PerBoxGainProof.Gains.GK15786
import PerBoxGainProof.Gains.QKTQ15712Q32
import PerBoxGainProof.Gains.QKTQ15734Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15694Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15696Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15697Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15700Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15701Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15704Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15713Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15714Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15716Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15717Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15727Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15733Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15770Q32
import PerBoxGainProof.Floors.TQAt15693Q32
import PerBoxGainProof.Floors.TQAt15703Q32
import PerBoxGainProof.Floors.TQAt15765Q32
namespace BoxTrial.GChunk105
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g15630 : GainClaim 40 BoxTrial.GK15630.target := BoxTrial.GK15630.gain
theorem g15631 : GainClaim 40 BoxTrial.GK15631.target := BoxTrial.GK15631.gain
theorem g15636 : GainClaim 40 BoxTrial.GK15636.target := BoxTrial.GK15636.gain
theorem g15637 : GainClaim 40 BoxTrial.GK15637.target := BoxTrial.GK15637.gain
theorem g15639 : GainClaim 40 BoxTrial.GK15639.target := BoxTrial.GK15639.gain
theorem g15640 : GainClaim 40 BoxTrial.GK15640.target := BoxTrial.GK15640.gain
theorem g15644 : GainClaim 40 BoxTrial.GK15644.target := BoxTrial.GK15644.gain
theorem g15648 : GainClaim 40 BoxTrial.GK15648.target := BoxTrial.GK15648.gain
theorem g15649 : GainClaim 40 BoxTrial.GK15649.target := BoxTrial.GK15649.gain
theorem g15650 : GainClaim 40 BoxTrial.GK15650.target := BoxTrial.GK15650.gain
theorem g15652 : GainClaim 40 BoxTrial.GK15652.target := BoxTrial.GK15652.gain
theorem g15653 : GainClaim 40 BoxTrial.GK15653.target := BoxTrial.GK15653.gain
theorem g15655 : GainClaim 40 BoxTrial.GK15655.target := BoxTrial.GK15655.gain
theorem g15656 : GainClaim 40 BoxTrial.GK15656.target := BoxTrial.GK15656.gain
theorem g15659 : GainClaim 40 BoxTrial.GK15659.target := BoxTrial.GK15659.gain
theorem g15660 : GainClaim 40 BoxTrial.GK15660.target := BoxTrial.GK15660.gain
theorem g15662 : GainClaim 40 BoxTrial.GK15662.target := BoxTrial.GK15662.gain
theorem g15663 : GainClaim 40 BoxTrial.GK15663.target := BoxTrial.GK15663.gain
theorem g15666 : GainClaim 40 BoxTrial.GK15666.target := BoxTrial.GK15666.gain
theorem g15667 : GainClaim 40 BoxTrial.GK15667.target := BoxTrial.GK15667.gain
theorem g15670 : GainClaim 40 BoxTrial.GK15670.target := BoxTrial.GK15670.gain
theorem g15673 : GainClaim 40 BoxTrial.GK15673.target := BoxTrial.GK15673.gain
theorem g15678 : GainClaim 40 BoxTrial.GK15678.target := BoxTrial.GK15678.gain
theorem g15683 : GainClaim 40 BoxTrial.GK15683.target := BoxTrial.GK15683.gain
theorem g15693 : GainClaim 40 BoxTrial.TQ15693Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15693Q32.marginAt (by decide +kernel)
theorem g15694 : GainClaim 40 BoxTrial.TQ15694Q64.target := BoxTrial.TQ15694Q64.gain
theorem g15696 : GainClaim 40 BoxTrial.TQ15696Q32.target := BoxTrial.TQ15696Q32.gain
theorem g15697 : GainClaim 40 BoxTrial.TQ15697Q64.target := BoxTrial.TQ15697Q64.gain
theorem g15700 : GainClaim 40 BoxTrial.TQ15700Q32.target := BoxTrial.TQ15700Q32.gain
theorem g15701 : GainClaim 40 BoxTrial.TQ15701Q64.target := BoxTrial.TQ15701Q64.gain
theorem g15703 : GainClaim 40 BoxTrial.TQ15703Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15703Q32.marginAt (by decide +kernel)
theorem g15704 : GainClaim 40 BoxTrial.TQ15704Q64.target := BoxTrial.TQ15704Q64.gain
theorem g15706 : GainClaim 40 BoxTrial.GK15706.target := BoxTrial.GK15706.gain
theorem g15707 : GainClaim 40 BoxTrial.GK15707.target := BoxTrial.GK15707.gain
theorem g15712 : GainClaim 40 BoxTrial.QKTQ15712Q32.target := BoxTrial.QKTQ15712Q32.gain
theorem g15713 : GainClaim 40 BoxTrial.TQ15713Q64.target := BoxTrial.TQ15713Q64.gain
theorem g15714 : GainClaim 40 BoxTrial.TQ15714Q64.target := BoxTrial.TQ15714Q64.gain
theorem g15716 : GainClaim 40 BoxTrial.TQ15716Q64.target := BoxTrial.TQ15716Q64.gain
theorem g15717 : GainClaim 40 BoxTrial.TQ15717Q64.target := BoxTrial.TQ15717Q64.gain
theorem g15719 : GainClaim 40 BoxTrial.GK15719.target := BoxTrial.GK15719.gain
theorem g15720 : GainClaim 40 BoxTrial.GK15720.target := BoxTrial.GK15720.gain
theorem g15725 : GainClaim 40 BoxTrial.GK15725.target := BoxTrial.GK15725.gain
theorem g15726 : GainClaim 40 BoxTrial.GK15726.target := BoxTrial.GK15726.gain
theorem g15727 : GainClaim 40 BoxTrial.TQ15727Q32.target := BoxTrial.TQ15727Q32.gain
theorem g15729 : GainClaim 40 BoxTrial.GK15729.target := BoxTrial.GK15729.gain
theorem g15733 : GainClaim 40 BoxTrial.TQ15733Q64.target := BoxTrial.TQ15733Q64.gain
theorem g15734 : GainClaim 40 BoxTrial.QKTQ15734Q32.target := BoxTrial.QKTQ15734Q32.gain
theorem g15735 : GainClaim 40 BoxTrial.GK15735.target := BoxTrial.GK15735.gain
theorem g15741 : GainClaim 40 BoxTrial.GK15741.target := BoxTrial.GK15741.gain
theorem g15742 : GainClaim 40 BoxTrial.GK15742.target := BoxTrial.GK15742.gain
theorem g15745 : GainClaim 40 BoxTrial.GK15745.target := BoxTrial.GK15745.gain
theorem g15746 : GainClaim 40 BoxTrial.GK15746.target := BoxTrial.GK15746.gain
theorem g15747 : GainClaim 40 BoxTrial.GK15747.target := BoxTrial.GK15747.gain
theorem g15749 : GainClaim 40 BoxTrial.GK15749.target := BoxTrial.GK15749.gain
theorem g15753 : GainClaim 40 BoxTrial.GK15753.target := BoxTrial.GK15753.gain
theorem g15754 : GainClaim 40 BoxTrial.GK15754.target := BoxTrial.GK15754.gain
theorem g15756 : GainClaim 40 BoxTrial.GK15756.target := BoxTrial.GK15756.gain
theorem g15765 : GainClaim 40 BoxTrial.TQ15765Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15765Q32.marginAt (by decide +kernel)
theorem g15770 : GainClaim 40 BoxTrial.TQ15770Q32.target := BoxTrial.TQ15770Q32.gain
theorem g15786 : GainClaim 40 BoxTrial.GK15786.target := BoxTrial.GK15786.gain
def boxes : Fin 60 → Box := ![BoxTrial.GK15630.target, BoxTrial.GK15631.target, BoxTrial.GK15636.target, BoxTrial.GK15637.target, BoxTrial.GK15639.target, BoxTrial.GK15640.target, BoxTrial.GK15644.target, BoxTrial.GK15648.target, BoxTrial.GK15649.target, BoxTrial.GK15650.target, BoxTrial.GK15652.target, BoxTrial.GK15653.target, BoxTrial.GK15655.target, BoxTrial.GK15656.target, BoxTrial.GK15659.target, BoxTrial.GK15660.target, BoxTrial.GK15662.target, BoxTrial.GK15663.target, BoxTrial.GK15666.target, BoxTrial.GK15667.target, BoxTrial.GK15670.target, BoxTrial.GK15673.target, BoxTrial.GK15678.target, BoxTrial.GK15683.target, BoxTrial.TQ15693Q32.target, BoxTrial.TQ15694Q64.target, BoxTrial.TQ15696Q32.target, BoxTrial.TQ15697Q64.target, BoxTrial.TQ15700Q32.target, BoxTrial.TQ15701Q64.target, BoxTrial.TQ15703Q32.target, BoxTrial.TQ15704Q64.target, BoxTrial.GK15706.target, BoxTrial.GK15707.target, BoxTrial.QKTQ15712Q32.target, BoxTrial.TQ15713Q64.target, BoxTrial.TQ15714Q64.target, BoxTrial.TQ15716Q64.target, BoxTrial.TQ15717Q64.target, BoxTrial.GK15719.target, BoxTrial.GK15720.target, BoxTrial.GK15725.target, BoxTrial.GK15726.target, BoxTrial.TQ15727Q32.target, BoxTrial.GK15729.target, BoxTrial.TQ15733Q64.target, BoxTrial.QKTQ15734Q32.target, BoxTrial.GK15735.target, BoxTrial.GK15741.target, BoxTrial.GK15742.target, BoxTrial.GK15745.target, BoxTrial.GK15746.target, BoxTrial.GK15747.target, BoxTrial.GK15749.target, BoxTrial.GK15753.target, BoxTrial.GK15754.target, BoxTrial.GK15756.target, BoxTrial.TQ15765Q32.target, BoxTrial.TQ15770Q32.target, BoxTrial.GK15786.target]
def select (n : ℕ) : Option (Fin 60) := if n < 15703 then (if n < 15660 then (if n < 15648 then (if n < 15637 then (if n < 15631 then (if n = 15630 then some 0 else none) else (if n < 15636 then (if n = 15631 then some 1 else none) else (if n = 15636 then some 2 else none))) else (if n < 15640 then (if n < 15639 then (if n = 15637 then some 3 else none) else (if n = 15639 then some 4 else none)) else (if n < 15644 then (if n = 15640 then some 5 else none) else (if n = 15644 then some 6 else none)))) else (if n < 15653 then (if n < 15650 then (if n < 15649 then (if n = 15648 then some 7 else none) else (if n = 15649 then some 8 else none)) else (if n < 15652 then (if n = 15650 then some 9 else none) else (if n = 15652 then some 10 else none))) else (if n < 15656 then (if n < 15655 then (if n = 15653 then some 11 else none) else (if n = 15655 then some 12 else none)) else (if n < 15659 then (if n = 15656 then some 13 else none) else (if n = 15659 then some 14 else none))))) else (if n < 15678 then (if n < 15666 then (if n < 15662 then (if n = 15660 then some 15 else none) else (if n < 15663 then (if n = 15662 then some 16 else none) else (if n = 15663 then some 17 else none))) else (if n < 15670 then (if n < 15667 then (if n = 15666 then some 18 else none) else (if n = 15667 then some 19 else none)) else (if n < 15673 then (if n = 15670 then some 20 else none) else (if n = 15673 then some 21 else none)))) else (if n < 15696 then (if n < 15693 then (if n < 15683 then (if n = 15678 then some 22 else none) else (if n = 15683 then some 23 else none)) else (if n < 15694 then (if n = 15693 then some 24 else none) else (if n = 15694 then some 25 else none))) else (if n < 15700 then (if n < 15697 then (if n = 15696 then some 26 else none) else (if n = 15697 then some 27 else none)) else (if n < 15701 then (if n = 15700 then some 28 else none) else (if n = 15701 then some 29 else none)))))) else (if n < 15733 then (if n < 15716 then (if n < 15707 then (if n < 15704 then (if n = 15703 then some 30 else none) else (if n < 15706 then (if n = 15704 then some 31 else none) else (if n = 15706 then some 32 else none))) else (if n < 15713 then (if n < 15712 then (if n = 15707 then some 33 else none) else (if n = 15712 then some 34 else none)) else (if n < 15714 then (if n = 15713 then some 35 else none) else (if n = 15714 then some 36 else none)))) else (if n < 15725 then (if n < 15719 then (if n < 15717 then (if n = 15716 then some 37 else none) else (if n = 15717 then some 38 else none)) else (if n < 15720 then (if n = 15719 then some 39 else none) else (if n = 15720 then some 40 else none))) else (if n < 15727 then (if n < 15726 then (if n = 15725 then some 41 else none) else (if n = 15726 then some 42 else none)) else (if n < 15729 then (if n = 15727 then some 43 else none) else (if n = 15729 then some 44 else none))))) else (if n < 15747 then (if n < 15741 then (if n < 15734 then (if n = 15733 then some 45 else none) else (if n < 15735 then (if n = 15734 then some 46 else none) else (if n = 15735 then some 47 else none))) else (if n < 15745 then (if n < 15742 then (if n = 15741 then some 48 else none) else (if n = 15742 then some 49 else none)) else (if n < 15746 then (if n = 15745 then some 50 else none) else (if n = 15746 then some 51 else none)))) else (if n < 15756 then (if n < 15753 then (if n < 15749 then (if n = 15747 then some 52 else none) else (if n = 15749 then some 53 else none)) else (if n < 15754 then (if n = 15753 then some 54 else none) else (if n = 15754 then some 55 else none))) else (if n < 15770 then (if n < 15765 then (if n = 15756 then some 56 else none) else (if n = 15765 then some 57 else none)) else (if n < 15786 then (if n = 15770 then some 58 else none) else (if n = 15786 then some 59 else none))))))
def rows : List ℕ := [15630, 15631, 15636, 15637, 15639, 15640, 15644, 15648, 15649, 15650, 15652, 15653, 15655, 15656, 15659, 15660, 15662, 15663, 15666, 15667, 15670, 15673, 15678, 15683, 15693, 15694, 15696, 15697, 15700, 15701, 15703, 15704, 15706, 15707, 15712, 15713, 15714, 15716, 15717, 15719, 15720, 15725, 15726, 15727, 15729, 15733, 15734, 15735, 15741, 15742, 15745, 15746, 15747, 15749, 15753, 15754, 15756, 15765, 15770, 15786]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g15630
  · exact g15631
  · exact g15636
  · exact g15637
  · exact g15639
  · exact g15640
  · exact g15644
  · exact g15648
  · exact g15649
  · exact g15650
  · exact g15652
  · exact g15653
  · exact g15655
  · exact g15656
  · exact g15659
  · exact g15660
  · exact g15662
  · exact g15663
  · exact g15666
  · exact g15667
  · exact g15670
  · exact g15673
  · exact g15678
  · exact g15683
  · exact g15693
  · exact g15694
  · exact g15696
  · exact g15697
  · exact g15700
  · exact g15701
  · exact g15703
  · exact g15704
  · exact g15706
  · exact g15707
  · exact g15712
  · exact g15713
  · exact g15714
  · exact g15716
  · exact g15717
  · exact g15719
  · exact g15720
  · exact g15725
  · exact g15726
  · exact g15727
  · exact g15729
  · exact g15733
  · exact g15734
  · exact g15735
  · exact g15741
  · exact g15742
  · exact g15745
  · exact g15746
  · exact g15747
  · exact g15749
  · exact g15753
  · exact g15754
  · exact g15756
  · exact g15765
  · exact g15770
  · exact g15786
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk105
