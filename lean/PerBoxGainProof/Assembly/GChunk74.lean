import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK10910
import PerBoxGainProof.Gains.GK10912
import PerBoxGainProof.Gains.GK10913
import PerBoxGainProof.Gains.GK10917
import PerBoxGainProof.Gains.GK10920
import PerBoxGainProof.Gains.GK10988
import PerBoxGainProof.Gains.GK11022
import PerBoxGainProof.Gains.GK11026
import PerBoxGainProof.Gains.GK11042
import PerBoxGainProof.Gains.QKT10983
import PerBoxGainProof.Gains.QKT10991
import PerBoxGainProof.Gains.QKT11007
import PerBoxGainProof.Gains.QKT11008
import PerBoxGainProof.Gains.QKT11039
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10936
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10943
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10965
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10984
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10999
import PerBoxGainProof.Floors.TAt10934
import PerBoxGainProof.Floors.TAt10937
import PerBoxGainProof.Floors.TAt10940
import PerBoxGainProof.Floors.TAt10941
import PerBoxGainProof.Floors.TAt10947
import PerBoxGainProof.Floors.TAt10954
import PerBoxGainProof.Floors.TAt10964
import PerBoxGainProof.Floors.TAt10967
import PerBoxGainProof.Floors.TAt10971
import PerBoxGainProof.Floors.TAt10987
import PerBoxGainProof.Floors.TAt10990
import PerBoxGainProof.Floors.TAt10994
import PerBoxGainProof.Floors.TAt10995
import PerBoxGainProof.Floors.TAt10998
import PerBoxGainProof.Floors.TAt11001
import PerBoxGainProof.Floors.TAt11002
import PerBoxGainProof.Floors.TAt11023
import PerBoxGainProof.Floors.TAt11054
import PerBoxGainProof.Floors.TAt11057
import PerBoxGainProof.Floors.TQAt10918Q32
import PerBoxGainProof.Floors.TQAt10925Q32
import PerBoxGainProof.Floors.TQAt10926Q32
import PerBoxGainProof.Floors.TQAt11010Q32
import PerBoxGainProof.Floors.TQAt11011Q32
import PerBoxGainProof.Floors.TQAt11014Q32
import PerBoxGainProof.Floors.TQAt11015Q32
import PerBoxGainProof.Floors.TQAt11017Q32
import PerBoxGainProof.Floors.TQAt11018Q32
import PerBoxGainProof.Floors.TQAt11025Q32
import PerBoxGainProof.Floors.TQAt11029Q32
import PerBoxGainProof.Floors.TQAt11030Q32
import PerBoxGainProof.Floors.TQAt11032Q32
import PerBoxGainProof.Floors.TQAt11033Q32
import PerBoxGainProof.Floors.TQAt11040Q32
import PerBoxGainProof.Floors.TQAt11043Q32
import PerBoxGainProof.Floors.TQAt11046Q32
import PerBoxGainProof.Floors.TQAt11047Q32
import PerBoxGainProof.Floors.TQAt11049Q32
import PerBoxGainProof.Floors.TQAt11050Q32
import PerBoxGainProof.Floors.TQAt11055Q32
import PerBoxGainProof.Floors.TQAt11058Q32
namespace BoxTrial.GChunk74
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g10910 : GainClaim 40 BoxTrial.GK10910.target := BoxTrial.GK10910.gain
theorem g10912 : GainClaim 40 BoxTrial.GK10912.target := BoxTrial.GK10912.gain
theorem g10913 : GainClaim 40 BoxTrial.GK10913.target := BoxTrial.GK10913.gain
theorem g10917 : GainClaim 40 BoxTrial.GK10917.target := BoxTrial.GK10917.gain
theorem g10918 : GainClaim 40 BoxTrial.TQ10918Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10918Q32.marginAt (by decide +kernel)
theorem g10920 : GainClaim 40 BoxTrial.GK10920.target := BoxTrial.GK10920.gain
theorem g10925 : GainClaim 40 BoxTrial.TQ10925Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10925Q32.marginAt (by decide +kernel)
theorem g10926 : GainClaim 40 BoxTrial.TQ10926Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10926Q32.marginAt (by decide +kernel)
theorem g10934 : GainClaim 40 BoxTrial.T10934.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10934.marginAt (by decide +kernel)
theorem g10936 : GainClaim 40 BoxTrial.T10936.target := BoxTrial.T10936.gain
theorem g10937 : GainClaim 40 BoxTrial.T10937.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10937.marginAt (by decide +kernel)
theorem g10940 : GainClaim 40 BoxTrial.T10940.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10940.marginAt (by decide +kernel)
theorem g10941 : GainClaim 40 BoxTrial.T10941.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10941.marginAt (by decide +kernel)
theorem g10943 : GainClaim 40 BoxTrial.T10943.target := BoxTrial.T10943.gain
theorem g10947 : GainClaim 40 BoxTrial.T10947.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10947.marginAt (by decide +kernel)
theorem g10954 : GainClaim 40 BoxTrial.T10954.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10954.marginAt (by decide +kernel)
theorem g10964 : GainClaim 40 BoxTrial.T10964.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10964.marginAt (by decide +kernel)
theorem g10965 : GainClaim 40 BoxTrial.T10965.target := BoxTrial.T10965.gain
theorem g10967 : GainClaim 40 BoxTrial.T10967.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10967.marginAt (by decide +kernel)
theorem g10971 : GainClaim 40 BoxTrial.T10971.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10971.marginAt (by decide +kernel)
theorem g10983 : GainClaim 40 BoxTrial.QKT10983.target := BoxTrial.QKT10983.gain
theorem g10984 : GainClaim 40 BoxTrial.T10984.target := BoxTrial.T10984.gain
theorem g10987 : GainClaim 40 BoxTrial.T10987.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10987.marginAt (by decide +kernel)
theorem g10988 : GainClaim 40 BoxTrial.GK10988.target := BoxTrial.GK10988.gain
theorem g10990 : GainClaim 40 BoxTrial.T10990.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10990.marginAt (by decide +kernel)
theorem g10991 : GainClaim 40 BoxTrial.QKT10991.target := BoxTrial.QKT10991.gain
theorem g10994 : GainClaim 40 BoxTrial.T10994.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10994.marginAt (by decide +kernel)
theorem g10995 : GainClaim 40 BoxTrial.T10995.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10995.marginAt (by decide +kernel)
theorem g10998 : GainClaim 40 BoxTrial.T10998.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10998.marginAt (by decide +kernel)
theorem g10999 : GainClaim 40 BoxTrial.T10999.target := BoxTrial.T10999.gain
theorem g11001 : GainClaim 40 BoxTrial.T11001.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11001.marginAt (by decide +kernel)
theorem g11002 : GainClaim 40 BoxTrial.T11002.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11002.marginAt (by decide +kernel)
theorem g11007 : GainClaim 40 BoxTrial.QKT11007.target := BoxTrial.QKT11007.gain
theorem g11008 : GainClaim 40 BoxTrial.QKT11008.target := BoxTrial.QKT11008.gain
theorem g11010 : GainClaim 40 BoxTrial.TQ11010Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11010Q32.marginAt (by decide +kernel)
theorem g11011 : GainClaim 40 BoxTrial.TQ11011Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11011Q32.marginAt (by decide +kernel)
theorem g11014 : GainClaim 40 BoxTrial.TQ11014Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11014Q32.marginAt (by decide +kernel)
theorem g11015 : GainClaim 40 BoxTrial.TQ11015Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11015Q32.marginAt (by decide +kernel)
theorem g11017 : GainClaim 40 BoxTrial.TQ11017Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11017Q32.marginAt (by decide +kernel)
theorem g11018 : GainClaim 40 BoxTrial.TQ11018Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11018Q32.marginAt (by decide +kernel)
theorem g11022 : GainClaim 40 BoxTrial.GK11022.target := BoxTrial.GK11022.gain
theorem g11023 : GainClaim 40 BoxTrial.T11023.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11023.marginAt (by decide +kernel)
theorem g11025 : GainClaim 40 BoxTrial.TQ11025Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11025Q32.marginAt (by decide +kernel)
theorem g11026 : GainClaim 40 BoxTrial.GK11026.target := BoxTrial.GK11026.gain
theorem g11029 : GainClaim 40 BoxTrial.TQ11029Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11029Q32.marginAt (by decide +kernel)
theorem g11030 : GainClaim 40 BoxTrial.TQ11030Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11030Q32.marginAt (by decide +kernel)
theorem g11032 : GainClaim 40 BoxTrial.TQ11032Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11032Q32.marginAt (by decide +kernel)
theorem g11033 : GainClaim 40 BoxTrial.TQ11033Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11033Q32.marginAt (by decide +kernel)
theorem g11039 : GainClaim 40 BoxTrial.QKT11039.target := BoxTrial.QKT11039.gain
theorem g11040 : GainClaim 40 BoxTrial.TQ11040Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11040Q32.marginAt (by decide +kernel)
theorem g11042 : GainClaim 40 BoxTrial.GK11042.target := BoxTrial.GK11042.gain
theorem g11043 : GainClaim 40 BoxTrial.TQ11043Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11043Q32.marginAt (by decide +kernel)
theorem g11046 : GainClaim 40 BoxTrial.TQ11046Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11046Q32.marginAt (by decide +kernel)
theorem g11047 : GainClaim 40 BoxTrial.TQ11047Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11047Q32.marginAt (by decide +kernel)
theorem g11049 : GainClaim 40 BoxTrial.TQ11049Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11049Q32.marginAt (by decide +kernel)
theorem g11050 : GainClaim 40 BoxTrial.TQ11050Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11050Q32.marginAt (by decide +kernel)
theorem g11054 : GainClaim 40 BoxTrial.T11054.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11054.marginAt (by decide +kernel)
theorem g11055 : GainClaim 40 BoxTrial.TQ11055Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11055Q32.marginAt (by decide +kernel)
theorem g11057 : GainClaim 40 BoxTrial.T11057.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11057.marginAt (by decide +kernel)
theorem g11058 : GainClaim 40 BoxTrial.TQ11058Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11058Q32.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.GK10910.target, BoxTrial.GK10912.target, BoxTrial.GK10913.target, BoxTrial.GK10917.target, BoxTrial.TQ10918Q32.target, BoxTrial.GK10920.target, BoxTrial.TQ10925Q32.target, BoxTrial.TQ10926Q32.target, BoxTrial.T10934.target, BoxTrial.T10936.target, BoxTrial.T10937.target, BoxTrial.T10940.target, BoxTrial.T10941.target, BoxTrial.T10943.target, BoxTrial.T10947.target, BoxTrial.T10954.target, BoxTrial.T10964.target, BoxTrial.T10965.target, BoxTrial.T10967.target, BoxTrial.T10971.target, BoxTrial.QKT10983.target, BoxTrial.T10984.target, BoxTrial.T10987.target, BoxTrial.GK10988.target, BoxTrial.T10990.target, BoxTrial.QKT10991.target, BoxTrial.T10994.target, BoxTrial.T10995.target, BoxTrial.T10998.target, BoxTrial.T10999.target, BoxTrial.T11001.target, BoxTrial.T11002.target, BoxTrial.QKT11007.target, BoxTrial.QKT11008.target, BoxTrial.TQ11010Q32.target, BoxTrial.TQ11011Q32.target, BoxTrial.TQ11014Q32.target, BoxTrial.TQ11015Q32.target, BoxTrial.TQ11017Q32.target, BoxTrial.TQ11018Q32.target, BoxTrial.GK11022.target, BoxTrial.T11023.target, BoxTrial.TQ11025Q32.target, BoxTrial.GK11026.target, BoxTrial.TQ11029Q32.target, BoxTrial.TQ11030Q32.target, BoxTrial.TQ11032Q32.target, BoxTrial.TQ11033Q32.target, BoxTrial.QKT11039.target, BoxTrial.TQ11040Q32.target, BoxTrial.GK11042.target, BoxTrial.TQ11043Q32.target, BoxTrial.TQ11046Q32.target, BoxTrial.TQ11047Q32.target, BoxTrial.TQ11049Q32.target, BoxTrial.TQ11050Q32.target, BoxTrial.T11054.target, BoxTrial.TQ11055Q32.target, BoxTrial.T11057.target, BoxTrial.TQ11058Q32.target]
def select (n : ℕ) : Option (Fin 60) := if n < 11001 then (if n < 10954 then (if n < 10926 then (if n < 10917 then (if n < 10912 then (if n = 10910 then some 0 else none) else (if n < 10913 then (if n = 10912 then some 1 else none) else (if n = 10913 then some 2 else none))) else (if n < 10920 then (if n < 10918 then (if n = 10917 then some 3 else none) else (if n = 10918 then some 4 else none)) else (if n < 10925 then (if n = 10920 then some 5 else none) else (if n = 10925 then some 6 else none)))) else (if n < 10940 then (if n < 10936 then (if n < 10934 then (if n = 10926 then some 7 else none) else (if n = 10934 then some 8 else none)) else (if n < 10937 then (if n = 10936 then some 9 else none) else (if n = 10937 then some 10 else none))) else (if n < 10943 then (if n < 10941 then (if n = 10940 then some 11 else none) else (if n = 10941 then some 12 else none)) else (if n < 10947 then (if n = 10943 then some 13 else none) else (if n = 10947 then some 14 else none))))) else (if n < 10987 then (if n < 10967 then (if n < 10964 then (if n = 10954 then some 15 else none) else (if n < 10965 then (if n = 10964 then some 16 else none) else (if n = 10965 then some 17 else none))) else (if n < 10983 then (if n < 10971 then (if n = 10967 then some 18 else none) else (if n = 10971 then some 19 else none)) else (if n < 10984 then (if n = 10983 then some 20 else none) else (if n = 10984 then some 21 else none)))) else (if n < 10994 then (if n < 10990 then (if n < 10988 then (if n = 10987 then some 22 else none) else (if n = 10988 then some 23 else none)) else (if n < 10991 then (if n = 10990 then some 24 else none) else (if n = 10991 then some 25 else none))) else (if n < 10998 then (if n < 10995 then (if n = 10994 then some 26 else none) else (if n = 10995 then some 27 else none)) else (if n < 10999 then (if n = 10998 then some 28 else none) else (if n = 10999 then some 29 else none)))))) else (if n < 11030 then (if n < 11015 then (if n < 11008 then (if n < 11002 then (if n = 11001 then some 30 else none) else (if n < 11007 then (if n = 11002 then some 31 else none) else (if n = 11007 then some 32 else none))) else (if n < 11011 then (if n < 11010 then (if n = 11008 then some 33 else none) else (if n = 11010 then some 34 else none)) else (if n < 11014 then (if n = 11011 then some 35 else none) else (if n = 11014 then some 36 else none)))) else (if n < 11023 then (if n < 11018 then (if n < 11017 then (if n = 11015 then some 37 else none) else (if n = 11017 then some 38 else none)) else (if n < 11022 then (if n = 11018 then some 39 else none) else (if n = 11022 then some 40 else none))) else (if n < 11026 then (if n < 11025 then (if n = 11023 then some 41 else none) else (if n = 11025 then some 42 else none)) else (if n < 11029 then (if n = 11026 then some 43 else none) else (if n = 11029 then some 44 else none))))) else (if n < 11046 then (if n < 11039 then (if n < 11032 then (if n = 11030 then some 45 else none) else (if n < 11033 then (if n = 11032 then some 46 else none) else (if n = 11033 then some 47 else none))) else (if n < 11042 then (if n < 11040 then (if n = 11039 then some 48 else none) else (if n = 11040 then some 49 else none)) else (if n < 11043 then (if n = 11042 then some 50 else none) else (if n = 11043 then some 51 else none)))) else (if n < 11054 then (if n < 11049 then (if n < 11047 then (if n = 11046 then some 52 else none) else (if n = 11047 then some 53 else none)) else (if n < 11050 then (if n = 11049 then some 54 else none) else (if n = 11050 then some 55 else none))) else (if n < 11057 then (if n < 11055 then (if n = 11054 then some 56 else none) else (if n = 11055 then some 57 else none)) else (if n < 11058 then (if n = 11057 then some 58 else none) else (if n = 11058 then some 59 else none))))))
def rows : List ℕ := [10910, 10912, 10913, 10917, 10918, 10920, 10925, 10926, 10934, 10936, 10937, 10940, 10941, 10943, 10947, 10954, 10964, 10965, 10967, 10971, 10983, 10984, 10987, 10988, 10990, 10991, 10994, 10995, 10998, 10999, 11001, 11002, 11007, 11008, 11010, 11011, 11014, 11015, 11017, 11018, 11022, 11023, 11025, 11026, 11029, 11030, 11032, 11033, 11039, 11040, 11042, 11043, 11046, 11047, 11049, 11050, 11054, 11055, 11057, 11058]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g10910
  · exact g10912
  · exact g10913
  · exact g10917
  · exact g10918
  · exact g10920
  · exact g10925
  · exact g10926
  · exact g10934
  · exact g10936
  · exact g10937
  · exact g10940
  · exact g10941
  · exact g10943
  · exact g10947
  · exact g10954
  · exact g10964
  · exact g10965
  · exact g10967
  · exact g10971
  · exact g10983
  · exact g10984
  · exact g10987
  · exact g10988
  · exact g10990
  · exact g10991
  · exact g10994
  · exact g10995
  · exact g10998
  · exact g10999
  · exact g11001
  · exact g11002
  · exact g11007
  · exact g11008
  · exact g11010
  · exact g11011
  · exact g11014
  · exact g11015
  · exact g11017
  · exact g11018
  · exact g11022
  · exact g11023
  · exact g11025
  · exact g11026
  · exact g11029
  · exact g11030
  · exact g11032
  · exact g11033
  · exact g11039
  · exact g11040
  · exact g11042
  · exact g11043
  · exact g11046
  · exact g11047
  · exact g11049
  · exact g11050
  · exact g11054
  · exact g11055
  · exact g11057
  · exact g11058
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk74
