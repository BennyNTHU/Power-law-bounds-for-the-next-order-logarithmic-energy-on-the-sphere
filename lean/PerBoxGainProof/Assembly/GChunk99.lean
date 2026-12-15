import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK14843
import PerBoxGainProof.Gains.GK14871
import PerBoxGainProof.Gains.GK14885
import PerBoxGainProof.Gains.GK14899
import PerBoxGainProof.Gains.GK14917
import PerBoxGainProof.Gains.GK14918
import PerBoxGainProof.Gains.GK14920
import PerBoxGainProof.Gains.GK14921
import PerBoxGainProof.Gains.GK14924
import PerBoxGainProof.Gains.GK14925
import PerBoxGainProof.Gains.GK14928
import PerBoxGainProof.Gains.GK14929
import PerBoxGainProof.Gains.GK14931
import PerBoxGainProof.Gains.GK14932
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14830
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14834
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14835
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14836
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14839
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14842
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14847
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14848
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14850
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14851
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14854
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14855
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14858
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14859
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14861
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14867
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14868
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14878
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14890
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14891
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14893
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14894
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14898
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14901
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14905
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14913
import PerBoxGainProof.Enclosures.TaylorBoxes.R14.T14914
import PerBoxGainProof.Enclosures.QMBoxes.TQ14870Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14876Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14882Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14886Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14939Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14942Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14947Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14950Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14954Q32
import PerBoxGainProof.Floors.TQAt14840Q32
import PerBoxGainProof.Floors.TQAt14875Q32
import PerBoxGainProof.Floors.TQAt14879Q32
import PerBoxGainProof.Floors.TQAt14883Q32
import PerBoxGainProof.Floors.TQAt14938Q32
import PerBoxGainProof.Floors.TQAt14941Q32
import PerBoxGainProof.Floors.TQAt14946Q32
import PerBoxGainProof.Floors.TQAt14949Q32
import PerBoxGainProof.Floors.TQAt14953Q32
import PerBoxGainProof.Floors.TQAt14956Q32
namespace BoxTrial.GChunk99
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g14830 : GainClaim 40 BoxTrial.T14830.target := gainClaim_of_at (by norm_num) BoxTrial.T14830.marginAt (by decide +kernel)
theorem g14834 : GainClaim 40 BoxTrial.T14834.target := BoxTrial.T14834.gain
theorem g14835 : GainClaim 40 BoxTrial.T14835.target := BoxTrial.T14835.gain
theorem g14836 : GainClaim 40 BoxTrial.T14836.target := gainClaim_of_at (by norm_num) BoxTrial.T14836.marginAt (by decide +kernel)
theorem g14839 : GainClaim 40 BoxTrial.T14839.target := gainClaim_of_at (by norm_num) BoxTrial.T14839.marginAt (by decide +kernel)
theorem g14840 : GainClaim 40 BoxTrial.TQ14840Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14840Q32.marginAt (by decide +kernel)
theorem g14842 : GainClaim 40 BoxTrial.T14842.target := BoxTrial.T14842.gain
theorem g14843 : GainClaim 40 BoxTrial.GK14843.target := BoxTrial.GK14843.gain
theorem g14847 : GainClaim 40 BoxTrial.T14847.target := gainClaim_of_at (by norm_num) BoxTrial.T14847.marginAt (by decide +kernel)
theorem g14848 : GainClaim 40 BoxTrial.T14848.target := gainClaim_of_at (by norm_num) BoxTrial.T14848.marginAt (by decide +kernel)
theorem g14850 : GainClaim 40 BoxTrial.T14850.target := BoxTrial.T14850.gain
theorem g14851 : GainClaim 40 BoxTrial.T14851.target := BoxTrial.T14851.gain
theorem g14854 : GainClaim 40 BoxTrial.T14854.target := gainClaim_of_at (by norm_num) BoxTrial.T14854.marginAt (by decide +kernel)
theorem g14855 : GainClaim 40 BoxTrial.T14855.target := gainClaim_of_at (by norm_num) BoxTrial.T14855.marginAt (by decide +kernel)
theorem g14858 : GainClaim 40 BoxTrial.T14858.target := BoxTrial.T14858.gain
theorem g14859 : GainClaim 40 BoxTrial.T14859.target := BoxTrial.T14859.gain
theorem g14861 : GainClaim 40 BoxTrial.T14861.target := BoxTrial.T14861.gain
theorem g14867 : GainClaim 40 BoxTrial.T14867.target := BoxTrial.T14867.gain
theorem g14868 : GainClaim 40 BoxTrial.T14868.target := BoxTrial.T14868.gain
theorem g14870 : GainClaim 40 BoxTrial.TQ14870Q32.target := BoxTrial.TQ14870Q32.gain
theorem g14871 : GainClaim 40 BoxTrial.GK14871.target := BoxTrial.GK14871.gain
theorem g14875 : GainClaim 40 BoxTrial.TQ14875Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14875Q32.marginAt (by decide +kernel)
theorem g14876 : GainClaim 40 BoxTrial.TQ14876Q32.target := BoxTrial.TQ14876Q32.gain
theorem g14878 : GainClaim 40 BoxTrial.T14878.target := BoxTrial.T14878.gain
theorem g14879 : GainClaim 40 BoxTrial.TQ14879Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14879Q32.marginAt (by decide +kernel)
theorem g14882 : GainClaim 40 BoxTrial.TQ14882Q32.target := BoxTrial.TQ14882Q32.gain
theorem g14883 : GainClaim 40 BoxTrial.TQ14883Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14883Q32.marginAt (by decide +kernel)
theorem g14885 : GainClaim 40 BoxTrial.GK14885.target := BoxTrial.GK14885.gain
theorem g14886 : GainClaim 40 BoxTrial.TQ14886Q32.target := BoxTrial.TQ14886Q32.gain
theorem g14890 : GainClaim 40 BoxTrial.T14890.target := BoxTrial.T14890.gain
theorem g14891 : GainClaim 40 BoxTrial.T14891.target := BoxTrial.T14891.gain
theorem g14893 : GainClaim 40 BoxTrial.T14893.target := BoxTrial.T14893.gain
theorem g14894 : GainClaim 40 BoxTrial.T14894.target := BoxTrial.T14894.gain
theorem g14898 : GainClaim 40 BoxTrial.T14898.target := BoxTrial.T14898.gain
theorem g14899 : GainClaim 40 BoxTrial.GK14899.target := BoxTrial.GK14899.gain
theorem g14901 : GainClaim 40 BoxTrial.T14901.target := BoxTrial.T14901.gain
theorem g14905 : GainClaim 40 BoxTrial.T14905.target := BoxTrial.T14905.gain
theorem g14913 : GainClaim 40 BoxTrial.T14913.target := BoxTrial.T14913.gain
theorem g14914 : GainClaim 40 BoxTrial.T14914.target := BoxTrial.T14914.gain
theorem g14917 : GainClaim 40 BoxTrial.GK14917.target := BoxTrial.GK14917.gain
theorem g14918 : GainClaim 40 BoxTrial.GK14918.target := BoxTrial.GK14918.gain
theorem g14920 : GainClaim 40 BoxTrial.GK14920.target := BoxTrial.GK14920.gain
theorem g14921 : GainClaim 40 BoxTrial.GK14921.target := BoxTrial.GK14921.gain
theorem g14924 : GainClaim 40 BoxTrial.GK14924.target := BoxTrial.GK14924.gain
theorem g14925 : GainClaim 40 BoxTrial.GK14925.target := BoxTrial.GK14925.gain
theorem g14928 : GainClaim 40 BoxTrial.GK14928.target := BoxTrial.GK14928.gain
theorem g14929 : GainClaim 40 BoxTrial.GK14929.target := BoxTrial.GK14929.gain
theorem g14931 : GainClaim 40 BoxTrial.GK14931.target := BoxTrial.GK14931.gain
theorem g14932 : GainClaim 40 BoxTrial.GK14932.target := BoxTrial.GK14932.gain
theorem g14938 : GainClaim 40 BoxTrial.TQ14938Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14938Q32.marginAt (by decide +kernel)
theorem g14939 : GainClaim 40 BoxTrial.TQ14939Q32.target := BoxTrial.TQ14939Q32.gain
theorem g14941 : GainClaim 40 BoxTrial.TQ14941Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14941Q32.marginAt (by decide +kernel)
theorem g14942 : GainClaim 40 BoxTrial.TQ14942Q32.target := BoxTrial.TQ14942Q32.gain
theorem g14946 : GainClaim 40 BoxTrial.TQ14946Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14946Q32.marginAt (by decide +kernel)
theorem g14947 : GainClaim 40 BoxTrial.TQ14947Q32.target := BoxTrial.TQ14947Q32.gain
theorem g14949 : GainClaim 40 BoxTrial.TQ14949Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14949Q32.marginAt (by decide +kernel)
theorem g14950 : GainClaim 40 BoxTrial.TQ14950Q32.target := BoxTrial.TQ14950Q32.gain
theorem g14953 : GainClaim 40 BoxTrial.TQ14953Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14953Q32.marginAt (by decide +kernel)
theorem g14954 : GainClaim 40 BoxTrial.TQ14954Q32.target := BoxTrial.TQ14954Q32.gain
theorem g14956 : GainClaim 40 BoxTrial.TQ14956Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14956Q32.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.T14830.target, BoxTrial.T14834.target, BoxTrial.T14835.target, BoxTrial.T14836.target, BoxTrial.T14839.target, BoxTrial.TQ14840Q32.target, BoxTrial.T14842.target, BoxTrial.GK14843.target, BoxTrial.T14847.target, BoxTrial.T14848.target, BoxTrial.T14850.target, BoxTrial.T14851.target, BoxTrial.T14854.target, BoxTrial.T14855.target, BoxTrial.T14858.target, BoxTrial.T14859.target, BoxTrial.T14861.target, BoxTrial.T14867.target, BoxTrial.T14868.target, BoxTrial.TQ14870Q32.target, BoxTrial.GK14871.target, BoxTrial.TQ14875Q32.target, BoxTrial.TQ14876Q32.target, BoxTrial.T14878.target, BoxTrial.TQ14879Q32.target, BoxTrial.TQ14882Q32.target, BoxTrial.TQ14883Q32.target, BoxTrial.GK14885.target, BoxTrial.TQ14886Q32.target, BoxTrial.T14890.target, BoxTrial.T14891.target, BoxTrial.T14893.target, BoxTrial.T14894.target, BoxTrial.T14898.target, BoxTrial.GK14899.target, BoxTrial.T14901.target, BoxTrial.T14905.target, BoxTrial.T14913.target, BoxTrial.T14914.target, BoxTrial.GK14917.target, BoxTrial.GK14918.target, BoxTrial.GK14920.target, BoxTrial.GK14921.target, BoxTrial.GK14924.target, BoxTrial.GK14925.target, BoxTrial.GK14928.target, BoxTrial.GK14929.target, BoxTrial.GK14931.target, BoxTrial.GK14932.target, BoxTrial.TQ14938Q32.target, BoxTrial.TQ14939Q32.target, BoxTrial.TQ14941Q32.target, BoxTrial.TQ14942Q32.target, BoxTrial.TQ14946Q32.target, BoxTrial.TQ14947Q32.target, BoxTrial.TQ14949Q32.target, BoxTrial.TQ14950Q32.target, BoxTrial.TQ14953Q32.target, BoxTrial.TQ14954Q32.target, BoxTrial.TQ14956Q32.target]
def select (n : ℕ) : Option (Fin 60) := if n < 14891 then (if n < 14859 then (if n < 14843 then (if n < 14836 then (if n < 14834 then (if n = 14830 then some 0 else none) else (if n < 14835 then (if n = 14834 then some 1 else none) else (if n = 14835 then some 2 else none))) else (if n < 14840 then (if n < 14839 then (if n = 14836 then some 3 else none) else (if n = 14839 then some 4 else none)) else (if n < 14842 then (if n = 14840 then some 5 else none) else (if n = 14842 then some 6 else none)))) else (if n < 14851 then (if n < 14848 then (if n < 14847 then (if n = 14843 then some 7 else none) else (if n = 14847 then some 8 else none)) else (if n < 14850 then (if n = 14848 then some 9 else none) else (if n = 14850 then some 10 else none))) else (if n < 14855 then (if n < 14854 then (if n = 14851 then some 11 else none) else (if n = 14854 then some 12 else none)) else (if n < 14858 then (if n = 14855 then some 13 else none) else (if n = 14858 then some 14 else none))))) else (if n < 14876 then (if n < 14868 then (if n < 14861 then (if n = 14859 then some 15 else none) else (if n < 14867 then (if n = 14861 then some 16 else none) else (if n = 14867 then some 17 else none))) else (if n < 14871 then (if n < 14870 then (if n = 14868 then some 18 else none) else (if n = 14870 then some 19 else none)) else (if n < 14875 then (if n = 14871 then some 20 else none) else (if n = 14875 then some 21 else none)))) else (if n < 14883 then (if n < 14879 then (if n < 14878 then (if n = 14876 then some 22 else none) else (if n = 14878 then some 23 else none)) else (if n < 14882 then (if n = 14879 then some 24 else none) else (if n = 14882 then some 25 else none))) else (if n < 14886 then (if n < 14885 then (if n = 14883 then some 26 else none) else (if n = 14885 then some 27 else none)) else (if n < 14890 then (if n = 14886 then some 28 else none) else (if n = 14890 then some 29 else none)))))) else (if n < 14928 then (if n < 14913 then (if n < 14898 then (if n < 14893 then (if n = 14891 then some 30 else none) else (if n < 14894 then (if n = 14893 then some 31 else none) else (if n = 14894 then some 32 else none))) else (if n < 14901 then (if n < 14899 then (if n = 14898 then some 33 else none) else (if n = 14899 then some 34 else none)) else (if n < 14905 then (if n = 14901 then some 35 else none) else (if n = 14905 then some 36 else none)))) else (if n < 14920 then (if n < 14917 then (if n < 14914 then (if n = 14913 then some 37 else none) else (if n = 14914 then some 38 else none)) else (if n < 14918 then (if n = 14917 then some 39 else none) else (if n = 14918 then some 40 else none))) else (if n < 14924 then (if n < 14921 then (if n = 14920 then some 41 else none) else (if n = 14921 then some 42 else none)) else (if n < 14925 then (if n = 14924 then some 43 else none) else (if n = 14925 then some 44 else none))))) else (if n < 14942 then (if n < 14932 then (if n < 14929 then (if n = 14928 then some 45 else none) else (if n < 14931 then (if n = 14929 then some 46 else none) else (if n = 14931 then some 47 else none))) else (if n < 14939 then (if n < 14938 then (if n = 14932 then some 48 else none) else (if n = 14938 then some 49 else none)) else (if n < 14941 then (if n = 14939 then some 50 else none) else (if n = 14941 then some 51 else none)))) else (if n < 14950 then (if n < 14947 then (if n < 14946 then (if n = 14942 then some 52 else none) else (if n = 14946 then some 53 else none)) else (if n < 14949 then (if n = 14947 then some 54 else none) else (if n = 14949 then some 55 else none))) else (if n < 14954 then (if n < 14953 then (if n = 14950 then some 56 else none) else (if n = 14953 then some 57 else none)) else (if n < 14956 then (if n = 14954 then some 58 else none) else (if n = 14956 then some 59 else none))))))
def rows : List ℕ := [14830, 14834, 14835, 14836, 14839, 14840, 14842, 14843, 14847, 14848, 14850, 14851, 14854, 14855, 14858, 14859, 14861, 14867, 14868, 14870, 14871, 14875, 14876, 14878, 14879, 14882, 14883, 14885, 14886, 14890, 14891, 14893, 14894, 14898, 14899, 14901, 14905, 14913, 14914, 14917, 14918, 14920, 14921, 14924, 14925, 14928, 14929, 14931, 14932, 14938, 14939, 14941, 14942, 14946, 14947, 14949, 14950, 14953, 14954, 14956]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g14830
  · exact g14834
  · exact g14835
  · exact g14836
  · exact g14839
  · exact g14840
  · exact g14842
  · exact g14843
  · exact g14847
  · exact g14848
  · exact g14850
  · exact g14851
  · exact g14854
  · exact g14855
  · exact g14858
  · exact g14859
  · exact g14861
  · exact g14867
  · exact g14868
  · exact g14870
  · exact g14871
  · exact g14875
  · exact g14876
  · exact g14878
  · exact g14879
  · exact g14882
  · exact g14883
  · exact g14885
  · exact g14886
  · exact g14890
  · exact g14891
  · exact g14893
  · exact g14894
  · exact g14898
  · exact g14899
  · exact g14901
  · exact g14905
  · exact g14913
  · exact g14914
  · exact g14917
  · exact g14918
  · exact g14920
  · exact g14921
  · exact g14924
  · exact g14925
  · exact g14928
  · exact g14929
  · exact g14931
  · exact g14932
  · exact g14938
  · exact g14939
  · exact g14941
  · exact g14942
  · exact g14946
  · exact g14947
  · exact g14949
  · exact g14950
  · exact g14953
  · exact g14954
  · exact g14956
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk99
