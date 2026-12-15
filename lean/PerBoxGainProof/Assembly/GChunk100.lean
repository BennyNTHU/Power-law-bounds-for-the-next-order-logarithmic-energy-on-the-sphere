import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK15033
import PerBoxGainProof.Gains.GK15043
import PerBoxGainProof.Gains.GK15044
import PerBoxGainProof.Gains.GK15046
import PerBoxGainProof.Gains.GK15047
import PerBoxGainProof.Gains.GK15054
import PerBoxGainProof.Gains.GK15076
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15028
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15029
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15032
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15035
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15036
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15039
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15040
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15077
import PerBoxGainProof.Enclosures.QMBoxes.TQ14957Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14962Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14965Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14970Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14973Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14977Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14980Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14986Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14989Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14994Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ14997Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15001Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15004Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15009Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15012Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15017Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15020Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15023Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15056Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15061Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15064Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15068Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15071Q32
import PerBoxGainProof.Floors.TQAt14961Q32
import PerBoxGainProof.Floors.TQAt14964Q32
import PerBoxGainProof.Floors.TQAt14969Q32
import PerBoxGainProof.Floors.TQAt14972Q32
import PerBoxGainProof.Floors.TQAt14976Q32
import PerBoxGainProof.Floors.TQAt14979Q32
import PerBoxGainProof.Floors.TQAt14985Q32
import PerBoxGainProof.Floors.TQAt14988Q32
import PerBoxGainProof.Floors.TQAt14993Q32
import PerBoxGainProof.Floors.TQAt14996Q32
import PerBoxGainProof.Floors.TQAt15000Q32
import PerBoxGainProof.Floors.TQAt15003Q32
import PerBoxGainProof.Floors.TQAt15008Q32
import PerBoxGainProof.Floors.TQAt15011Q32
import PerBoxGainProof.Floors.TQAt15016Q32
import PerBoxGainProof.Floors.TQAt15019Q32
import PerBoxGainProof.Floors.TQAt15022Q32
import PerBoxGainProof.Floors.TQAt15053Q32
import PerBoxGainProof.Floors.TQAt15057Q32
import PerBoxGainProof.Floors.TQAt15062Q32
import PerBoxGainProof.Floors.TQAt15065Q32
import PerBoxGainProof.Floors.TQAt15069Q32
namespace BoxTrial.GChunk100
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g14957 : GainClaim 40 BoxTrial.TQ14957Q32.target := BoxTrial.TQ14957Q32.gain
theorem g14961 : GainClaim 40 BoxTrial.TQ14961Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14961Q32.marginAt (by decide +kernel)
theorem g14962 : GainClaim 40 BoxTrial.TQ14962Q32.target := BoxTrial.TQ14962Q32.gain
theorem g14964 : GainClaim 40 BoxTrial.TQ14964Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14964Q32.marginAt (by decide +kernel)
theorem g14965 : GainClaim 40 BoxTrial.TQ14965Q32.target := BoxTrial.TQ14965Q32.gain
theorem g14969 : GainClaim 40 BoxTrial.TQ14969Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14969Q32.marginAt (by decide +kernel)
theorem g14970 : GainClaim 40 BoxTrial.TQ14970Q32.target := BoxTrial.TQ14970Q32.gain
theorem g14972 : GainClaim 40 BoxTrial.TQ14972Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14972Q32.marginAt (by decide +kernel)
theorem g14973 : GainClaim 40 BoxTrial.TQ14973Q32.target := BoxTrial.TQ14973Q32.gain
theorem g14976 : GainClaim 40 BoxTrial.TQ14976Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14976Q32.marginAt (by decide +kernel)
theorem g14977 : GainClaim 40 BoxTrial.TQ14977Q32.target := BoxTrial.TQ14977Q32.gain
theorem g14979 : GainClaim 40 BoxTrial.TQ14979Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14979Q32.marginAt (by decide +kernel)
theorem g14980 : GainClaim 40 BoxTrial.TQ14980Q32.target := BoxTrial.TQ14980Q32.gain
theorem g14985 : GainClaim 40 BoxTrial.TQ14985Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14985Q32.marginAt (by decide +kernel)
theorem g14986 : GainClaim 40 BoxTrial.TQ14986Q32.target := BoxTrial.TQ14986Q32.gain
theorem g14988 : GainClaim 40 BoxTrial.TQ14988Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14988Q32.marginAt (by decide +kernel)
theorem g14989 : GainClaim 40 BoxTrial.TQ14989Q32.target := BoxTrial.TQ14989Q32.gain
theorem g14993 : GainClaim 40 BoxTrial.TQ14993Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14993Q32.marginAt (by decide +kernel)
theorem g14994 : GainClaim 40 BoxTrial.TQ14994Q32.target := BoxTrial.TQ14994Q32.gain
theorem g14996 : GainClaim 40 BoxTrial.TQ14996Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt14996Q32.marginAt (by decide +kernel)
theorem g14997 : GainClaim 40 BoxTrial.TQ14997Q32.target := BoxTrial.TQ14997Q32.gain
theorem g15000 : GainClaim 40 BoxTrial.TQ15000Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15000Q32.marginAt (by decide +kernel)
theorem g15001 : GainClaim 40 BoxTrial.TQ15001Q32.target := BoxTrial.TQ15001Q32.gain
theorem g15003 : GainClaim 40 BoxTrial.TQ15003Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15003Q32.marginAt (by decide +kernel)
theorem g15004 : GainClaim 40 BoxTrial.TQ15004Q32.target := BoxTrial.TQ15004Q32.gain
theorem g15008 : GainClaim 40 BoxTrial.TQ15008Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15008Q32.marginAt (by decide +kernel)
theorem g15009 : GainClaim 40 BoxTrial.TQ15009Q32.target := BoxTrial.TQ15009Q32.gain
theorem g15011 : GainClaim 40 BoxTrial.TQ15011Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15011Q32.marginAt (by decide +kernel)
theorem g15012 : GainClaim 40 BoxTrial.TQ15012Q32.target := BoxTrial.TQ15012Q32.gain
theorem g15016 : GainClaim 40 BoxTrial.TQ15016Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15016Q32.marginAt (by decide +kernel)
theorem g15017 : GainClaim 40 BoxTrial.TQ15017Q32.target := BoxTrial.TQ15017Q32.gain
theorem g15019 : GainClaim 40 BoxTrial.TQ15019Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15019Q32.marginAt (by decide +kernel)
theorem g15020 : GainClaim 40 BoxTrial.TQ15020Q32.target := BoxTrial.TQ15020Q32.gain
theorem g15022 : GainClaim 40 BoxTrial.TQ15022Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15022Q32.marginAt (by decide +kernel)
theorem g15023 : GainClaim 40 BoxTrial.TQ15023Q32.target := BoxTrial.TQ15023Q32.gain
theorem g15028 : GainClaim 40 BoxTrial.T15028.target := BoxTrial.T15028.gain
theorem g15029 : GainClaim 40 BoxTrial.T15029.target := BoxTrial.T15029.gain
theorem g15032 : GainClaim 40 BoxTrial.T15032.target := BoxTrial.T15032.gain
theorem g15033 : GainClaim 40 BoxTrial.GK15033.target := BoxTrial.GK15033.gain
theorem g15035 : GainClaim 40 BoxTrial.T15035.target := BoxTrial.T15035.gain
theorem g15036 : GainClaim 40 BoxTrial.T15036.target := BoxTrial.T15036.gain
theorem g15039 : GainClaim 40 BoxTrial.T15039.target := BoxTrial.T15039.gain
theorem g15040 : GainClaim 40 BoxTrial.T15040.target := BoxTrial.T15040.gain
theorem g15043 : GainClaim 40 BoxTrial.GK15043.target := BoxTrial.GK15043.gain
theorem g15044 : GainClaim 40 BoxTrial.GK15044.target := BoxTrial.GK15044.gain
theorem g15046 : GainClaim 40 BoxTrial.GK15046.target := BoxTrial.GK15046.gain
theorem g15047 : GainClaim 40 BoxTrial.GK15047.target := BoxTrial.GK15047.gain
theorem g15053 : GainClaim 40 BoxTrial.TQ15053Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15053Q32.marginAt (by decide +kernel)
theorem g15054 : GainClaim 40 BoxTrial.GK15054.target := BoxTrial.GK15054.gain
theorem g15056 : GainClaim 40 BoxTrial.TQ15056Q32.target := BoxTrial.TQ15056Q32.gain
theorem g15057 : GainClaim 40 BoxTrial.TQ15057Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15057Q32.marginAt (by decide +kernel)
theorem g15061 : GainClaim 40 BoxTrial.TQ15061Q32.target := BoxTrial.TQ15061Q32.gain
theorem g15062 : GainClaim 40 BoxTrial.TQ15062Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15062Q32.marginAt (by decide +kernel)
theorem g15064 : GainClaim 40 BoxTrial.TQ15064Q32.target := BoxTrial.TQ15064Q32.gain
theorem g15065 : GainClaim 40 BoxTrial.TQ15065Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15065Q32.marginAt (by decide +kernel)
theorem g15068 : GainClaim 40 BoxTrial.TQ15068Q32.target := BoxTrial.TQ15068Q32.gain
theorem g15069 : GainClaim 40 BoxTrial.TQ15069Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15069Q32.marginAt (by decide +kernel)
theorem g15071 : GainClaim 40 BoxTrial.TQ15071Q32.target := BoxTrial.TQ15071Q32.gain
theorem g15076 : GainClaim 40 BoxTrial.GK15076.target := BoxTrial.GK15076.gain
theorem g15077 : GainClaim 40 BoxTrial.T15077.target := BoxTrial.T15077.gain
def boxes : Fin 60 → Box := ![BoxTrial.TQ14957Q32.target, BoxTrial.TQ14961Q32.target, BoxTrial.TQ14962Q32.target, BoxTrial.TQ14964Q32.target, BoxTrial.TQ14965Q32.target, BoxTrial.TQ14969Q32.target, BoxTrial.TQ14970Q32.target, BoxTrial.TQ14972Q32.target, BoxTrial.TQ14973Q32.target, BoxTrial.TQ14976Q32.target, BoxTrial.TQ14977Q32.target, BoxTrial.TQ14979Q32.target, BoxTrial.TQ14980Q32.target, BoxTrial.TQ14985Q32.target, BoxTrial.TQ14986Q32.target, BoxTrial.TQ14988Q32.target, BoxTrial.TQ14989Q32.target, BoxTrial.TQ14993Q32.target, BoxTrial.TQ14994Q32.target, BoxTrial.TQ14996Q32.target, BoxTrial.TQ14997Q32.target, BoxTrial.TQ15000Q32.target, BoxTrial.TQ15001Q32.target, BoxTrial.TQ15003Q32.target, BoxTrial.TQ15004Q32.target, BoxTrial.TQ15008Q32.target, BoxTrial.TQ15009Q32.target, BoxTrial.TQ15011Q32.target, BoxTrial.TQ15012Q32.target, BoxTrial.TQ15016Q32.target, BoxTrial.TQ15017Q32.target, BoxTrial.TQ15019Q32.target, BoxTrial.TQ15020Q32.target, BoxTrial.TQ15022Q32.target, BoxTrial.TQ15023Q32.target, BoxTrial.T15028.target, BoxTrial.T15029.target, BoxTrial.T15032.target, BoxTrial.GK15033.target, BoxTrial.T15035.target, BoxTrial.T15036.target, BoxTrial.T15039.target, BoxTrial.T15040.target, BoxTrial.GK15043.target, BoxTrial.GK15044.target, BoxTrial.GK15046.target, BoxTrial.GK15047.target, BoxTrial.TQ15053Q32.target, BoxTrial.GK15054.target, BoxTrial.TQ15056Q32.target, BoxTrial.TQ15057Q32.target, BoxTrial.TQ15061Q32.target, BoxTrial.TQ15062Q32.target, BoxTrial.TQ15064Q32.target, BoxTrial.TQ15065Q32.target, BoxTrial.TQ15068Q32.target, BoxTrial.TQ15069Q32.target, BoxTrial.TQ15071Q32.target, BoxTrial.GK15076.target, BoxTrial.T15077.target]
def select (n : ℕ) : Option (Fin 60) := if n < 15017 then (if n < 14988 then (if n < 14972 then (if n < 14964 then (if n < 14961 then (if n = 14957 then some 0 else none) else (if n < 14962 then (if n = 14961 then some 1 else none) else (if n = 14962 then some 2 else none))) else (if n < 14969 then (if n < 14965 then (if n = 14964 then some 3 else none) else (if n = 14965 then some 4 else none)) else (if n < 14970 then (if n = 14969 then some 5 else none) else (if n = 14970 then some 6 else none)))) else (if n < 14979 then (if n < 14976 then (if n < 14973 then (if n = 14972 then some 7 else none) else (if n = 14973 then some 8 else none)) else (if n < 14977 then (if n = 14976 then some 9 else none) else (if n = 14977 then some 10 else none))) else (if n < 14985 then (if n < 14980 then (if n = 14979 then some 11 else none) else (if n = 14980 then some 12 else none)) else (if n < 14986 then (if n = 14985 then some 13 else none) else (if n = 14986 then some 14 else none))))) else (if n < 15001 then (if n < 14994 then (if n < 14989 then (if n = 14988 then some 15 else none) else (if n < 14993 then (if n = 14989 then some 16 else none) else (if n = 14993 then some 17 else none))) else (if n < 14997 then (if n < 14996 then (if n = 14994 then some 18 else none) else (if n = 14996 then some 19 else none)) else (if n < 15000 then (if n = 14997 then some 20 else none) else (if n = 15000 then some 21 else none)))) else (if n < 15009 then (if n < 15004 then (if n < 15003 then (if n = 15001 then some 22 else none) else (if n = 15003 then some 23 else none)) else (if n < 15008 then (if n = 15004 then some 24 else none) else (if n = 15008 then some 25 else none))) else (if n < 15012 then (if n < 15011 then (if n = 15009 then some 26 else none) else (if n = 15011 then some 27 else none)) else (if n < 15016 then (if n = 15012 then some 28 else none) else (if n = 15016 then some 29 else none)))))) else (if n < 15046 then (if n < 15032 then (if n < 15022 then (if n < 15019 then (if n = 15017 then some 30 else none) else (if n < 15020 then (if n = 15019 then some 31 else none) else (if n = 15020 then some 32 else none))) else (if n < 15028 then (if n < 15023 then (if n = 15022 then some 33 else none) else (if n = 15023 then some 34 else none)) else (if n < 15029 then (if n = 15028 then some 35 else none) else (if n = 15029 then some 36 else none)))) else (if n < 15039 then (if n < 15035 then (if n < 15033 then (if n = 15032 then some 37 else none) else (if n = 15033 then some 38 else none)) else (if n < 15036 then (if n = 15035 then some 39 else none) else (if n = 15036 then some 40 else none))) else (if n < 15043 then (if n < 15040 then (if n = 15039 then some 41 else none) else (if n = 15040 then some 42 else none)) else (if n < 15044 then (if n = 15043 then some 43 else none) else (if n = 15044 then some 44 else none))))) else (if n < 15062 then (if n < 15054 then (if n < 15047 then (if n = 15046 then some 45 else none) else (if n < 15053 then (if n = 15047 then some 46 else none) else (if n = 15053 then some 47 else none))) else (if n < 15057 then (if n < 15056 then (if n = 15054 then some 48 else none) else (if n = 15056 then some 49 else none)) else (if n < 15061 then (if n = 15057 then some 50 else none) else (if n = 15061 then some 51 else none)))) else (if n < 15069 then (if n < 15065 then (if n < 15064 then (if n = 15062 then some 52 else none) else (if n = 15064 then some 53 else none)) else (if n < 15068 then (if n = 15065 then some 54 else none) else (if n = 15068 then some 55 else none))) else (if n < 15076 then (if n < 15071 then (if n = 15069 then some 56 else none) else (if n = 15071 then some 57 else none)) else (if n < 15077 then (if n = 15076 then some 58 else none) else (if n = 15077 then some 59 else none))))))
def rows : List ℕ := [14957, 14961, 14962, 14964, 14965, 14969, 14970, 14972, 14973, 14976, 14977, 14979, 14980, 14985, 14986, 14988, 14989, 14993, 14994, 14996, 14997, 15000, 15001, 15003, 15004, 15008, 15009, 15011, 15012, 15016, 15017, 15019, 15020, 15022, 15023, 15028, 15029, 15032, 15033, 15035, 15036, 15039, 15040, 15043, 15044, 15046, 15047, 15053, 15054, 15056, 15057, 15061, 15062, 15064, 15065, 15068, 15069, 15071, 15076, 15077]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g14957
  · exact g14961
  · exact g14962
  · exact g14964
  · exact g14965
  · exact g14969
  · exact g14970
  · exact g14972
  · exact g14973
  · exact g14976
  · exact g14977
  · exact g14979
  · exact g14980
  · exact g14985
  · exact g14986
  · exact g14988
  · exact g14989
  · exact g14993
  · exact g14994
  · exact g14996
  · exact g14997
  · exact g15000
  · exact g15001
  · exact g15003
  · exact g15004
  · exact g15008
  · exact g15009
  · exact g15011
  · exact g15012
  · exact g15016
  · exact g15017
  · exact g15019
  · exact g15020
  · exact g15022
  · exact g15023
  · exact g15028
  · exact g15029
  · exact g15032
  · exact g15033
  · exact g15035
  · exact g15036
  · exact g15039
  · exact g15040
  · exact g15043
  · exact g15044
  · exact g15046
  · exact g15047
  · exact g15053
  · exact g15054
  · exact g15056
  · exact g15057
  · exact g15061
  · exact g15062
  · exact g15064
  · exact g15065
  · exact g15068
  · exact g15069
  · exact g15071
  · exact g15076
  · exact g15077
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk100
