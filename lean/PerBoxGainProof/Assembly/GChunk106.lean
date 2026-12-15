import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK15787
import PerBoxGainProof.Gains.GK15789
import PerBoxGainProof.Gains.GK15794
import PerBoxGainProof.Gains.GK15798
import PerBoxGainProof.Gains.GK15799
import PerBoxGainProof.Gains.GK15801
import PerBoxGainProof.Gains.GK15803
import PerBoxGainProof.Gains.GK15804
import PerBoxGainProof.Gains.GK15806
import PerBoxGainProof.Gains.GK15807
import PerBoxGainProof.Gains.GK15809
import PerBoxGainProof.Gains.GK15812
import PerBoxGainProof.Gains.GK15817
import PerBoxGainProof.Gains.GK15819
import PerBoxGainProof.Gains.GK15835
import PerBoxGainProof.Gains.GK15836
import PerBoxGainProof.Gains.GK15837
import PerBoxGainProof.Gains.GK15838
import PerBoxGainProof.Gains.GK15844
import PerBoxGainProof.Gains.GK15845
import PerBoxGainProof.Gains.GK15847
import PerBoxGainProof.Gains.GK15852
import PerBoxGainProof.Gains.GK15855
import PerBoxGainProof.Gains.GK15856
import PerBoxGainProof.Gains.GK15859
import PerBoxGainProof.Gains.GK15861
import PerBoxGainProof.Gains.GK15862
import PerBoxGainProof.Gains.GK15863
import PerBoxGainProof.Gains.GK15866
import PerBoxGainProof.Gains.GK15887
import PerBoxGainProof.Gains.GK15890
import PerBoxGainProof.Gains.GK15891
import PerBoxGainProof.Gains.GK15893
import PerBoxGainProof.Gains.GK15897
import PerBoxGainProof.Gains.GK15901
import PerBoxGainProof.Gains.GK15903
import PerBoxGainProof.Gains.GK15905
import PerBoxGainProof.Gains.GK15911
import PerBoxGainProof.Gains.GK15912
import PerBoxGainProof.Gains.GK15929
import PerBoxGainProof.Gains.GK15930
import PerBoxGainProof.Gains.GK15931
import PerBoxGainProof.Gains.GK15934
import PerBoxGainProof.Gains.GK15935
import PerBoxGainProof.Gains.GK15936
import PerBoxGainProof.Gains.GK15940
import PerBoxGainProof.Gains.GK15951
import PerBoxGainProof.Gains.GK15954
import PerBoxGainProof.Gains.GK15960
import PerBoxGainProof.Gains.GK15961
import PerBoxGainProof.Gains.QKTQ15945Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15977Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15980Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15982Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15986Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15987Q32
import PerBoxGainProof.Floors.TQAt15975Q32
import PerBoxGainProof.Floors.TQAt15978Q32
import PerBoxGainProof.Floors.TQAt15983Q32
import PerBoxGainProof.Floors.TQAt15989Q32
namespace BoxTrial.GChunk106
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g15787 : GainClaim 40 BoxTrial.GK15787.target := BoxTrial.GK15787.gain
theorem g15789 : GainClaim 40 BoxTrial.GK15789.target := BoxTrial.GK15789.gain
theorem g15794 : GainClaim 40 BoxTrial.GK15794.target := BoxTrial.GK15794.gain
theorem g15798 : GainClaim 40 BoxTrial.GK15798.target := BoxTrial.GK15798.gain
theorem g15799 : GainClaim 40 BoxTrial.GK15799.target := BoxTrial.GK15799.gain
theorem g15801 : GainClaim 40 BoxTrial.GK15801.target := BoxTrial.GK15801.gain
theorem g15803 : GainClaim 40 BoxTrial.GK15803.target := BoxTrial.GK15803.gain
theorem g15804 : GainClaim 40 BoxTrial.GK15804.target := BoxTrial.GK15804.gain
theorem g15806 : GainClaim 40 BoxTrial.GK15806.target := BoxTrial.GK15806.gain
theorem g15807 : GainClaim 40 BoxTrial.GK15807.target := BoxTrial.GK15807.gain
theorem g15809 : GainClaim 40 BoxTrial.GK15809.target := BoxTrial.GK15809.gain
theorem g15812 : GainClaim 40 BoxTrial.GK15812.target := BoxTrial.GK15812.gain
theorem g15817 : GainClaim 40 BoxTrial.GK15817.target := BoxTrial.GK15817.gain
theorem g15819 : GainClaim 40 BoxTrial.GK15819.target := BoxTrial.GK15819.gain
theorem g15835 : GainClaim 40 BoxTrial.GK15835.target := BoxTrial.GK15835.gain
theorem g15836 : GainClaim 40 BoxTrial.GK15836.target := BoxTrial.GK15836.gain
theorem g15837 : GainClaim 40 BoxTrial.GK15837.target := BoxTrial.GK15837.gain
theorem g15838 : GainClaim 40 BoxTrial.GK15838.target := BoxTrial.GK15838.gain
theorem g15844 : GainClaim 40 BoxTrial.GK15844.target := BoxTrial.GK15844.gain
theorem g15845 : GainClaim 40 BoxTrial.GK15845.target := BoxTrial.GK15845.gain
theorem g15847 : GainClaim 40 BoxTrial.GK15847.target := BoxTrial.GK15847.gain
theorem g15852 : GainClaim 40 BoxTrial.GK15852.target := BoxTrial.GK15852.gain
theorem g15855 : GainClaim 40 BoxTrial.GK15855.target := BoxTrial.GK15855.gain
theorem g15856 : GainClaim 40 BoxTrial.GK15856.target := BoxTrial.GK15856.gain
theorem g15859 : GainClaim 40 BoxTrial.GK15859.target := BoxTrial.GK15859.gain
theorem g15861 : GainClaim 40 BoxTrial.GK15861.target := BoxTrial.GK15861.gain
theorem g15862 : GainClaim 40 BoxTrial.GK15862.target := BoxTrial.GK15862.gain
theorem g15863 : GainClaim 40 BoxTrial.GK15863.target := BoxTrial.GK15863.gain
theorem g15866 : GainClaim 40 BoxTrial.GK15866.target := BoxTrial.GK15866.gain
theorem g15887 : GainClaim 40 BoxTrial.GK15887.target := BoxTrial.GK15887.gain
theorem g15890 : GainClaim 40 BoxTrial.GK15890.target := BoxTrial.GK15890.gain
theorem g15891 : GainClaim 40 BoxTrial.GK15891.target := BoxTrial.GK15891.gain
theorem g15893 : GainClaim 40 BoxTrial.GK15893.target := BoxTrial.GK15893.gain
theorem g15897 : GainClaim 40 BoxTrial.GK15897.target := BoxTrial.GK15897.gain
theorem g15901 : GainClaim 40 BoxTrial.GK15901.target := BoxTrial.GK15901.gain
theorem g15903 : GainClaim 40 BoxTrial.GK15903.target := BoxTrial.GK15903.gain
theorem g15905 : GainClaim 40 BoxTrial.GK15905.target := BoxTrial.GK15905.gain
theorem g15911 : GainClaim 40 BoxTrial.GK15911.target := BoxTrial.GK15911.gain
theorem g15912 : GainClaim 40 BoxTrial.GK15912.target := BoxTrial.GK15912.gain
theorem g15929 : GainClaim 40 BoxTrial.GK15929.target := BoxTrial.GK15929.gain
theorem g15930 : GainClaim 40 BoxTrial.GK15930.target := BoxTrial.GK15930.gain
theorem g15931 : GainClaim 40 BoxTrial.GK15931.target := BoxTrial.GK15931.gain
theorem g15934 : GainClaim 40 BoxTrial.GK15934.target := BoxTrial.GK15934.gain
theorem g15935 : GainClaim 40 BoxTrial.GK15935.target := BoxTrial.GK15935.gain
theorem g15936 : GainClaim 40 BoxTrial.GK15936.target := BoxTrial.GK15936.gain
theorem g15940 : GainClaim 40 BoxTrial.GK15940.target := BoxTrial.GK15940.gain
theorem g15945 : GainClaim 40 BoxTrial.QKTQ15945Q32.target := BoxTrial.QKTQ15945Q32.gain
theorem g15951 : GainClaim 40 BoxTrial.GK15951.target := BoxTrial.GK15951.gain
theorem g15954 : GainClaim 40 BoxTrial.GK15954.target := BoxTrial.GK15954.gain
theorem g15960 : GainClaim 40 BoxTrial.GK15960.target := BoxTrial.GK15960.gain
theorem g15961 : GainClaim 40 BoxTrial.GK15961.target := BoxTrial.GK15961.gain
theorem g15975 : GainClaim 40 BoxTrial.TQ15975Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15975Q32.marginAt (by decide +kernel)
theorem g15977 : GainClaim 40 BoxTrial.TQ15977Q32.target := BoxTrial.TQ15977Q32.gain
theorem g15978 : GainClaim 40 BoxTrial.TQ15978Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15978Q32.marginAt (by decide +kernel)
theorem g15980 : GainClaim 40 BoxTrial.TQ15980Q32.target := BoxTrial.TQ15980Q32.gain
theorem g15982 : GainClaim 40 BoxTrial.TQ15982Q32.target := BoxTrial.TQ15982Q32.gain
theorem g15983 : GainClaim 40 BoxTrial.TQ15983Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15983Q32.marginAt (by decide +kernel)
theorem g15986 : GainClaim 40 BoxTrial.TQ15986Q32.target := BoxTrial.TQ15986Q32.gain
theorem g15987 : GainClaim 40 BoxTrial.TQ15987Q32.target := BoxTrial.TQ15987Q32.gain
theorem g15989 : GainClaim 40 BoxTrial.TQ15989Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15989Q32.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.GK15787.target, BoxTrial.GK15789.target, BoxTrial.GK15794.target, BoxTrial.GK15798.target, BoxTrial.GK15799.target, BoxTrial.GK15801.target, BoxTrial.GK15803.target, BoxTrial.GK15804.target, BoxTrial.GK15806.target, BoxTrial.GK15807.target, BoxTrial.GK15809.target, BoxTrial.GK15812.target, BoxTrial.GK15817.target, BoxTrial.GK15819.target, BoxTrial.GK15835.target, BoxTrial.GK15836.target, BoxTrial.GK15837.target, BoxTrial.GK15838.target, BoxTrial.GK15844.target, BoxTrial.GK15845.target, BoxTrial.GK15847.target, BoxTrial.GK15852.target, BoxTrial.GK15855.target, BoxTrial.GK15856.target, BoxTrial.GK15859.target, BoxTrial.GK15861.target, BoxTrial.GK15862.target, BoxTrial.GK15863.target, BoxTrial.GK15866.target, BoxTrial.GK15887.target, BoxTrial.GK15890.target, BoxTrial.GK15891.target, BoxTrial.GK15893.target, BoxTrial.GK15897.target, BoxTrial.GK15901.target, BoxTrial.GK15903.target, BoxTrial.GK15905.target, BoxTrial.GK15911.target, BoxTrial.GK15912.target, BoxTrial.GK15929.target, BoxTrial.GK15930.target, BoxTrial.GK15931.target, BoxTrial.GK15934.target, BoxTrial.GK15935.target, BoxTrial.GK15936.target, BoxTrial.GK15940.target, BoxTrial.QKTQ15945Q32.target, BoxTrial.GK15951.target, BoxTrial.GK15954.target, BoxTrial.GK15960.target, BoxTrial.GK15961.target, BoxTrial.TQ15975Q32.target, BoxTrial.TQ15977Q32.target, BoxTrial.TQ15978Q32.target, BoxTrial.TQ15980Q32.target, BoxTrial.TQ15982Q32.target, BoxTrial.TQ15983Q32.target, BoxTrial.TQ15986Q32.target, BoxTrial.TQ15987Q32.target, BoxTrial.TQ15989Q32.target]
def select (n : ℕ) : Option (Fin 60) := if n < 15890 then (if n < 15836 then (if n < 15804 then (if n < 15798 then (if n < 15789 then (if n = 15787 then some 0 else none) else (if n < 15794 then (if n = 15789 then some 1 else none) else (if n = 15794 then some 2 else none))) else (if n < 15801 then (if n < 15799 then (if n = 15798 then some 3 else none) else (if n = 15799 then some 4 else none)) else (if n < 15803 then (if n = 15801 then some 5 else none) else (if n = 15803 then some 6 else none)))) else (if n < 15812 then (if n < 15807 then (if n < 15806 then (if n = 15804 then some 7 else none) else (if n = 15806 then some 8 else none)) else (if n < 15809 then (if n = 15807 then some 9 else none) else (if n = 15809 then some 10 else none))) else (if n < 15819 then (if n < 15817 then (if n = 15812 then some 11 else none) else (if n = 15817 then some 12 else none)) else (if n < 15835 then (if n = 15819 then some 13 else none) else (if n = 15835 then some 14 else none))))) else (if n < 15855 then (if n < 15844 then (if n < 15837 then (if n = 15836 then some 15 else none) else (if n < 15838 then (if n = 15837 then some 16 else none) else (if n = 15838 then some 17 else none))) else (if n < 15847 then (if n < 15845 then (if n = 15844 then some 18 else none) else (if n = 15845 then some 19 else none)) else (if n < 15852 then (if n = 15847 then some 20 else none) else (if n = 15852 then some 21 else none)))) else (if n < 15862 then (if n < 15859 then (if n < 15856 then (if n = 15855 then some 22 else none) else (if n = 15856 then some 23 else none)) else (if n < 15861 then (if n = 15859 then some 24 else none) else (if n = 15861 then some 25 else none))) else (if n < 15866 then (if n < 15863 then (if n = 15862 then some 26 else none) else (if n = 15863 then some 27 else none)) else (if n < 15887 then (if n = 15866 then some 28 else none) else (if n = 15887 then some 29 else none)))))) else (if n < 15940 then (if n < 15911 then (if n < 15897 then (if n < 15891 then (if n = 15890 then some 30 else none) else (if n < 15893 then (if n = 15891 then some 31 else none) else (if n = 15893 then some 32 else none))) else (if n < 15903 then (if n < 15901 then (if n = 15897 then some 33 else none) else (if n = 15901 then some 34 else none)) else (if n < 15905 then (if n = 15903 then some 35 else none) else (if n = 15905 then some 36 else none)))) else (if n < 15931 then (if n < 15929 then (if n < 15912 then (if n = 15911 then some 37 else none) else (if n = 15912 then some 38 else none)) else (if n < 15930 then (if n = 15929 then some 39 else none) else (if n = 15930 then some 40 else none))) else (if n < 15935 then (if n < 15934 then (if n = 15931 then some 41 else none) else (if n = 15934 then some 42 else none)) else (if n < 15936 then (if n = 15935 then some 43 else none) else (if n = 15936 then some 44 else none))))) else (if n < 15977 then (if n < 15954 then (if n < 15945 then (if n = 15940 then some 45 else none) else (if n < 15951 then (if n = 15945 then some 46 else none) else (if n = 15951 then some 47 else none))) else (if n < 15961 then (if n < 15960 then (if n = 15954 then some 48 else none) else (if n = 15960 then some 49 else none)) else (if n < 15975 then (if n = 15961 then some 50 else none) else (if n = 15975 then some 51 else none)))) else (if n < 15983 then (if n < 15980 then (if n < 15978 then (if n = 15977 then some 52 else none) else (if n = 15978 then some 53 else none)) else (if n < 15982 then (if n = 15980 then some 54 else none) else (if n = 15982 then some 55 else none))) else (if n < 15987 then (if n < 15986 then (if n = 15983 then some 56 else none) else (if n = 15986 then some 57 else none)) else (if n < 15989 then (if n = 15987 then some 58 else none) else (if n = 15989 then some 59 else none))))))
def rows : List ℕ := [15787, 15789, 15794, 15798, 15799, 15801, 15803, 15804, 15806, 15807, 15809, 15812, 15817, 15819, 15835, 15836, 15837, 15838, 15844, 15845, 15847, 15852, 15855, 15856, 15859, 15861, 15862, 15863, 15866, 15887, 15890, 15891, 15893, 15897, 15901, 15903, 15905, 15911, 15912, 15929, 15930, 15931, 15934, 15935, 15936, 15940, 15945, 15951, 15954, 15960, 15961, 15975, 15977, 15978, 15980, 15982, 15983, 15986, 15987, 15989]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g15787
  · exact g15789
  · exact g15794
  · exact g15798
  · exact g15799
  · exact g15801
  · exact g15803
  · exact g15804
  · exact g15806
  · exact g15807
  · exact g15809
  · exact g15812
  · exact g15817
  · exact g15819
  · exact g15835
  · exact g15836
  · exact g15837
  · exact g15838
  · exact g15844
  · exact g15845
  · exact g15847
  · exact g15852
  · exact g15855
  · exact g15856
  · exact g15859
  · exact g15861
  · exact g15862
  · exact g15863
  · exact g15866
  · exact g15887
  · exact g15890
  · exact g15891
  · exact g15893
  · exact g15897
  · exact g15901
  · exact g15903
  · exact g15905
  · exact g15911
  · exact g15912
  · exact g15929
  · exact g15930
  · exact g15931
  · exact g15934
  · exact g15935
  · exact g15936
  · exact g15940
  · exact g15945
  · exact g15951
  · exact g15954
  · exact g15960
  · exact g15961
  · exact g15975
  · exact g15977
  · exact g15978
  · exact g15980
  · exact g15982
  · exact g15983
  · exact g15986
  · exact g15987
  · exact g15989
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk106
