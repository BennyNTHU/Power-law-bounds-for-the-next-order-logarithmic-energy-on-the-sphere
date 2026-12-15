import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK14778
import PerBoxGainProof.Gains.GK14813
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14711
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14730
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14731
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14738
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14741
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14805
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14806
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14812
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14816
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14817
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14819
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14820
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14826
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14827
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14829
import PerBoxGainProof.Floors.TAt14715
import PerBoxGainProof.Floors.TAt14718
import PerBoxGainProof.Floors.TAt14733
import PerBoxGainProof.Floors.TAt14734
import PerBoxGainProof.Floors.TAt14748
import PerBoxGainProof.Floors.TAt14809
import PerBoxGainProof.Enclosures.QMBoxes.TQ14719Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14723Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14726Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14742Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14746Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14754Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14757Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14762Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14765Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14769Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14772Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14777Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14781Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14786Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14789Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14793Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14796Q32
import PerBoxGainProof.Floors.TQAt14716Q32
import PerBoxGainProof.Floors.TQAt14722Q32
import PerBoxGainProof.Floors.TQAt14725Q32
import PerBoxGainProof.Floors.TQAt14739Q32
import PerBoxGainProof.Floors.TQAt14745Q32
import PerBoxGainProof.Floors.TQAt14749Q32
import PerBoxGainProof.Floors.TQAt14755Q32
import PerBoxGainProof.Floors.TQAt14758Q32
import PerBoxGainProof.Floors.TQAt14763Q32
import PerBoxGainProof.Floors.TQAt14766Q32
import PerBoxGainProof.Floors.TQAt14770Q32
import PerBoxGainProof.Floors.TQAt14773Q32
import PerBoxGainProof.Floors.TQAt14780Q32
import PerBoxGainProof.Floors.TQAt14785Q32
import PerBoxGainProof.Floors.TQAt14788Q32
import PerBoxGainProof.Floors.TQAt14792Q32
import PerBoxGainProof.Floors.TQAt14795Q32
import PerBoxGainProof.Floors.VAt_c098
namespace BoxTrial.GChunk98
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g14711 : GainClaim 40 BoxTrial.T14711.target := BoxTrial.T14711.gain
theorem g14715 : GainClaim 40 BoxTrial.T14715.target := gainClaim_of_at (by norm_num) BoxTrial.TAt14715.marginAt (by decide +kernel)
theorem g14716 : GainClaim 40 BoxTrial.TQ14716Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14716Q32.marginAt (by decide +kernel)
theorem g14718 : GainClaim 40 BoxTrial.T14718.target := gainClaim_of_at (by norm_num) BoxTrial.TAt14718.marginAt (by decide +kernel)
theorem g14719 : GainClaim 40 BoxTrial.TQ14719Q32.target := BoxTrial.TQ14719Q32.gain
theorem g14722 : GainClaim 40 BoxTrial.TQ14722Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14722Q32.marginAt (by decide +kernel)
theorem g14723 : GainClaim 40 BoxTrial.TQ14723Q32.target := BoxTrial.TQ14723Q32.gain
theorem g14725 : GainClaim 40 BoxTrial.TQ14725Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14725Q32.marginAt (by decide +kernel)
theorem g14726 : GainClaim 40 BoxTrial.TQ14726Q32.target := BoxTrial.TQ14726Q32.gain
theorem g14730 : GainClaim 40 BoxTrial.T14730.target := BoxTrial.T14730.gain
theorem g14731 : GainClaim 40 BoxTrial.T14731.target := BoxTrial.T14731.gain
theorem g14733 : GainClaim 40 BoxTrial.T14733.target := gainClaim_of_at (by norm_num) BoxTrial.TAt14733.marginAt (by decide +kernel)
theorem g14734 : GainClaim 40 BoxTrial.T14734.target := gainClaim_of_at (by norm_num) BoxTrial.TAt14734.marginAt (by decide +kernel)
theorem g14738 : GainClaim 40 BoxTrial.T14738.target := BoxTrial.T14738.gain
theorem g14739 : GainClaim 40 BoxTrial.TQ14739Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14739Q32.marginAt (by decide +kernel)
theorem g14741 : GainClaim 40 BoxTrial.T14741.target := BoxTrial.T14741.gain
theorem g14742 : GainClaim 40 BoxTrial.TQ14742Q32.target := BoxTrial.TQ14742Q32.gain
theorem g14745 : GainClaim 40 BoxTrial.TQ14745Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14745Q32.marginAt (by decide +kernel)
theorem g14746 : GainClaim 40 BoxTrial.TQ14746Q32.target := BoxTrial.TQ14746Q32.gain
theorem g14748 : GainClaim 40 BoxTrial.T14748.target := gainClaim_of_at (by norm_num) BoxTrial.TAt14748.marginAt (by decide +kernel)
theorem g14749 : GainClaim 40 BoxTrial.TQ14749Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14749Q32.marginAt (by decide +kernel)
theorem g14754 : GainClaim 40 BoxTrial.TQ14754Q32.target := BoxTrial.TQ14754Q32.gain
theorem g14755 : GainClaim 40 BoxTrial.TQ14755Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14755Q32.marginAt (by decide +kernel)
theorem g14757 : GainClaim 40 BoxTrial.TQ14757Q32.target := BoxTrial.TQ14757Q32.gain
theorem g14758 : GainClaim 40 BoxTrial.TQ14758Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14758Q32.marginAt (by decide +kernel)
theorem g14762 : GainClaim 40 BoxTrial.TQ14762Q32.target := BoxTrial.TQ14762Q32.gain
theorem g14763 : GainClaim 40 BoxTrial.TQ14763Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14763Q32.marginAt (by decide +kernel)
theorem g14765 : GainClaim 40 BoxTrial.TQ14765Q32.target := BoxTrial.TQ14765Q32.gain
theorem g14766 : GainClaim 40 BoxTrial.TQ14766Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14766Q32.marginAt (by decide +kernel)
theorem g14769 : GainClaim 40 BoxTrial.TQ14769Q32.target := BoxTrial.TQ14769Q32.gain
theorem g14770 : GainClaim 40 BoxTrial.TQ14770Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14770Q32.marginAt (by decide +kernel)
theorem g14772 : GainClaim 40 BoxTrial.TQ14772Q32.target := BoxTrial.TQ14772Q32.gain
theorem g14773 : GainClaim 40 BoxTrial.TQ14773Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14773Q32.marginAt (by decide +kernel)
theorem g14777 : GainClaim 40 BoxTrial.TQ14777Q32.target := BoxTrial.TQ14777Q32.gain
theorem g14778 : GainClaim 40 BoxTrial.GK14778.target := BoxTrial.GK14778.gain
theorem g14780 : GainClaim 40 BoxTrial.TQ14780Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14780Q32.marginAt (by decide +kernel)
theorem g14781 : GainClaim 40 BoxTrial.TQ14781Q32.target := BoxTrial.TQ14781Q32.gain
theorem g14785 : GainClaim 40 BoxTrial.TQ14785Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14785Q32.marginAt (by decide +kernel)
theorem g14786 : GainClaim 40 BoxTrial.TQ14786Q32.target := BoxTrial.TQ14786Q32.gain
theorem g14788 : GainClaim 40 BoxTrial.TQ14788Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14788Q32.marginAt (by decide +kernel)
theorem g14789 : GainClaim 40 BoxTrial.TQ14789Q32.target := BoxTrial.TQ14789Q32.gain
theorem g14792 : GainClaim 40 BoxTrial.TQ14792Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14792Q32.marginAt (by decide +kernel)
theorem g14793 : GainClaim 40 BoxTrial.TQ14793Q32.target := BoxTrial.TQ14793Q32.gain
theorem g14795 : GainClaim 40 BoxTrial.TQ14795Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14795Q32.marginAt (by decide +kernel)
theorem g14796 : GainClaim 40 BoxTrial.TQ14796Q32.target := BoxTrial.TQ14796Q32.gain
theorem g14801 : GainClaim 40 BoxTrial.VBox14801.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_14801 (by decide +kernel)
theorem g14802 : GainClaim 40 BoxTrial.VBox14802.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_14802 (by decide +kernel)
theorem g14805 : GainClaim 40 BoxTrial.T14805.target := BoxTrial.T14805.gain
theorem g14806 : GainClaim 40 BoxTrial.T14806.target := BoxTrial.T14806.gain
theorem g14808 : GainClaim 40 BoxTrial.VBox14808.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_14808 (by decide +kernel)
theorem g14809 : GainClaim 40 BoxTrial.T14809.target := gainClaim_of_at (by norm_num) BoxTrial.TAt14809.marginAt (by decide +kernel)
theorem g14812 : GainClaim 40 BoxTrial.T14812.target := gainClaim_of_at (by norm_num) BoxTrial.T14812.marginAt (by decide +kernel)
theorem g14813 : GainClaim 40 BoxTrial.GK14813.target := BoxTrial.GK14813.gain
theorem g14816 : GainClaim 40 BoxTrial.T14816.target := BoxTrial.T14816.gain
theorem g14817 : GainClaim 40 BoxTrial.T14817.target := BoxTrial.T14817.gain
theorem g14819 : GainClaim 40 BoxTrial.T14819.target := gainClaim_of_at (by norm_num) BoxTrial.T14819.marginAt (by decide +kernel)
theorem g14820 : GainClaim 40 BoxTrial.T14820.target := gainClaim_of_at (by norm_num) BoxTrial.T14820.marginAt (by decide +kernel)
theorem g14826 : GainClaim 40 BoxTrial.T14826.target := BoxTrial.T14826.gain
theorem g14827 : GainClaim 40 BoxTrial.T14827.target := BoxTrial.T14827.gain
theorem g14829 : GainClaim 40 BoxTrial.T14829.target := gainClaim_of_at (by norm_num) BoxTrial.T14829.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.T14711.target, BoxTrial.T14715.target, BoxTrial.TQ14716Q32.target, BoxTrial.T14718.target, BoxTrial.TQ14719Q32.target, BoxTrial.TQ14722Q32.target, BoxTrial.TQ14723Q32.target, BoxTrial.TQ14725Q32.target, BoxTrial.TQ14726Q32.target, BoxTrial.T14730.target, BoxTrial.T14731.target, BoxTrial.T14733.target, BoxTrial.T14734.target, BoxTrial.T14738.target, BoxTrial.TQ14739Q32.target, BoxTrial.T14741.target, BoxTrial.TQ14742Q32.target, BoxTrial.TQ14745Q32.target, BoxTrial.TQ14746Q32.target, BoxTrial.T14748.target, BoxTrial.TQ14749Q32.target, BoxTrial.TQ14754Q32.target, BoxTrial.TQ14755Q32.target, BoxTrial.TQ14757Q32.target, BoxTrial.TQ14758Q32.target, BoxTrial.TQ14762Q32.target, BoxTrial.TQ14763Q32.target, BoxTrial.TQ14765Q32.target, BoxTrial.TQ14766Q32.target, BoxTrial.TQ14769Q32.target, BoxTrial.TQ14770Q32.target, BoxTrial.TQ14772Q32.target, BoxTrial.TQ14773Q32.target, BoxTrial.TQ14777Q32.target, BoxTrial.GK14778.target, BoxTrial.TQ14780Q32.target, BoxTrial.TQ14781Q32.target, BoxTrial.TQ14785Q32.target, BoxTrial.TQ14786Q32.target, BoxTrial.TQ14788Q32.target, BoxTrial.TQ14789Q32.target, BoxTrial.TQ14792Q32.target, BoxTrial.TQ14793Q32.target, BoxTrial.TQ14795Q32.target, BoxTrial.TQ14796Q32.target, BoxTrial.VBox14801.target, BoxTrial.VBox14802.target, BoxTrial.T14805.target, BoxTrial.T14806.target, BoxTrial.VBox14808.target, BoxTrial.T14809.target, BoxTrial.T14812.target, BoxTrial.GK14813.target, BoxTrial.T14816.target, BoxTrial.T14817.target, BoxTrial.T14819.target, BoxTrial.T14820.target, BoxTrial.T14826.target, BoxTrial.T14827.target, BoxTrial.T14829.target]
def select (n : ℕ) : Option (Fin 60) := if n < 14770 then (if n < 14741 then (if n < 14725 then (if n < 14718 then (if n < 14715 then (if n = 14711 then some 0 else none) else (if n < 14716 then (if n = 14715 then some 1 else none) else (if n = 14716 then some 2 else none))) else (if n < 14722 then (if n < 14719 then (if n = 14718 then some 3 else none) else (if n = 14719 then some 4 else none)) else (if n < 14723 then (if n = 14722 then some 5 else none) else (if n = 14723 then some 6 else none)))) else (if n < 14733 then (if n < 14730 then (if n < 14726 then (if n = 14725 then some 7 else none) else (if n = 14726 then some 8 else none)) else (if n < 14731 then (if n = 14730 then some 9 else none) else (if n = 14731 then some 10 else none))) else (if n < 14738 then (if n < 14734 then (if n = 14733 then some 11 else none) else (if n = 14734 then some 12 else none)) else (if n < 14739 then (if n = 14738 then some 13 else none) else (if n = 14739 then some 14 else none))))) else (if n < 14755 then (if n < 14746 then (if n < 14742 then (if n = 14741 then some 15 else none) else (if n < 14745 then (if n = 14742 then some 16 else none) else (if n = 14745 then some 17 else none))) else (if n < 14749 then (if n < 14748 then (if n = 14746 then some 18 else none) else (if n = 14748 then some 19 else none)) else (if n < 14754 then (if n = 14749 then some 20 else none) else (if n = 14754 then some 21 else none)))) else (if n < 14763 then (if n < 14758 then (if n < 14757 then (if n = 14755 then some 22 else none) else (if n = 14757 then some 23 else none)) else (if n < 14762 then (if n = 14758 then some 24 else none) else (if n = 14762 then some 25 else none))) else (if n < 14766 then (if n < 14765 then (if n = 14763 then some 26 else none) else (if n = 14765 then some 27 else none)) else (if n < 14769 then (if n = 14766 then some 28 else none) else (if n = 14769 then some 29 else none)))))) else (if n < 14801 then (if n < 14785 then (if n < 14777 then (if n < 14772 then (if n = 14770 then some 30 else none) else (if n < 14773 then (if n = 14772 then some 31 else none) else (if n = 14773 then some 32 else none))) else (if n < 14780 then (if n < 14778 then (if n = 14777 then some 33 else none) else (if n = 14778 then some 34 else none)) else (if n < 14781 then (if n = 14780 then some 35 else none) else (if n = 14781 then some 36 else none)))) else (if n < 14792 then (if n < 14788 then (if n < 14786 then (if n = 14785 then some 37 else none) else (if n = 14786 then some 38 else none)) else (if n < 14789 then (if n = 14788 then some 39 else none) else (if n = 14789 then some 40 else none))) else (if n < 14795 then (if n < 14793 then (if n = 14792 then some 41 else none) else (if n = 14793 then some 42 else none)) else (if n < 14796 then (if n = 14795 then some 43 else none) else (if n = 14796 then some 44 else none))))) else (if n < 14813 then (if n < 14806 then (if n < 14802 then (if n = 14801 then some 45 else none) else (if n < 14805 then (if n = 14802 then some 46 else none) else (if n = 14805 then some 47 else none))) else (if n < 14809 then (if n < 14808 then (if n = 14806 then some 48 else none) else (if n = 14808 then some 49 else none)) else (if n < 14812 then (if n = 14809 then some 50 else none) else (if n = 14812 then some 51 else none)))) else (if n < 14820 then (if n < 14817 then (if n < 14816 then (if n = 14813 then some 52 else none) else (if n = 14816 then some 53 else none)) else (if n < 14819 then (if n = 14817 then some 54 else none) else (if n = 14819 then some 55 else none))) else (if n < 14827 then (if n < 14826 then (if n = 14820 then some 56 else none) else (if n = 14826 then some 57 else none)) else (if n < 14829 then (if n = 14827 then some 58 else none) else (if n = 14829 then some 59 else none))))))
def rows : List ℕ := [14711, 14715, 14716, 14718, 14719, 14722, 14723, 14725, 14726, 14730, 14731, 14733, 14734, 14738, 14739, 14741, 14742, 14745, 14746, 14748, 14749, 14754, 14755, 14757, 14758, 14762, 14763, 14765, 14766, 14769, 14770, 14772, 14773, 14777, 14778, 14780, 14781, 14785, 14786, 14788, 14789, 14792, 14793, 14795, 14796, 14801, 14802, 14805, 14806, 14808, 14809, 14812, 14813, 14816, 14817, 14819, 14820, 14826, 14827, 14829]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g14711
  · exact g14715
  · exact g14716
  · exact g14718
  · exact g14719
  · exact g14722
  · exact g14723
  · exact g14725
  · exact g14726
  · exact g14730
  · exact g14731
  · exact g14733
  · exact g14734
  · exact g14738
  · exact g14739
  · exact g14741
  · exact g14742
  · exact g14745
  · exact g14746
  · exact g14748
  · exact g14749
  · exact g14754
  · exact g14755
  · exact g14757
  · exact g14758
  · exact g14762
  · exact g14763
  · exact g14765
  · exact g14766
  · exact g14769
  · exact g14770
  · exact g14772
  · exact g14773
  · exact g14777
  · exact g14778
  · exact g14780
  · exact g14781
  · exact g14785
  · exact g14786
  · exact g14788
  · exact g14789
  · exact g14792
  · exact g14793
  · exact g14795
  · exact g14796
  · exact g14801
  · exact g14802
  · exact g14805
  · exact g14806
  · exact g14808
  · exact g14809
  · exact g14812
  · exact g14813
  · exact g14816
  · exact g14817
  · exact g14819
  · exact g14820
  · exact g14826
  · exact g14827
  · exact g14829
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk98
