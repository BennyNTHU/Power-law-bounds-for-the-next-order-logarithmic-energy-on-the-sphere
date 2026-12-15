import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK7901
import PerBoxGainProof.Gains.GK7904
import PerBoxGainProof.Gains.GK7916
import PerBoxGainProof.Gains.GK7922
import PerBoxGainProof.Gains.GK7926
import PerBoxGainProof.Gains.GK7929
import PerBoxGainProof.Gains.GK7958
import PerBoxGainProof.Gains.GK7978
import PerBoxGainProof.Gains.GK7981
import PerBoxGainProof.Gains.GK7982
import PerBoxGainProof.Gains.GK7998
import PerBoxGainProof.Gains.GK7999
import PerBoxGainProof.Gains.GK8002
import PerBoxGainProof.Gains.GK8007
import PerBoxGainProof.Gains.GK8009
import PerBoxGainProof.Floors.TAt7902
import PerBoxGainProof.Floors.TAt7905
import PerBoxGainProof.Floors.TAt7908
import PerBoxGainProof.Floors.TAt7909
import PerBoxGainProof.Floors.TAt7911
import PerBoxGainProof.Floors.TAt7912
import PerBoxGainProof.Floors.TAt7917
import PerBoxGainProof.Floors.TAt7919
import PerBoxGainProof.Floors.TAt7927
import PerBoxGainProof.Floors.TAt7930
import PerBoxGainProof.Floors.TAt7933
import PerBoxGainProof.Floors.TAt7934
import PerBoxGainProof.Floors.TAt7936
import PerBoxGainProof.Floors.TAt7937
import PerBoxGainProof.Floors.TAt7959
import PerBoxGainProof.Floors.TAt7961
import PerBoxGainProof.Floors.TAt7962
import PerBoxGainProof.Floors.TAt7993
import PerBoxGainProof.Floors.TAt7994
import PerBoxGainProof.Floors.TAt7996
import PerBoxGainProof.Floors.TAt8017
import PerBoxGainProof.Floors.TAt8018
import PerBoxGainProof.Floors.TAt8020
import PerBoxGainProof.Floors.TAt8021
import PerBoxGainProof.Floors.TAt8024
import PerBoxGainProof.Floors.VAt_c057
import PerBoxGainProof.Floors.VAt_c058
namespace BoxTrial.GChunk52
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g7901 : GainClaim 40 BoxTrial.GK7901.target := BoxTrial.GK7901.gain
theorem g7902 : GainClaim 40 BoxTrial.T7902.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7902.marginAt (by decide +kernel)
theorem g7904 : GainClaim 40 BoxTrial.GK7904.target := BoxTrial.GK7904.gain
theorem g7905 : GainClaim 40 BoxTrial.T7905.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7905.marginAt (by decide +kernel)
theorem g7908 : GainClaim 40 BoxTrial.T7908.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7908.marginAt (by decide +kernel)
theorem g7909 : GainClaim 40 BoxTrial.T7909.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7909.marginAt (by decide +kernel)
theorem g7911 : GainClaim 40 BoxTrial.T7911.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7911.marginAt (by decide +kernel)
theorem g7912 : GainClaim 40 BoxTrial.T7912.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7912.marginAt (by decide +kernel)
theorem g7916 : GainClaim 40 BoxTrial.GK7916.target := BoxTrial.GK7916.gain
theorem g7917 : GainClaim 40 BoxTrial.T7917.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7917.marginAt (by decide +kernel)
theorem g7919 : GainClaim 40 BoxTrial.T7919.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7919.marginAt (by decide +kernel)
theorem g7921 : GainClaim 40 BoxTrial.VBox7921.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7921 (by decide +kernel)
theorem g7922 : GainClaim 40 BoxTrial.GK7922.target := BoxTrial.GK7922.gain
theorem g7926 : GainClaim 40 BoxTrial.GK7926.target := BoxTrial.GK7926.gain
theorem g7927 : GainClaim 40 BoxTrial.T7927.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7927.marginAt (by decide +kernel)
theorem g7929 : GainClaim 40 BoxTrial.GK7929.target := BoxTrial.GK7929.gain
theorem g7930 : GainClaim 40 BoxTrial.T7930.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7930.marginAt (by decide +kernel)
theorem g7933 : GainClaim 40 BoxTrial.T7933.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7933.marginAt (by decide +kernel)
theorem g7934 : GainClaim 40 BoxTrial.T7934.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7934.marginAt (by decide +kernel)
theorem g7936 : GainClaim 40 BoxTrial.T7936.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7936.marginAt (by decide +kernel)
theorem g7937 : GainClaim 40 BoxTrial.T7937.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7937.marginAt (by decide +kernel)
theorem g7943 : GainClaim 40 BoxTrial.VBox7943.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7943 (by decide +kernel)
theorem g7944 : GainClaim 40 BoxTrial.VBox7944.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7944 (by decide +kernel)
theorem g7946 : GainClaim 40 BoxTrial.VBox7946.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7946 (by decide +kernel)
theorem g7947 : GainClaim 40 BoxTrial.VBox7947.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7947 (by decide +kernel)
theorem g7950 : GainClaim 40 BoxTrial.VBox7950.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7950 (by decide +kernel)
theorem g7951 : GainClaim 40 BoxTrial.VBox7951.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7951 (by decide +kernel)
theorem g7953 : GainClaim 40 BoxTrial.VBox7953.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7953 (by decide +kernel)
theorem g7954 : GainClaim 40 BoxTrial.VBox7954.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7954 (by decide +kernel)
theorem g7958 : GainClaim 40 BoxTrial.GK7958.target := BoxTrial.GK7958.gain
theorem g7959 : GainClaim 40 BoxTrial.T7959.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7959.marginAt (by decide +kernel)
theorem g7961 : GainClaim 40 BoxTrial.T7961.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7961.marginAt (by decide +kernel)
theorem g7962 : GainClaim 40 BoxTrial.T7962.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7962.marginAt (by decide +kernel)
theorem g7965 : GainClaim 40 BoxTrial.VBox7965.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7965 (by decide +kernel)
theorem g7967 : GainClaim 40 BoxTrial.VBox7967.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7967 (by decide +kernel)
theorem g7968 : GainClaim 40 BoxTrial.VBox7968.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7968 (by decide +kernel)
theorem g7970 : GainClaim 40 BoxTrial.VBox7970.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7970 (by decide +kernel)
theorem g7972 : GainClaim 40 BoxTrial.VBox7972.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7972 (by decide +kernel)
theorem g7978 : GainClaim 40 BoxTrial.GK7978.target := BoxTrial.GK7978.gain
theorem g7979 : GainClaim 40 BoxTrial.VBox7979.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7979 (by decide +kernel)
theorem g7981 : GainClaim 40 BoxTrial.GK7981.target := BoxTrial.GK7981.gain
theorem g7982 : GainClaim 40 BoxTrial.GK7982.target := BoxTrial.GK7982.gain
theorem g7985 : GainClaim 40 BoxTrial.VBox7985.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7985 (by decide +kernel)
theorem g7986 : GainClaim 40 BoxTrial.VBox7986.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7986 (by decide +kernel)
theorem g7988 : GainClaim 40 BoxTrial.VBox7988.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7988 (by decide +kernel)
theorem g7989 : GainClaim 40 BoxTrial.VBox7989.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c057.marginAt_7989 (by decide +kernel)
theorem g7993 : GainClaim 40 BoxTrial.T7993.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7993.marginAt (by decide +kernel)
theorem g7994 : GainClaim 40 BoxTrial.T7994.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7994.marginAt (by decide +kernel)
theorem g7996 : GainClaim 40 BoxTrial.T7996.target := gainClaim_of_at (by norm_num) BoxTrial.TAt7996.marginAt (by decide +kernel)
theorem g7998 : GainClaim 40 BoxTrial.GK7998.target := BoxTrial.GK7998.gain
theorem g7999 : GainClaim 40 BoxTrial.GK7999.target := BoxTrial.GK7999.gain
theorem g8002 : GainClaim 40 BoxTrial.GK8002.target := BoxTrial.GK8002.gain
theorem g8004 : GainClaim 40 BoxTrial.VBox8004.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c058.marginAt_8004 (by decide +kernel)
theorem g8007 : GainClaim 40 BoxTrial.GK8007.target := BoxTrial.GK8007.gain
theorem g8009 : GainClaim 40 BoxTrial.GK8009.target := BoxTrial.GK8009.gain
theorem g8017 : GainClaim 40 BoxTrial.T8017.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8017.marginAt (by decide +kernel)
theorem g8018 : GainClaim 40 BoxTrial.T8018.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8018.marginAt (by decide +kernel)
theorem g8020 : GainClaim 40 BoxTrial.T8020.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8020.marginAt (by decide +kernel)
theorem g8021 : GainClaim 40 BoxTrial.T8021.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8021.marginAt (by decide +kernel)
theorem g8024 : GainClaim 40 BoxTrial.T8024.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8024.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.GK7901.target, BoxTrial.T7902.target, BoxTrial.GK7904.target, BoxTrial.T7905.target, BoxTrial.T7908.target, BoxTrial.T7909.target, BoxTrial.T7911.target, BoxTrial.T7912.target, BoxTrial.GK7916.target, BoxTrial.T7917.target, BoxTrial.T7919.target, BoxTrial.VBox7921.target, BoxTrial.GK7922.target, BoxTrial.GK7926.target, BoxTrial.T7927.target, BoxTrial.GK7929.target, BoxTrial.T7930.target, BoxTrial.T7933.target, BoxTrial.T7934.target, BoxTrial.T7936.target, BoxTrial.T7937.target, BoxTrial.VBox7943.target, BoxTrial.VBox7944.target, BoxTrial.VBox7946.target, BoxTrial.VBox7947.target, BoxTrial.VBox7950.target, BoxTrial.VBox7951.target, BoxTrial.VBox7953.target, BoxTrial.VBox7954.target, BoxTrial.GK7958.target, BoxTrial.T7959.target, BoxTrial.T7961.target, BoxTrial.T7962.target, BoxTrial.VBox7965.target, BoxTrial.VBox7967.target, BoxTrial.VBox7968.target, BoxTrial.VBox7970.target, BoxTrial.VBox7972.target, BoxTrial.GK7978.target, BoxTrial.VBox7979.target, BoxTrial.GK7981.target, BoxTrial.GK7982.target, BoxTrial.VBox7985.target, BoxTrial.VBox7986.target, BoxTrial.VBox7988.target, BoxTrial.VBox7989.target, BoxTrial.T7993.target, BoxTrial.T7994.target, BoxTrial.T7996.target, BoxTrial.GK7998.target, BoxTrial.GK7999.target, BoxTrial.GK8002.target, BoxTrial.VBox8004.target, BoxTrial.GK8007.target, BoxTrial.GK8009.target, BoxTrial.T8017.target, BoxTrial.T8018.target, BoxTrial.T8020.target, BoxTrial.T8021.target, BoxTrial.T8024.target]
def select (n : ℕ) : Option (Fin 60) := if n < 7959 then (if n < 7929 then (if n < 7912 then (if n < 7905 then (if n < 7902 then (if n = 7901 then some 0 else none) else (if n < 7904 then (if n = 7902 then some 1 else none) else (if n = 7904 then some 2 else none))) else (if n < 7909 then (if n < 7908 then (if n = 7905 then some 3 else none) else (if n = 7908 then some 4 else none)) else (if n < 7911 then (if n = 7909 then some 5 else none) else (if n = 7911 then some 6 else none)))) else (if n < 7921 then (if n < 7917 then (if n < 7916 then (if n = 7912 then some 7 else none) else (if n = 7916 then some 8 else none)) else (if n < 7919 then (if n = 7917 then some 9 else none) else (if n = 7919 then some 10 else none))) else (if n < 7926 then (if n < 7922 then (if n = 7921 then some 11 else none) else (if n = 7922 then some 12 else none)) else (if n < 7927 then (if n = 7926 then some 13 else none) else (if n = 7927 then some 14 else none))))) else (if n < 7944 then (if n < 7934 then (if n < 7930 then (if n = 7929 then some 15 else none) else (if n < 7933 then (if n = 7930 then some 16 else none) else (if n = 7933 then some 17 else none))) else (if n < 7937 then (if n < 7936 then (if n = 7934 then some 18 else none) else (if n = 7936 then some 19 else none)) else (if n < 7943 then (if n = 7937 then some 20 else none) else (if n = 7943 then some 21 else none)))) else (if n < 7951 then (if n < 7947 then (if n < 7946 then (if n = 7944 then some 22 else none) else (if n = 7946 then some 23 else none)) else (if n < 7950 then (if n = 7947 then some 24 else none) else (if n = 7950 then some 25 else none))) else (if n < 7954 then (if n < 7953 then (if n = 7951 then some 26 else none) else (if n = 7953 then some 27 else none)) else (if n < 7958 then (if n = 7954 then some 28 else none) else (if n = 7958 then some 29 else none)))))) else (if n < 7989 then (if n < 7972 then (if n < 7965 then (if n < 7961 then (if n = 7959 then some 30 else none) else (if n < 7962 then (if n = 7961 then some 31 else none) else (if n = 7962 then some 32 else none))) else (if n < 7968 then (if n < 7967 then (if n = 7965 then some 33 else none) else (if n = 7967 then some 34 else none)) else (if n < 7970 then (if n = 7968 then some 35 else none) else (if n = 7970 then some 36 else none)))) else (if n < 7982 then (if n < 7979 then (if n < 7978 then (if n = 7972 then some 37 else none) else (if n = 7978 then some 38 else none)) else (if n < 7981 then (if n = 7979 then some 39 else none) else (if n = 7981 then some 40 else none))) else (if n < 7986 then (if n < 7985 then (if n = 7982 then some 41 else none) else (if n = 7985 then some 42 else none)) else (if n < 7988 then (if n = 7986 then some 43 else none) else (if n = 7988 then some 44 else none))))) else (if n < 8004 then (if n < 7996 then (if n < 7993 then (if n = 7989 then some 45 else none) else (if n < 7994 then (if n = 7993 then some 46 else none) else (if n = 7994 then some 47 else none))) else (if n < 7999 then (if n < 7998 then (if n = 7996 then some 48 else none) else (if n = 7998 then some 49 else none)) else (if n < 8002 then (if n = 7999 then some 50 else none) else (if n = 8002 then some 51 else none)))) else (if n < 8018 then (if n < 8009 then (if n < 8007 then (if n = 8004 then some 52 else none) else (if n = 8007 then some 53 else none)) else (if n < 8017 then (if n = 8009 then some 54 else none) else (if n = 8017 then some 55 else none))) else (if n < 8021 then (if n < 8020 then (if n = 8018 then some 56 else none) else (if n = 8020 then some 57 else none)) else (if n < 8024 then (if n = 8021 then some 58 else none) else (if n = 8024 then some 59 else none))))))
def rows : List ℕ := [7901, 7902, 7904, 7905, 7908, 7909, 7911, 7912, 7916, 7917, 7919, 7921, 7922, 7926, 7927, 7929, 7930, 7933, 7934, 7936, 7937, 7943, 7944, 7946, 7947, 7950, 7951, 7953, 7954, 7958, 7959, 7961, 7962, 7965, 7967, 7968, 7970, 7972, 7978, 7979, 7981, 7982, 7985, 7986, 7988, 7989, 7993, 7994, 7996, 7998, 7999, 8002, 8004, 8007, 8009, 8017, 8018, 8020, 8021, 8024]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g7901
  · exact g7902
  · exact g7904
  · exact g7905
  · exact g7908
  · exact g7909
  · exact g7911
  · exact g7912
  · exact g7916
  · exact g7917
  · exact g7919
  · exact g7921
  · exact g7922
  · exact g7926
  · exact g7927
  · exact g7929
  · exact g7930
  · exact g7933
  · exact g7934
  · exact g7936
  · exact g7937
  · exact g7943
  · exact g7944
  · exact g7946
  · exact g7947
  · exact g7950
  · exact g7951
  · exact g7953
  · exact g7954
  · exact g7958
  · exact g7959
  · exact g7961
  · exact g7962
  · exact g7965
  · exact g7967
  · exact g7968
  · exact g7970
  · exact g7972
  · exact g7978
  · exact g7979
  · exact g7981
  · exact g7982
  · exact g7985
  · exact g7986
  · exact g7988
  · exact g7989
  · exact g7993
  · exact g7994
  · exact g7996
  · exact g7998
  · exact g7999
  · exact g8002
  · exact g8004
  · exact g8007
  · exact g8009
  · exact g8017
  · exact g8018
  · exact g8020
  · exact g8021
  · exact g8024
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk52
