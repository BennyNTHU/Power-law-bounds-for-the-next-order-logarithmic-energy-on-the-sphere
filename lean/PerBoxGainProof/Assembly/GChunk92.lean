import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK13733
import PerBoxGainProof.Gains.GK13734
import PerBoxGainProof.Gains.GK13737
import PerBoxGainProof.Gains.GK13738
import PerBoxGainProof.Gains.GK13740
import PerBoxGainProof.Gains.GK13753
import PerBoxGainProof.Gains.GK13764
import PerBoxGainProof.Gains.GK13767
import PerBoxGainProof.Gains.GK13800
import PerBoxGainProof.Gains.GK13860
import PerBoxGainProof.Gains.GK13865
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13705
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13707
import PerBoxGainProof.Enclosures.TaylorBoxes.R13.T13731
import PerBoxGainProof.Floors.TAt13697
import PerBoxGainProof.Floors.TAt13704
import PerBoxGainProof.Floors.TAt13711
import PerBoxGainProof.Floors.TAt13730
import PerBoxGainProof.Floors.TAt13745
import PerBoxGainProof.Enclosures.QMBoxes.TQ13765Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ13771Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ13777Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ13780Q32
import PerBoxGainProof.Floors.TQAt13768Q32
import PerBoxGainProof.Floors.TQAt13772Q32
import PerBoxGainProof.Floors.TQAt13779Q32
import PerBoxGainProof.Floors.TQAt13797Q32
import PerBoxGainProof.Floors.VAt_c092
import PerBoxGainProof.Floors.VAt_c093
namespace BoxTrial.GChunk92
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g13697 : GainClaim 40 BoxTrial.T13697.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13697.marginAt (by decide +kernel)
theorem g13704 : GainClaim 40 BoxTrial.T13704.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13704.marginAt (by decide +kernel)
theorem g13705 : GainClaim 40 BoxTrial.T13705.target := gainClaim_of_at (by norm_num) BoxTrial.T13705.marginAt (by decide +kernel)
theorem g13707 : GainClaim 40 BoxTrial.T13707.target := BoxTrial.T13707.gain
theorem g13711 : GainClaim 40 BoxTrial.T13711.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13711.marginAt (by decide +kernel)
theorem g13730 : GainClaim 40 BoxTrial.T13730.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13730.marginAt (by decide +kernel)
theorem g13731 : GainClaim 40 BoxTrial.T13731.target := gainClaim_of_at (by norm_num) BoxTrial.T13731.marginAt (by decide +kernel)
theorem g13733 : GainClaim 40 BoxTrial.GK13733.target := BoxTrial.GK13733.gain
theorem g13734 : GainClaim 40 BoxTrial.GK13734.target := BoxTrial.GK13734.gain
theorem g13737 : GainClaim 40 BoxTrial.GK13737.target := BoxTrial.GK13737.gain
theorem g13738 : GainClaim 40 BoxTrial.GK13738.target := BoxTrial.GK13738.gain
theorem g13740 : GainClaim 40 BoxTrial.GK13740.target := BoxTrial.GK13740.gain
theorem g13745 : GainClaim 40 BoxTrial.T13745.target := gainClaim_of_at (by norm_num) BoxTrial.TAt13745.marginAt (by decide +kernel)
theorem g13753 : GainClaim 40 BoxTrial.GK13753.target := BoxTrial.GK13753.gain
theorem g13764 : GainClaim 40 BoxTrial.GK13764.target := BoxTrial.GK13764.gain
theorem g13765 : GainClaim 40 BoxTrial.TQ13765Q32.target := BoxTrial.TQ13765Q32.gain
theorem g13767 : GainClaim 40 BoxTrial.GK13767.target := BoxTrial.GK13767.gain
theorem g13768 : GainClaim 40 BoxTrial.TQ13768Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt13768Q32.marginAt (by decide +kernel)
theorem g13771 : GainClaim 40 BoxTrial.TQ13771Q32.target := BoxTrial.TQ13771Q32.gain
theorem g13772 : GainClaim 40 BoxTrial.TQ13772Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt13772Q32.marginAt (by decide +kernel)
theorem g13777 : GainClaim 40 BoxTrial.TQ13777Q32.target := BoxTrial.TQ13777Q32.gain
theorem g13779 : GainClaim 40 BoxTrial.TQ13779Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt13779Q32.marginAt (by decide +kernel)
theorem g13780 : GainClaim 40 BoxTrial.TQ13780Q32.target := BoxTrial.TQ13780Q32.gain
theorem g13797 : GainClaim 40 BoxTrial.TQ13797Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt13797Q32.marginAt (by decide +kernel)
theorem g13800 : GainClaim 40 BoxTrial.GK13800.target := BoxTrial.GK13800.gain
theorem g13860 : GainClaim 40 BoxTrial.GK13860.target := BoxTrial.GK13860.gain
theorem g13864 : GainClaim 40 BoxTrial.VBox13864.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13864 (by decide +kernel)
theorem g13865 : GainClaim 40 BoxTrial.GK13865.target := BoxTrial.GK13865.gain
theorem g13886 : GainClaim 40 BoxTrial.VBox13886.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13886 (by decide +kernel)
theorem g13889 : GainClaim 40 BoxTrial.VBox13889.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13889 (by decide +kernel)
theorem g13890 : GainClaim 40 BoxTrial.VBox13890.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13890 (by decide +kernel)
theorem g13896 : GainClaim 40 BoxTrial.VBox13896.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13896 (by decide +kernel)
theorem g13899 : GainClaim 40 BoxTrial.VBox13899.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13899 (by decide +kernel)
theorem g13900 : GainClaim 40 BoxTrial.VBox13900.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13900 (by decide +kernel)
theorem g13903 : GainClaim 40 BoxTrial.VBox13903.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13903 (by decide +kernel)
theorem g13904 : GainClaim 40 BoxTrial.VBox13904.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13904 (by decide +kernel)
theorem g13906 : GainClaim 40 BoxTrial.VBox13906.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13906 (by decide +kernel)
theorem g13907 : GainClaim 40 BoxTrial.VBox13907.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13907 (by decide +kernel)
theorem g13917 : GainClaim 40 BoxTrial.VBox13917.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13917 (by decide +kernel)
theorem g13919 : GainClaim 40 BoxTrial.VBox13919.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13919 (by decide +kernel)
theorem g13920 : GainClaim 40 BoxTrial.VBox13920.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13920 (by decide +kernel)
theorem g13925 : GainClaim 40 BoxTrial.VBox13925.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13925 (by decide +kernel)
theorem g13928 : GainClaim 40 BoxTrial.VBox13928.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13928 (by decide +kernel)
theorem g13930 : GainClaim 40 BoxTrial.VBox13930.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13930 (by decide +kernel)
theorem g13931 : GainClaim 40 BoxTrial.VBox13931.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13931 (by decide +kernel)
theorem g13933 : GainClaim 40 BoxTrial.VBox13933.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13933 (by decide +kernel)
theorem g13935 : GainClaim 40 BoxTrial.VBox13935.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13935 (by decide +kernel)
theorem g13936 : GainClaim 40 BoxTrial.VBox13936.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13936 (by decide +kernel)
theorem g13942 : GainClaim 40 BoxTrial.VBox13942.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13942 (by decide +kernel)
theorem g13943 : GainClaim 40 BoxTrial.VBox13943.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c092.marginAt_13943 (by decide +kernel)
theorem g13945 : GainClaim 40 BoxTrial.VBox13945.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13945 (by decide +kernel)
theorem g13946 : GainClaim 40 BoxTrial.VBox13946.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13946 (by decide +kernel)
theorem g13949 : GainClaim 40 BoxTrial.VBox13949.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13949 (by decide +kernel)
theorem g13950 : GainClaim 40 BoxTrial.VBox13950.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13950 (by decide +kernel)
theorem g13952 : GainClaim 40 BoxTrial.VBox13952.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13952 (by decide +kernel)
theorem g13958 : GainClaim 40 BoxTrial.VBox13958.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13958 (by decide +kernel)
theorem g13960 : GainClaim 40 BoxTrial.VBox13960.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13960 (by decide +kernel)
theorem g13967 : GainClaim 40 BoxTrial.VBox13967.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13967 (by decide +kernel)
theorem g13968 : GainClaim 40 BoxTrial.VBox13968.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13968 (by decide +kernel)
theorem g13970 : GainClaim 40 BoxTrial.VBox13970.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c093.marginAt_13970 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.T13697.target, BoxTrial.T13704.target, BoxTrial.T13705.target, BoxTrial.T13707.target, BoxTrial.T13711.target, BoxTrial.T13730.target, BoxTrial.T13731.target, BoxTrial.GK13733.target, BoxTrial.GK13734.target, BoxTrial.GK13737.target, BoxTrial.GK13738.target, BoxTrial.GK13740.target, BoxTrial.T13745.target, BoxTrial.GK13753.target, BoxTrial.GK13764.target, BoxTrial.TQ13765Q32.target, BoxTrial.GK13767.target, BoxTrial.TQ13768Q32.target, BoxTrial.TQ13771Q32.target, BoxTrial.TQ13772Q32.target, BoxTrial.TQ13777Q32.target, BoxTrial.TQ13779Q32.target, BoxTrial.TQ13780Q32.target, BoxTrial.TQ13797Q32.target, BoxTrial.GK13800.target, BoxTrial.GK13860.target, BoxTrial.VBox13864.target, BoxTrial.GK13865.target, BoxTrial.VBox13886.target, BoxTrial.VBox13889.target, BoxTrial.VBox13890.target, BoxTrial.VBox13896.target, BoxTrial.VBox13899.target, BoxTrial.VBox13900.target, BoxTrial.VBox13903.target, BoxTrial.VBox13904.target, BoxTrial.VBox13906.target, BoxTrial.VBox13907.target, BoxTrial.VBox13917.target, BoxTrial.VBox13919.target, BoxTrial.VBox13920.target, BoxTrial.VBox13925.target, BoxTrial.VBox13928.target, BoxTrial.VBox13930.target, BoxTrial.VBox13931.target, BoxTrial.VBox13933.target, BoxTrial.VBox13935.target, BoxTrial.VBox13936.target, BoxTrial.VBox13942.target, BoxTrial.VBox13943.target, BoxTrial.VBox13945.target, BoxTrial.VBox13946.target, BoxTrial.VBox13949.target, BoxTrial.VBox13950.target, BoxTrial.VBox13952.target, BoxTrial.VBox13958.target, BoxTrial.VBox13960.target, BoxTrial.VBox13967.target, BoxTrial.VBox13968.target, BoxTrial.VBox13970.target]
def select (n : ℕ) : Option (Fin 60) := if n < 13890 then (if n < 13765 then (if n < 13733 then (if n < 13707 then (if n < 13704 then (if n = 13697 then some 0 else none) else (if n < 13705 then (if n = 13704 then some 1 else none) else (if n = 13705 then some 2 else none))) else (if n < 13730 then (if n < 13711 then (if n = 13707 then some 3 else none) else (if n = 13711 then some 4 else none)) else (if n < 13731 then (if n = 13730 then some 5 else none) else (if n = 13731 then some 6 else none)))) else (if n < 13740 then (if n < 13737 then (if n < 13734 then (if n = 13733 then some 7 else none) else (if n = 13734 then some 8 else none)) else (if n < 13738 then (if n = 13737 then some 9 else none) else (if n = 13738 then some 10 else none))) else (if n < 13753 then (if n < 13745 then (if n = 13740 then some 11 else none) else (if n = 13745 then some 12 else none)) else (if n < 13764 then (if n = 13753 then some 13 else none) else (if n = 13764 then some 14 else none))))) else (if n < 13780 then (if n < 13771 then (if n < 13767 then (if n = 13765 then some 15 else none) else (if n < 13768 then (if n = 13767 then some 16 else none) else (if n = 13768 then some 17 else none))) else (if n < 13777 then (if n < 13772 then (if n = 13771 then some 18 else none) else (if n = 13772 then some 19 else none)) else (if n < 13779 then (if n = 13777 then some 20 else none) else (if n = 13779 then some 21 else none)))) else (if n < 13864 then (if n < 13800 then (if n < 13797 then (if n = 13780 then some 22 else none) else (if n = 13797 then some 23 else none)) else (if n < 13860 then (if n = 13800 then some 24 else none) else (if n = 13860 then some 25 else none))) else (if n < 13886 then (if n < 13865 then (if n = 13864 then some 26 else none) else (if n = 13865 then some 27 else none)) else (if n < 13889 then (if n = 13886 then some 28 else none) else (if n = 13889 then some 29 else none)))))) else (if n < 13933 then (if n < 13907 then (if n < 13900 then (if n < 13896 then (if n = 13890 then some 30 else none) else (if n < 13899 then (if n = 13896 then some 31 else none) else (if n = 13899 then some 32 else none))) else (if n < 13904 then (if n < 13903 then (if n = 13900 then some 33 else none) else (if n = 13903 then some 34 else none)) else (if n < 13906 then (if n = 13904 then some 35 else none) else (if n = 13906 then some 36 else none)))) else (if n < 13925 then (if n < 13919 then (if n < 13917 then (if n = 13907 then some 37 else none) else (if n = 13917 then some 38 else none)) else (if n < 13920 then (if n = 13919 then some 39 else none) else (if n = 13920 then some 40 else none))) else (if n < 13930 then (if n < 13928 then (if n = 13925 then some 41 else none) else (if n = 13928 then some 42 else none)) else (if n < 13931 then (if n = 13930 then some 43 else none) else (if n = 13931 then some 44 else none))))) else (if n < 13949 then (if n < 13942 then (if n < 13935 then (if n = 13933 then some 45 else none) else (if n < 13936 then (if n = 13935 then some 46 else none) else (if n = 13936 then some 47 else none))) else (if n < 13945 then (if n < 13943 then (if n = 13942 then some 48 else none) else (if n = 13943 then some 49 else none)) else (if n < 13946 then (if n = 13945 then some 50 else none) else (if n = 13946 then some 51 else none)))) else (if n < 13960 then (if n < 13952 then (if n < 13950 then (if n = 13949 then some 52 else none) else (if n = 13950 then some 53 else none)) else (if n < 13958 then (if n = 13952 then some 54 else none) else (if n = 13958 then some 55 else none))) else (if n < 13968 then (if n < 13967 then (if n = 13960 then some 56 else none) else (if n = 13967 then some 57 else none)) else (if n < 13970 then (if n = 13968 then some 58 else none) else (if n = 13970 then some 59 else none))))))
def rows : List ℕ := [13697, 13704, 13705, 13707, 13711, 13730, 13731, 13733, 13734, 13737, 13738, 13740, 13745, 13753, 13764, 13765, 13767, 13768, 13771, 13772, 13777, 13779, 13780, 13797, 13800, 13860, 13864, 13865, 13886, 13889, 13890, 13896, 13899, 13900, 13903, 13904, 13906, 13907, 13917, 13919, 13920, 13925, 13928, 13930, 13931, 13933, 13935, 13936, 13942, 13943, 13945, 13946, 13949, 13950, 13952, 13958, 13960, 13967, 13968, 13970]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g13697
  · exact g13704
  · exact g13705
  · exact g13707
  · exact g13711
  · exact g13730
  · exact g13731
  · exact g13733
  · exact g13734
  · exact g13737
  · exact g13738
  · exact g13740
  · exact g13745
  · exact g13753
  · exact g13764
  · exact g13765
  · exact g13767
  · exact g13768
  · exact g13771
  · exact g13772
  · exact g13777
  · exact g13779
  · exact g13780
  · exact g13797
  · exact g13800
  · exact g13860
  · exact g13864
  · exact g13865
  · exact g13886
  · exact g13889
  · exact g13890
  · exact g13896
  · exact g13899
  · exact g13900
  · exact g13903
  · exact g13904
  · exact g13906
  · exact g13907
  · exact g13917
  · exact g13919
  · exact g13920
  · exact g13925
  · exact g13928
  · exact g13930
  · exact g13931
  · exact g13933
  · exact g13935
  · exact g13936
  · exact g13942
  · exact g13943
  · exact g13945
  · exact g13946
  · exact g13949
  · exact g13950
  · exact g13952
  · exact g13958
  · exact g13960
  · exact g13967
  · exact g13968
  · exact g13970
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk92
