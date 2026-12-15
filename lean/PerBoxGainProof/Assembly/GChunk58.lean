import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK8670
import PerBoxGainProof.Gains.GK8675
import PerBoxGainProof.Gains.GK8678
import PerBoxGainProof.Gains.GK8684
import PerBoxGainProof.Gains.GK8691
import PerBoxGainProof.Gains.GK8692
import PerBoxGainProof.Gains.GK8698
import PerBoxGainProof.Gains.GK8701
import PerBoxGainProof.Gains.GK8702
import PerBoxGainProof.Gains.GK8708
import PerBoxGainProof.Gains.GK8709
import PerBoxGainProof.Gains.GK8713
import PerBoxGainProof.Gains.GK8714
import PerBoxGainProof.Gains.GK8738
import PerBoxGainProof.Gains.GK8747
import PerBoxGainProof.Gains.GK8770
import PerBoxGainProof.Gains.GK8775
import PerBoxGainProof.Gains.GK8777
import PerBoxGainProof.Gains.GK8778
import PerBoxGainProof.Gains.GK8786
import PerBoxGainProof.Gains.GK8798
import PerBoxGainProof.Gains.GK8803
import PerBoxGainProof.Gains.GK8810
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8685
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8711
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8734
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8745
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8764
import PerBoxGainProof.Floors.TAt8681
import PerBoxGainProof.Floors.TAt8682
import PerBoxGainProof.Floors.TAt8694
import PerBoxGainProof.Floors.TAt8695
import PerBoxGainProof.Floors.TAt8706
import PerBoxGainProof.Floors.TAt8730
import PerBoxGainProof.Floors.TAt8731
import PerBoxGainProof.Floors.TAt8733
import PerBoxGainProof.Floors.TAt8737
import PerBoxGainProof.Floors.TAt8740
import PerBoxGainProof.Floors.TAt8741
import PerBoxGainProof.Floors.TAt8750
import PerBoxGainProof.Floors.TAt8761
import PerBoxGainProof.Floors.TAt8762
import PerBoxGainProof.Floors.TAt8765
import PerBoxGainProof.Floors.TAt8768
import PerBoxGainProof.Floors.TAt8771
import PerBoxGainProof.Floors.VAt_c063
namespace BoxTrial.GChunk58
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g8669 : GainClaim 40 BoxTrial.VBox8669.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8669 (by decide +kernel)
theorem g8670 : GainClaim 40 BoxTrial.GK8670.target := BoxTrial.GK8670.gain
theorem g8674 : GainClaim 40 BoxTrial.VBox8674.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8674 (by decide +kernel)
theorem g8675 : GainClaim 40 BoxTrial.GK8675.target := BoxTrial.GK8675.gain
theorem g8677 : GainClaim 40 BoxTrial.VBox8677.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8677 (by decide +kernel)
theorem g8678 : GainClaim 40 BoxTrial.GK8678.target := BoxTrial.GK8678.gain
theorem g8681 : GainClaim 40 BoxTrial.T8681.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8681.marginAt (by decide +kernel)
theorem g8682 : GainClaim 40 BoxTrial.T8682.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8682.marginAt (by decide +kernel)
theorem g8684 : GainClaim 40 BoxTrial.GK8684.target := BoxTrial.GK8684.gain
theorem g8685 : GainClaim 40 BoxTrial.T8685.target := BoxTrial.T8685.gain
theorem g8691 : GainClaim 40 BoxTrial.GK8691.target := BoxTrial.GK8691.gain
theorem g8692 : GainClaim 40 BoxTrial.GK8692.target := BoxTrial.GK8692.gain
theorem g8694 : GainClaim 40 BoxTrial.T8694.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8694.marginAt (by decide +kernel)
theorem g8695 : GainClaim 40 BoxTrial.T8695.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8695.marginAt (by decide +kernel)
theorem g8698 : GainClaim 40 BoxTrial.GK8698.target := BoxTrial.GK8698.gain
theorem g8699 : GainClaim 40 BoxTrial.VBox8699.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8699 (by decide +kernel)
theorem g8701 : GainClaim 40 BoxTrial.GK8701.target := BoxTrial.GK8701.gain
theorem g8702 : GainClaim 40 BoxTrial.GK8702.target := BoxTrial.GK8702.gain
theorem g8706 : GainClaim 40 BoxTrial.T8706.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8706.marginAt (by decide +kernel)
theorem g8708 : GainClaim 40 BoxTrial.GK8708.target := BoxTrial.GK8708.gain
theorem g8709 : GainClaim 40 BoxTrial.GK8709.target := BoxTrial.GK8709.gain
theorem g8711 : GainClaim 40 BoxTrial.T8711.target := BoxTrial.T8711.gain
theorem g8713 : GainClaim 40 BoxTrial.GK8713.target := BoxTrial.GK8713.gain
theorem g8714 : GainClaim 40 BoxTrial.GK8714.target := BoxTrial.GK8714.gain
theorem g8718 : GainClaim 40 BoxTrial.VBox8718.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8718 (by decide +kernel)
theorem g8723 : GainClaim 40 BoxTrial.VBox8723.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8723 (by decide +kernel)
theorem g8730 : GainClaim 40 BoxTrial.T8730.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8730.marginAt (by decide +kernel)
theorem g8731 : GainClaim 40 BoxTrial.T8731.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8731.marginAt (by decide +kernel)
theorem g8733 : GainClaim 40 BoxTrial.T8733.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8733.marginAt (by decide +kernel)
theorem g8734 : GainClaim 40 BoxTrial.T8734.target := BoxTrial.T8734.gain
theorem g8737 : GainClaim 40 BoxTrial.T8737.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8737.marginAt (by decide +kernel)
theorem g8738 : GainClaim 40 BoxTrial.GK8738.target := BoxTrial.GK8738.gain
theorem g8740 : GainClaim 40 BoxTrial.T8740.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8740.marginAt (by decide +kernel)
theorem g8741 : GainClaim 40 BoxTrial.T8741.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8741.marginAt (by decide +kernel)
theorem g8745 : GainClaim 40 BoxTrial.T8745.target := BoxTrial.T8745.gain
theorem g8747 : GainClaim 40 BoxTrial.GK8747.target := BoxTrial.GK8747.gain
theorem g8750 : GainClaim 40 BoxTrial.T8750.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8750.marginAt (by decide +kernel)
theorem g8752 : GainClaim 40 BoxTrial.VBox8752.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8752 (by decide +kernel)
theorem g8761 : GainClaim 40 BoxTrial.T8761.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8761.marginAt (by decide +kernel)
theorem g8762 : GainClaim 40 BoxTrial.T8762.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8762.marginAt (by decide +kernel)
theorem g8764 : GainClaim 40 BoxTrial.T8764.target := BoxTrial.T8764.gain
theorem g8765 : GainClaim 40 BoxTrial.T8765.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8765.marginAt (by decide +kernel)
theorem g8768 : GainClaim 40 BoxTrial.T8768.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8768.marginAt (by decide +kernel)
theorem g8770 : GainClaim 40 BoxTrial.GK8770.target := BoxTrial.GK8770.gain
theorem g8771 : GainClaim 40 BoxTrial.T8771.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8771.marginAt (by decide +kernel)
theorem g8774 : GainClaim 40 BoxTrial.VBox8774.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8774 (by decide +kernel)
theorem g8775 : GainClaim 40 BoxTrial.GK8775.target := BoxTrial.GK8775.gain
theorem g8777 : GainClaim 40 BoxTrial.GK8777.target := BoxTrial.GK8777.gain
theorem g8778 : GainClaim 40 BoxTrial.GK8778.target := BoxTrial.GK8778.gain
theorem g8783 : GainClaim 40 BoxTrial.VBox8783.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8783 (by decide +kernel)
theorem g8784 : GainClaim 40 BoxTrial.VBox8784.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8784 (by decide +kernel)
theorem g8786 : GainClaim 40 BoxTrial.GK8786.target := BoxTrial.GK8786.gain
theorem g8787 : GainClaim 40 BoxTrial.VBox8787.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8787 (by decide +kernel)
theorem g8790 : GainClaim 40 BoxTrial.VBox8790.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8790 (by decide +kernel)
theorem g8791 : GainClaim 40 BoxTrial.VBox8791.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8791 (by decide +kernel)
theorem g8793 : GainClaim 40 BoxTrial.VBox8793.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8793 (by decide +kernel)
theorem g8794 : GainClaim 40 BoxTrial.VBox8794.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8794 (by decide +kernel)
theorem g8798 : GainClaim 40 BoxTrial.GK8798.target := BoxTrial.GK8798.gain
theorem g8803 : GainClaim 40 BoxTrial.GK8803.target := BoxTrial.GK8803.gain
theorem g8810 : GainClaim 40 BoxTrial.GK8810.target := BoxTrial.GK8810.gain
def boxes : Fin 60 → Box := ![BoxTrial.VBox8669.target, BoxTrial.GK8670.target, BoxTrial.VBox8674.target, BoxTrial.GK8675.target, BoxTrial.VBox8677.target, BoxTrial.GK8678.target, BoxTrial.T8681.target, BoxTrial.T8682.target, BoxTrial.GK8684.target, BoxTrial.T8685.target, BoxTrial.GK8691.target, BoxTrial.GK8692.target, BoxTrial.T8694.target, BoxTrial.T8695.target, BoxTrial.GK8698.target, BoxTrial.VBox8699.target, BoxTrial.GK8701.target, BoxTrial.GK8702.target, BoxTrial.T8706.target, BoxTrial.GK8708.target, BoxTrial.GK8709.target, BoxTrial.T8711.target, BoxTrial.GK8713.target, BoxTrial.GK8714.target, BoxTrial.VBox8718.target, BoxTrial.VBox8723.target, BoxTrial.T8730.target, BoxTrial.T8731.target, BoxTrial.T8733.target, BoxTrial.T8734.target, BoxTrial.T8737.target, BoxTrial.GK8738.target, BoxTrial.T8740.target, BoxTrial.T8741.target, BoxTrial.T8745.target, BoxTrial.GK8747.target, BoxTrial.T8750.target, BoxTrial.VBox8752.target, BoxTrial.T8761.target, BoxTrial.T8762.target, BoxTrial.T8764.target, BoxTrial.T8765.target, BoxTrial.T8768.target, BoxTrial.GK8770.target, BoxTrial.T8771.target, BoxTrial.VBox8774.target, BoxTrial.GK8775.target, BoxTrial.GK8777.target, BoxTrial.GK8778.target, BoxTrial.VBox8783.target, BoxTrial.VBox8784.target, BoxTrial.GK8786.target, BoxTrial.VBox8787.target, BoxTrial.VBox8790.target, BoxTrial.VBox8791.target, BoxTrial.VBox8793.target, BoxTrial.VBox8794.target, BoxTrial.GK8798.target, BoxTrial.GK8803.target, BoxTrial.GK8810.target]
def select (n : ℕ) : Option (Fin 60) := if n < 8737 then (if n < 8699 then (if n < 8682 then (if n < 8675 then (if n < 8670 then (if n = 8669 then some 0 else none) else (if n < 8674 then (if n = 8670 then some 1 else none) else (if n = 8674 then some 2 else none))) else (if n < 8678 then (if n < 8677 then (if n = 8675 then some 3 else none) else (if n = 8677 then some 4 else none)) else (if n < 8681 then (if n = 8678 then some 5 else none) else (if n = 8681 then some 6 else none)))) else (if n < 8692 then (if n < 8685 then (if n < 8684 then (if n = 8682 then some 7 else none) else (if n = 8684 then some 8 else none)) else (if n < 8691 then (if n = 8685 then some 9 else none) else (if n = 8691 then some 10 else none))) else (if n < 8695 then (if n < 8694 then (if n = 8692 then some 11 else none) else (if n = 8694 then some 12 else none)) else (if n < 8698 then (if n = 8695 then some 13 else none) else (if n = 8698 then some 14 else none))))) else (if n < 8713 then (if n < 8706 then (if n < 8701 then (if n = 8699 then some 15 else none) else (if n < 8702 then (if n = 8701 then some 16 else none) else (if n = 8702 then some 17 else none))) else (if n < 8709 then (if n < 8708 then (if n = 8706 then some 18 else none) else (if n = 8708 then some 19 else none)) else (if n < 8711 then (if n = 8709 then some 20 else none) else (if n = 8711 then some 21 else none)))) else (if n < 8730 then (if n < 8718 then (if n < 8714 then (if n = 8713 then some 22 else none) else (if n = 8714 then some 23 else none)) else (if n < 8723 then (if n = 8718 then some 24 else none) else (if n = 8723 then some 25 else none))) else (if n < 8733 then (if n < 8731 then (if n = 8730 then some 26 else none) else (if n = 8731 then some 27 else none)) else (if n < 8734 then (if n = 8733 then some 28 else none) else (if n = 8734 then some 29 else none)))))) else (if n < 8774 then (if n < 8752 then (if n < 8741 then (if n < 8738 then (if n = 8737 then some 30 else none) else (if n < 8740 then (if n = 8738 then some 31 else none) else (if n = 8740 then some 32 else none))) else (if n < 8747 then (if n < 8745 then (if n = 8741 then some 33 else none) else (if n = 8745 then some 34 else none)) else (if n < 8750 then (if n = 8747 then some 35 else none) else (if n = 8750 then some 36 else none)))) else (if n < 8765 then (if n < 8762 then (if n < 8761 then (if n = 8752 then some 37 else none) else (if n = 8761 then some 38 else none)) else (if n < 8764 then (if n = 8762 then some 39 else none) else (if n = 8764 then some 40 else none))) else (if n < 8770 then (if n < 8768 then (if n = 8765 then some 41 else none) else (if n = 8768 then some 42 else none)) else (if n < 8771 then (if n = 8770 then some 43 else none) else (if n = 8771 then some 44 else none))))) else (if n < 8787 then (if n < 8778 then (if n < 8775 then (if n = 8774 then some 45 else none) else (if n < 8777 then (if n = 8775 then some 46 else none) else (if n = 8777 then some 47 else none))) else (if n < 8784 then (if n < 8783 then (if n = 8778 then some 48 else none) else (if n = 8783 then some 49 else none)) else (if n < 8786 then (if n = 8784 then some 50 else none) else (if n = 8786 then some 51 else none)))) else (if n < 8794 then (if n < 8791 then (if n < 8790 then (if n = 8787 then some 52 else none) else (if n = 8790 then some 53 else none)) else (if n < 8793 then (if n = 8791 then some 54 else none) else (if n = 8793 then some 55 else none))) else (if n < 8803 then (if n < 8798 then (if n = 8794 then some 56 else none) else (if n = 8798 then some 57 else none)) else (if n < 8810 then (if n = 8803 then some 58 else none) else (if n = 8810 then some 59 else none))))))
def rows : List ℕ := [8669, 8670, 8674, 8675, 8677, 8678, 8681, 8682, 8684, 8685, 8691, 8692, 8694, 8695, 8698, 8699, 8701, 8702, 8706, 8708, 8709, 8711, 8713, 8714, 8718, 8723, 8730, 8731, 8733, 8734, 8737, 8738, 8740, 8741, 8745, 8747, 8750, 8752, 8761, 8762, 8764, 8765, 8768, 8770, 8771, 8774, 8775, 8777, 8778, 8783, 8784, 8786, 8787, 8790, 8791, 8793, 8794, 8798, 8803, 8810]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g8669
  · exact g8670
  · exact g8674
  · exact g8675
  · exact g8677
  · exact g8678
  · exact g8681
  · exact g8682
  · exact g8684
  · exact g8685
  · exact g8691
  · exact g8692
  · exact g8694
  · exact g8695
  · exact g8698
  · exact g8699
  · exact g8701
  · exact g8702
  · exact g8706
  · exact g8708
  · exact g8709
  · exact g8711
  · exact g8713
  · exact g8714
  · exact g8718
  · exact g8723
  · exact g8730
  · exact g8731
  · exact g8733
  · exact g8734
  · exact g8737
  · exact g8738
  · exact g8740
  · exact g8741
  · exact g8745
  · exact g8747
  · exact g8750
  · exact g8752
  · exact g8761
  · exact g8762
  · exact g8764
  · exact g8765
  · exact g8768
  · exact g8770
  · exact g8771
  · exact g8774
  · exact g8775
  · exact g8777
  · exact g8778
  · exact g8783
  · exact g8784
  · exact g8786
  · exact g8787
  · exact g8790
  · exact g8791
  · exact g8793
  · exact g8794
  · exact g8798
  · exact g8803
  · exact g8810
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk58
