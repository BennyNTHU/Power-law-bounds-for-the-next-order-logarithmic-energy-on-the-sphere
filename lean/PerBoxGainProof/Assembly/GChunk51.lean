import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK7729
import PerBoxGainProof.Gains.GK7822
import PerBoxGainProof.Gains.GK7829
import PerBoxGainProof.Gains.GK7854
import PerBoxGainProof.Gains.GK7861
import PerBoxGainProof.Floors.TAt7737
import PerBoxGainProof.Floors.TAt7741
import PerBoxGainProof.Floors.TAt7744
import PerBoxGainProof.Floors.TAt7746
import PerBoxGainProof.Floors.TAt7748
import PerBoxGainProof.Floors.TAt7749
import PerBoxGainProof.Floors.TAt7757
import PerBoxGainProof.Floors.TAt7763
import PerBoxGainProof.Floors.TAt7764
import PerBoxGainProof.Floors.TAt7766
import PerBoxGainProof.Floors.TAt7767
import PerBoxGainProof.Floors.TAt7770
import PerBoxGainProof.Floors.TAt7772
import PerBoxGainProof.Floors.TAt7773
import PerBoxGainProof.Floors.TAt7775
import PerBoxGainProof.Floors.TAt7777
import PerBoxGainProof.Floors.TAt7778
import PerBoxGainProof.Floors.TAt7785
import PerBoxGainProof.Floors.TAt7790
import PerBoxGainProof.Floors.TAt7791
import PerBoxGainProof.Floors.TAt7794
import PerBoxGainProof.Floors.TAt7797
import PerBoxGainProof.Floors.TAt7798
import PerBoxGainProof.Floors.TAt7800
import PerBoxGainProof.Floors.TAt7801
import PerBoxGainProof.Floors.TAt7807
import PerBoxGainProof.Floors.TAt7809
import PerBoxGainProof.Floors.TAt7810
import PerBoxGainProof.Floors.TAt7812
import PerBoxGainProof.Floors.TAt7814
import PerBoxGainProof.Floors.TAt7815
import PerBoxGainProof.Floors.TAt7835
import PerBoxGainProof.Floors.TAt7838
import PerBoxGainProof.Floors.TAt7842
import PerBoxGainProof.Floors.TAt7843
import PerBoxGainProof.Floors.TAt7845
import PerBoxGainProof.Floors.TAt7853
import PerBoxGainProof.Floors.TAt7856
import PerBoxGainProof.Floors.TAt7857
import PerBoxGainProof.Floors.TAt7860
import PerBoxGainProof.Floors.TAt7863
import PerBoxGainProof.Floors.TAt7864
import PerBoxGainProof.Floors.TAt7880
import PerBoxGainProof.Floors.TAt7885
import PerBoxGainProof.Floors.TAt7894
import PerBoxGainProof.Floors.TAt7896
import PerBoxGainProof.Floors.TAt7897
import PerBoxGainProof.Floors.VAt_c057
namespace BoxTrial.GChunk51
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g7726 : GainClaim 40 BoxTrial.VBox7726.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7726 (by decide +kernel)
theorem g7728 : GainClaim 40 BoxTrial.VBox7728.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7728 (by decide +kernel)
theorem g7729 : GainClaim 40 BoxTrial.GK7729.target := BoxTrial.GK7729.gain
theorem g7737 : GainClaim 40 BoxTrial.T7737.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7737.marginAt (by decide +kernel)
theorem g7741 : GainClaim 40 BoxTrial.T7741.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7741.marginAt (by decide +kernel)
theorem g7744 : GainClaim 40 BoxTrial.T7744.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7744.marginAt (by decide +kernel)
theorem g7746 : GainClaim 40 BoxTrial.T7746.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7746.marginAt (by decide +kernel)
theorem g7748 : GainClaim 40 BoxTrial.T7748.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7748.marginAt (by decide +kernel)
theorem g7749 : GainClaim 40 BoxTrial.T7749.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7749.marginAt (by decide +kernel)
theorem g7757 : GainClaim 40 BoxTrial.T7757.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7757.marginAt (by decide +kernel)
theorem g7763 : GainClaim 40 BoxTrial.T7763.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7763.marginAt (by decide +kernel)
theorem g7764 : GainClaim 40 BoxTrial.T7764.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7764.marginAt (by decide +kernel)
theorem g7766 : GainClaim 40 BoxTrial.T7766.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7766.marginAt (by decide +kernel)
theorem g7767 : GainClaim 40 BoxTrial.T7767.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7767.marginAt (by decide +kernel)
theorem g7770 : GainClaim 40 BoxTrial.T7770.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7770.marginAt (by decide +kernel)
theorem g7772 : GainClaim 40 BoxTrial.T7772.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7772.marginAt (by decide +kernel)
theorem g7773 : GainClaim 40 BoxTrial.T7773.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7773.marginAt (by decide +kernel)
theorem g7775 : GainClaim 40 BoxTrial.T7775.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7775.marginAt (by decide +kernel)
theorem g7777 : GainClaim 40 BoxTrial.T7777.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7777.marginAt (by decide +kernel)
theorem g7778 : GainClaim 40 BoxTrial.T7778.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7778.marginAt (by decide +kernel)
theorem g7785 : GainClaim 40 BoxTrial.T7785.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7785.marginAt (by decide +kernel)
theorem g7790 : GainClaim 40 BoxTrial.T7790.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7790.marginAt (by decide +kernel)
theorem g7791 : GainClaim 40 BoxTrial.T7791.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7791.marginAt (by decide +kernel)
theorem g7794 : GainClaim 40 BoxTrial.T7794.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7794.marginAt (by decide +kernel)
theorem g7797 : GainClaim 40 BoxTrial.T7797.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7797.marginAt (by decide +kernel)
theorem g7798 : GainClaim 40 BoxTrial.T7798.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7798.marginAt (by decide +kernel)
theorem g7800 : GainClaim 40 BoxTrial.T7800.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7800.marginAt (by decide +kernel)
theorem g7801 : GainClaim 40 BoxTrial.T7801.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7801.marginAt (by decide +kernel)
theorem g7807 : GainClaim 40 BoxTrial.T7807.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7807.marginAt (by decide +kernel)
theorem g7809 : GainClaim 40 BoxTrial.T7809.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7809.marginAt (by decide +kernel)
theorem g7810 : GainClaim 40 BoxTrial.T7810.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7810.marginAt (by decide +kernel)
theorem g7812 : GainClaim 40 BoxTrial.T7812.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7812.marginAt (by decide +kernel)
theorem g7814 : GainClaim 40 BoxTrial.T7814.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7814.marginAt (by decide +kernel)
theorem g7815 : GainClaim 40 BoxTrial.T7815.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7815.marginAt (by decide +kernel)
theorem g7819 : GainClaim 40 BoxTrial.VBox7819.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7819 (by decide +kernel)
theorem g7820 : GainClaim 40 BoxTrial.VBox7820.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7820 (by decide +kernel)
theorem g7822 : GainClaim 40 BoxTrial.GK7822.target := BoxTrial.GK7822.gain
theorem g7826 : GainClaim 40 BoxTrial.VBox7826.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7826 (by decide +kernel)
theorem g7827 : GainClaim 40 BoxTrial.VBox7827.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7827 (by decide +kernel)
theorem g7829 : GainClaim 40 BoxTrial.GK7829.target := BoxTrial.GK7829.gain
theorem g7835 : GainClaim 40 BoxTrial.T7835.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7835.marginAt (by decide +kernel)
theorem g7838 : GainClaim 40 BoxTrial.T7838.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7838.marginAt (by decide +kernel)
theorem g7842 : GainClaim 40 BoxTrial.T7842.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7842.marginAt (by decide +kernel)
theorem g7843 : GainClaim 40 BoxTrial.T7843.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7843.marginAt (by decide +kernel)
theorem g7845 : GainClaim 40 BoxTrial.T7845.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7845.marginAt (by decide +kernel)
theorem g7853 : GainClaim 40 BoxTrial.T7853.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7853.marginAt (by decide +kernel)
theorem g7854 : GainClaim 40 BoxTrial.GK7854.target := BoxTrial.GK7854.gain
theorem g7856 : GainClaim 40 BoxTrial.T7856.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7856.marginAt (by decide +kernel)
theorem g7857 : GainClaim 40 BoxTrial.T7857.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7857.marginAt (by decide +kernel)
theorem g7860 : GainClaim 40 BoxTrial.T7860.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7860.marginAt (by decide +kernel)
theorem g7861 : GainClaim 40 BoxTrial.GK7861.target := BoxTrial.GK7861.gain
theorem g7863 : GainClaim 40 BoxTrial.T7863.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7863.marginAt (by decide +kernel)
theorem g7864 : GainClaim 40 BoxTrial.T7864.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7864.marginAt (by decide +kernel)
theorem g7868 : GainClaim 40 BoxTrial.VBox7868.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7868 (by decide +kernel)
theorem g7873 : GainClaim 40 BoxTrial.VBox7873.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7873 (by decide +kernel)
theorem g7880 : GainClaim 40 BoxTrial.T7880.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7880.marginAt (by decide +kernel)
theorem g7885 : GainClaim 40 BoxTrial.T7885.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7885.marginAt (by decide +kernel)
theorem g7894 : GainClaim 40 BoxTrial.T7894.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7894.marginAt (by decide +kernel)
theorem g7896 : GainClaim 40 BoxTrial.T7896.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7896.marginAt (by decide +kernel)
theorem g7897 : GainClaim 40 BoxTrial.T7897.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7897.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VBox7726.target, BoxTrial.VBox7728.target, BoxTrial.GK7729.target, BoxTrial.T7737.target, BoxTrial.T7741.target, BoxTrial.T7744.target, BoxTrial.T7746.target, BoxTrial.T7748.target, BoxTrial.T7749.target, BoxTrial.T7757.target, BoxTrial.T7763.target, BoxTrial.T7764.target, BoxTrial.T7766.target, BoxTrial.T7767.target, BoxTrial.T7770.target, BoxTrial.T7772.target, BoxTrial.T7773.target, BoxTrial.T7775.target, BoxTrial.T7777.target, BoxTrial.T7778.target, BoxTrial.T7785.target, BoxTrial.T7790.target, BoxTrial.T7791.target, BoxTrial.T7794.target, BoxTrial.T7797.target, BoxTrial.T7798.target, BoxTrial.T7800.target, BoxTrial.T7801.target, BoxTrial.T7807.target, BoxTrial.T7809.target, BoxTrial.T7810.target, BoxTrial.T7812.target, BoxTrial.T7814.target, BoxTrial.T7815.target, BoxTrial.VBox7819.target, BoxTrial.VBox7820.target, BoxTrial.GK7822.target, BoxTrial.VBox7826.target, BoxTrial.VBox7827.target, BoxTrial.GK7829.target, BoxTrial.T7835.target, BoxTrial.T7838.target, BoxTrial.T7842.target, BoxTrial.T7843.target, BoxTrial.T7845.target, BoxTrial.T7853.target, BoxTrial.GK7854.target, BoxTrial.T7856.target, BoxTrial.T7857.target, BoxTrial.T7860.target, BoxTrial.GK7861.target, BoxTrial.T7863.target, BoxTrial.T7864.target, BoxTrial.VBox7868.target, BoxTrial.VBox7873.target, BoxTrial.T7880.target, BoxTrial.T7885.target, BoxTrial.T7894.target, BoxTrial.T7896.target, BoxTrial.T7897.target]
def select (n : ℕ) : Option (Fin 60) := if n < 7810 then (if n < 7772 then (if n < 7748 then (if n < 7737 then (if n < 7728 then (if n = 7726 then some 0 else none) else (if n < 7729 then (if n = 7728 then some 1 else none) else (if n = 7729 then some 2 else none))) else (if n < 7744 then (if n < 7741 then (if n = 7737 then some 3 else none) else (if n = 7741 then some 4 else none)) else (if n < 7746 then (if n = 7744 then some 5 else none) else (if n = 7746 then some 6 else none)))) else (if n < 7764 then (if n < 7757 then (if n < 7749 then (if n = 7748 then some 7 else none) else (if n = 7749 then some 8 else none)) else (if n < 7763 then (if n = 7757 then some 9 else none) else (if n = 7763 then some 10 else none))) else (if n < 7767 then (if n < 7766 then (if n = 7764 then some 11 else none) else (if n = 7766 then some 12 else none)) else (if n < 7770 then (if n = 7767 then some 13 else none) else (if n = 7770 then some 14 else none))))) else (if n < 7791 then (if n < 7777 then (if n < 7773 then (if n = 7772 then some 15 else none) else (if n < 7775 then (if n = 7773 then some 16 else none) else (if n = 7775 then some 17 else none))) else (if n < 7785 then (if n < 7778 then (if n = 7777 then some 18 else none) else (if n = 7778 then some 19 else none)) else (if n < 7790 then (if n = 7785 then some 20 else none) else (if n = 7790 then some 21 else none)))) else (if n < 7800 then (if n < 7797 then (if n < 7794 then (if n = 7791 then some 22 else none) else (if n = 7794 then some 23 else none)) else (if n < 7798 then (if n = 7797 then some 24 else none) else (if n = 7798 then some 25 else none))) else (if n < 7807 then (if n < 7801 then (if n = 7800 then some 26 else none) else (if n = 7801 then some 27 else none)) else (if n < 7809 then (if n = 7807 then some 28 else none) else (if n = 7809 then some 29 else none)))))) else (if n < 7853 then (if n < 7826 then (if n < 7815 then (if n < 7812 then (if n = 7810 then some 30 else none) else (if n < 7814 then (if n = 7812 then some 31 else none) else (if n = 7814 then some 32 else none))) else (if n < 7820 then (if n < 7819 then (if n = 7815 then some 33 else none) else (if n = 7819 then some 34 else none)) else (if n < 7822 then (if n = 7820 then some 35 else none) else (if n = 7822 then some 36 else none)))) else (if n < 7838 then (if n < 7829 then (if n < 7827 then (if n = 7826 then some 37 else none) else (if n = 7827 then some 38 else none)) else (if n < 7835 then (if n = 7829 then some 39 else none) else (if n = 7835 then some 40 else none))) else (if n < 7843 then (if n < 7842 then (if n = 7838 then some 41 else none) else (if n = 7842 then some 42 else none)) else (if n < 7845 then (if n = 7843 then some 43 else none) else (if n = 7845 then some 44 else none))))) else (if n < 7864 then (if n < 7857 then (if n < 7854 then (if n = 7853 then some 45 else none) else (if n < 7856 then (if n = 7854 then some 46 else none) else (if n = 7856 then some 47 else none))) else (if n < 7861 then (if n < 7860 then (if n = 7857 then some 48 else none) else (if n = 7860 then some 49 else none)) else (if n < 7863 then (if n = 7861 then some 50 else none) else (if n = 7863 then some 51 else none)))) else (if n < 7885 then (if n < 7873 then (if n < 7868 then (if n = 7864 then some 52 else none) else (if n = 7868 then some 53 else none)) else (if n < 7880 then (if n = 7873 then some 54 else none) else (if n = 7880 then some 55 else none))) else (if n < 7896 then (if n < 7894 then (if n = 7885 then some 56 else none) else (if n = 7894 then some 57 else none)) else (if n < 7897 then (if n = 7896 then some 58 else none) else (if n = 7897 then some 59 else none))))))
def rows : List ℕ := [7726, 7728, 7729, 7737, 7741, 7744, 7746, 7748, 7749, 7757, 7763, 7764, 7766, 7767, 7770, 7772, 7773, 7775, 7777, 7778, 7785, 7790, 7791, 7794, 7797, 7798, 7800, 7801, 7807, 7809, 7810, 7812, 7814, 7815, 7819, 7820, 7822, 7826, 7827, 7829, 7835, 7838, 7842, 7843, 7845, 7853, 7854, 7856, 7857, 7860, 7861, 7863, 7864, 7868, 7873, 7880, 7885, 7894, 7896, 7897]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g7726
  · exact g7728
  · exact g7729
  · exact g7737
  · exact g7741
  · exact g7744
  · exact g7746
  · exact g7748
  · exact g7749
  · exact g7757
  · exact g7763
  · exact g7764
  · exact g7766
  · exact g7767
  · exact g7770
  · exact g7772
  · exact g7773
  · exact g7775
  · exact g7777
  · exact g7778
  · exact g7785
  · exact g7790
  · exact g7791
  · exact g7794
  · exact g7797
  · exact g7798
  · exact g7800
  · exact g7801
  · exact g7807
  · exact g7809
  · exact g7810
  · exact g7812
  · exact g7814
  · exact g7815
  · exact g7819
  · exact g7820
  · exact g7822
  · exact g7826
  · exact g7827
  · exact g7829
  · exact g7835
  · exact g7838
  · exact g7842
  · exact g7843
  · exact g7845
  · exact g7853
  · exact g7854
  · exact g7856
  · exact g7857
  · exact g7860
  · exact g7861
  · exact g7863
  · exact g7864
  · exact g7868
  · exact g7873
  · exact g7880
  · exact g7885
  · exact g7894
  · exact g7896
  · exact g7897
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk51
