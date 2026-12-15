import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK8811
import PerBoxGainProof.Gains.GK8813
import PerBoxGainProof.Gains.GK8814
import PerBoxGainProof.Gains.GK8819
import PerBoxGainProof.Gains.GK8858
import PerBoxGainProof.Gains.GK8870
import PerBoxGainProof.Gains.GK8871
import PerBoxGainProof.Gains.GK8889
import PerBoxGainProof.Gains.GK8890
import PerBoxGainProof.Gains.GK8892
import PerBoxGainProof.Gains.GK8893
import PerBoxGainProof.Gains.GK8917
import PerBoxGainProof.Gains.GK8926
import PerBoxGainProof.Gains.GK8929
import PerBoxGainProof.Gains.GK8930
import PerBoxGainProof.Gains.GK8938
import PerBoxGainProof.Gains.GK8957
import PerBoxGainProof.Gains.GK8958
import PerBoxGainProof.Gains.GK8961
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8853
import PerBoxGainProof.Floors.TAt8927
import PerBoxGainProof.Floors.TAt8933
import PerBoxGainProof.Floors.TAt8943
import PerBoxGainProof.Floors.VAt_c063
import PerBoxGainProof.Floors.VAt_c064
namespace BoxTrial.GChunk59
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g8811 : GainClaim 40 BoxTrial.GK8811.target := BoxTrial.GK8811.gain
theorem g8813 : GainClaim 40 BoxTrial.GK8813.target := BoxTrial.GK8813.gain
theorem g8814 : GainClaim 40 BoxTrial.GK8814.target := BoxTrial.GK8814.gain
theorem g8818 : GainClaim 40 BoxTrial.VBox8818.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8818 (by decide +kernel)
theorem g8819 : GainClaim 40 BoxTrial.GK8819.target := BoxTrial.GK8819.gain
theorem g8821 : GainClaim 40 BoxTrial.VBox8821.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8821 (by decide +kernel)
theorem g8825 : GainClaim 40 BoxTrial.VBox8825.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8825 (by decide +kernel)
theorem g8826 : GainClaim 40 BoxTrial.VBox8826.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8826 (by decide +kernel)
theorem g8828 : GainClaim 40 BoxTrial.VBox8828.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8828 (by decide +kernel)
theorem g8834 : GainClaim 40 BoxTrial.VBox8834.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8834 (by decide +kernel)
theorem g8835 : GainClaim 40 BoxTrial.VBox8835.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c063.marginAt_8835 (by decide +kernel)
theorem g8837 : GainClaim 40 BoxTrial.VBox8837.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8837 (by decide +kernel)
theorem g8841 : GainClaim 40 BoxTrial.VBox8841.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8841 (by decide +kernel)
theorem g8842 : GainClaim 40 BoxTrial.VBox8842.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8842 (by decide +kernel)
theorem g8844 : GainClaim 40 BoxTrial.VBox8844.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8844 (by decide +kernel)
theorem g8853 : GainClaim 40 BoxTrial.T8853.target := BoxTrial.T8853.gain
theorem g8858 : GainClaim 40 BoxTrial.GK8858.target := BoxTrial.GK8858.gain
theorem g8870 : GainClaim 40 BoxTrial.GK8870.target := BoxTrial.GK8870.gain
theorem g8871 : GainClaim 40 BoxTrial.GK8871.target := BoxTrial.GK8871.gain
theorem g8874 : GainClaim 40 BoxTrial.VBox8874.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8874 (by decide +kernel)
theorem g8875 : GainClaim 40 BoxTrial.VBox8875.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8875 (by decide +kernel)
theorem g8877 : GainClaim 40 BoxTrial.VBox8877.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8877 (by decide +kernel)
theorem g8878 : GainClaim 40 BoxTrial.VBox8878.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8878 (by decide +kernel)
theorem g8882 : GainClaim 40 BoxTrial.VBox8882.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8882 (by decide +kernel)
theorem g8883 : GainClaim 40 BoxTrial.VBox8883.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8883 (by decide +kernel)
theorem g8885 : GainClaim 40 BoxTrial.VBox8885.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8885 (by decide +kernel)
theorem g8886 : GainClaim 40 BoxTrial.VBox8886.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8886 (by decide +kernel)
theorem g8889 : GainClaim 40 BoxTrial.GK8889.target := BoxTrial.GK8889.gain
theorem g8890 : GainClaim 40 BoxTrial.GK8890.target := BoxTrial.GK8890.gain
theorem g8892 : GainClaim 40 BoxTrial.GK8892.target := BoxTrial.GK8892.gain
theorem g8893 : GainClaim 40 BoxTrial.GK8893.target := BoxTrial.GK8893.gain
theorem g8897 : GainClaim 40 BoxTrial.VBox8897.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8897 (by decide +kernel)
theorem g8898 : GainClaim 40 BoxTrial.VBox8898.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8898 (by decide +kernel)
theorem g8901 : GainClaim 40 BoxTrial.VBox8901.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8901 (by decide +kernel)
theorem g8902 : GainClaim 40 BoxTrial.VBox8902.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8902 (by decide +kernel)
theorem g8904 : GainClaim 40 BoxTrial.VBox8904.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8904 (by decide +kernel)
theorem g8905 : GainClaim 40 BoxTrial.VBox8905.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8905 (by decide +kernel)
theorem g8909 : GainClaim 40 BoxTrial.VBox8909.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8909 (by decide +kernel)
theorem g8910 : GainClaim 40 BoxTrial.VBox8910.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8910 (by decide +kernel)
theorem g8912 : GainClaim 40 BoxTrial.VBox8912.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8912 (by decide +kernel)
theorem g8913 : GainClaim 40 BoxTrial.VBox8913.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8913 (by decide +kernel)
theorem g8916 : GainClaim 40 BoxTrial.VBox8916.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8916 (by decide +kernel)
theorem g8917 : GainClaim 40 BoxTrial.GK8917.target := BoxTrial.GK8917.gain
theorem g8919 : GainClaim 40 BoxTrial.VBox8919.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8919 (by decide +kernel)
theorem g8920 : GainClaim 40 BoxTrial.VBox8920.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8920 (by decide +kernel)
theorem g8926 : GainClaim 40 BoxTrial.GK8926.target := BoxTrial.GK8926.gain
theorem g8927 : GainClaim 40 BoxTrial.T8927.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8927.marginAt (by decide +kernel)
theorem g8929 : GainClaim 40 BoxTrial.GK8929.target := BoxTrial.GK8929.gain
theorem g8930 : GainClaim 40 BoxTrial.GK8930.target := BoxTrial.GK8930.gain
theorem g8933 : GainClaim 40 BoxTrial.T8933.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8933.marginAt (by decide +kernel)
theorem g8935 : GainClaim 40 BoxTrial.VBox8935.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8935 (by decide +kernel)
theorem g8938 : GainClaim 40 BoxTrial.GK8938.target := BoxTrial.GK8938.gain
theorem g8943 : GainClaim 40 BoxTrial.T8943.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8943.marginAt (by decide +kernel)
theorem g8945 : GainClaim 40 BoxTrial.VBox8945.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8945 (by decide +kernel)
theorem g8949 : GainClaim 40 BoxTrial.VBox8949.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8949 (by decide +kernel)
theorem g8957 : GainClaim 40 BoxTrial.GK8957.target := BoxTrial.GK8957.gain
theorem g8958 : GainClaim 40 BoxTrial.GK8958.target := BoxTrial.GK8958.gain
theorem g8960 : GainClaim 40 BoxTrial.VBox8960.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8960 (by decide +kernel)
theorem g8961 : GainClaim 40 BoxTrial.GK8961.target := BoxTrial.GK8961.gain
theorem g8965 : GainClaim 40 BoxTrial.VBox8965.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c064.marginAt_8965 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.GK8811.target, BoxTrial.GK8813.target, BoxTrial.GK8814.target, BoxTrial.VBox8818.target, BoxTrial.GK8819.target, BoxTrial.VBox8821.target, BoxTrial.VBox8825.target, BoxTrial.VBox8826.target, BoxTrial.VBox8828.target, BoxTrial.VBox8834.target, BoxTrial.VBox8835.target, BoxTrial.VBox8837.target, BoxTrial.VBox8841.target, BoxTrial.VBox8842.target, BoxTrial.VBox8844.target, BoxTrial.T8853.target, BoxTrial.GK8858.target, BoxTrial.GK8870.target, BoxTrial.GK8871.target, BoxTrial.VBox8874.target, BoxTrial.VBox8875.target, BoxTrial.VBox8877.target, BoxTrial.VBox8878.target, BoxTrial.VBox8882.target, BoxTrial.VBox8883.target, BoxTrial.VBox8885.target, BoxTrial.VBox8886.target, BoxTrial.GK8889.target, BoxTrial.GK8890.target, BoxTrial.GK8892.target, BoxTrial.GK8893.target, BoxTrial.VBox8897.target, BoxTrial.VBox8898.target, BoxTrial.VBox8901.target, BoxTrial.VBox8902.target, BoxTrial.VBox8904.target, BoxTrial.VBox8905.target, BoxTrial.VBox8909.target, BoxTrial.VBox8910.target, BoxTrial.VBox8912.target, BoxTrial.VBox8913.target, BoxTrial.VBox8916.target, BoxTrial.GK8917.target, BoxTrial.VBox8919.target, BoxTrial.VBox8920.target, BoxTrial.GK8926.target, BoxTrial.T8927.target, BoxTrial.GK8929.target, BoxTrial.GK8930.target, BoxTrial.T8933.target, BoxTrial.VBox8935.target, BoxTrial.GK8938.target, BoxTrial.T8943.target, BoxTrial.VBox8945.target, BoxTrial.VBox8949.target, BoxTrial.GK8957.target, BoxTrial.GK8958.target, BoxTrial.VBox8960.target, BoxTrial.GK8961.target, BoxTrial.VBox8965.target]
def select (n : ℕ) : Option (Fin 60) := if n < 8893 then (if n < 8853 then (if n < 8826 then (if n < 8818 then (if n < 8813 then (if n = 8811 then some 0 else none) else (if n < 8814 then (if n = 8813 then some 1 else none) else (if n = 8814 then some 2 else none))) else (if n < 8821 then (if n < 8819 then (if n = 8818 then some 3 else none) else (if n = 8819 then some 4 else none)) else (if n < 8825 then (if n = 8821 then some 5 else none) else (if n = 8825 then some 6 else none)))) else (if n < 8837 then (if n < 8834 then (if n < 8828 then (if n = 8826 then some 7 else none) else (if n = 8828 then some 8 else none)) else (if n < 8835 then (if n = 8834 then some 9 else none) else (if n = 8835 then some 10 else none))) else (if n < 8842 then (if n < 8841 then (if n = 8837 then some 11 else none) else (if n = 8841 then some 12 else none)) else (if n < 8844 then (if n = 8842 then some 13 else none) else (if n = 8844 then some 14 else none))))) else (if n < 8878 then (if n < 8871 then (if n < 8858 then (if n = 8853 then some 15 else none) else (if n < 8870 then (if n = 8858 then some 16 else none) else (if n = 8870 then some 17 else none))) else (if n < 8875 then (if n < 8874 then (if n = 8871 then some 18 else none) else (if n = 8874 then some 19 else none)) else (if n < 8877 then (if n = 8875 then some 20 else none) else (if n = 8877 then some 21 else none)))) else (if n < 8886 then (if n < 8883 then (if n < 8882 then (if n = 8878 then some 22 else none) else (if n = 8882 then some 23 else none)) else (if n < 8885 then (if n = 8883 then some 24 else none) else (if n = 8885 then some 25 else none))) else (if n < 8890 then (if n < 8889 then (if n = 8886 then some 26 else none) else (if n = 8889 then some 27 else none)) else (if n < 8892 then (if n = 8890 then some 28 else none) else (if n = 8892 then some 29 else none)))))) else (if n < 8926 then (if n < 8909 then (if n < 8901 then (if n < 8897 then (if n = 8893 then some 30 else none) else (if n < 8898 then (if n = 8897 then some 31 else none) else (if n = 8898 then some 32 else none))) else (if n < 8904 then (if n < 8902 then (if n = 8901 then some 33 else none) else (if n = 8902 then some 34 else none)) else (if n < 8905 then (if n = 8904 then some 35 else none) else (if n = 8905 then some 36 else none)))) else (if n < 8916 then (if n < 8912 then (if n < 8910 then (if n = 8909 then some 37 else none) else (if n = 8910 then some 38 else none)) else (if n < 8913 then (if n = 8912 then some 39 else none) else (if n = 8913 then some 40 else none))) else (if n < 8919 then (if n < 8917 then (if n = 8916 then some 41 else none) else (if n = 8917 then some 42 else none)) else (if n < 8920 then (if n = 8919 then some 43 else none) else (if n = 8920 then some 44 else none))))) else (if n < 8943 then (if n < 8930 then (if n < 8927 then (if n = 8926 then some 45 else none) else (if n < 8929 then (if n = 8927 then some 46 else none) else (if n = 8929 then some 47 else none))) else (if n < 8935 then (if n < 8933 then (if n = 8930 then some 48 else none) else (if n = 8933 then some 49 else none)) else (if n < 8938 then (if n = 8935 then some 50 else none) else (if n = 8938 then some 51 else none)))) else (if n < 8958 then (if n < 8949 then (if n < 8945 then (if n = 8943 then some 52 else none) else (if n = 8945 then some 53 else none)) else (if n < 8957 then (if n = 8949 then some 54 else none) else (if n = 8957 then some 55 else none))) else (if n < 8961 then (if n < 8960 then (if n = 8958 then some 56 else none) else (if n = 8960 then some 57 else none)) else (if n < 8965 then (if n = 8961 then some 58 else none) else (if n = 8965 then some 59 else none))))))
def rows : List ℕ := [8811, 8813, 8814, 8818, 8819, 8821, 8825, 8826, 8828, 8834, 8835, 8837, 8841, 8842, 8844, 8853, 8858, 8870, 8871, 8874, 8875, 8877, 8878, 8882, 8883, 8885, 8886, 8889, 8890, 8892, 8893, 8897, 8898, 8901, 8902, 8904, 8905, 8909, 8910, 8912, 8913, 8916, 8917, 8919, 8920, 8926, 8927, 8929, 8930, 8933, 8935, 8938, 8943, 8945, 8949, 8957, 8958, 8960, 8961, 8965]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g8811
  · exact g8813
  · exact g8814
  · exact g8818
  · exact g8819
  · exact g8821
  · exact g8825
  · exact g8826
  · exact g8828
  · exact g8834
  · exact g8835
  · exact g8837
  · exact g8841
  · exact g8842
  · exact g8844
  · exact g8853
  · exact g8858
  · exact g8870
  · exact g8871
  · exact g8874
  · exact g8875
  · exact g8877
  · exact g8878
  · exact g8882
  · exact g8883
  · exact g8885
  · exact g8886
  · exact g8889
  · exact g8890
  · exact g8892
  · exact g8893
  · exact g8897
  · exact g8898
  · exact g8901
  · exact g8902
  · exact g8904
  · exact g8905
  · exact g8909
  · exact g8910
  · exact g8912
  · exact g8913
  · exact g8916
  · exact g8917
  · exact g8919
  · exact g8920
  · exact g8926
  · exact g8927
  · exact g8929
  · exact g8930
  · exact g8933
  · exact g8935
  · exact g8938
  · exact g8943
  · exact g8945
  · exact g8949
  · exact g8957
  · exact g8958
  · exact g8960
  · exact g8961
  · exact g8965
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk59
