import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK16124
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16144
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16160
import PerBoxGainProof.Enclosures.TaylorBoxes.R16.T16161
import PerBoxGainProof.Enclosures.QMBoxes.TQ15990Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15994Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15997Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15998Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16002Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16004Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16013Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16014Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16018Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16019Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16024Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16027Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16030Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16038Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16039Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16042Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16045Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16053Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16055Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16065Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16067Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16071Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16072Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16075Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16079Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16082Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16086Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16094Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16096Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ16110Q32
import PerBoxGainProof.Floors.TQAt15995Q32
import PerBoxGainProof.Floors.TQAt16001Q32
import PerBoxGainProof.Floors.TQAt16012Q32
import PerBoxGainProof.Floors.TQAt16017Q32
import PerBoxGainProof.Floors.TQAt16023Q32
import PerBoxGainProof.Floors.TQAt16026Q32
import PerBoxGainProof.Floors.TQAt16033Q32
import PerBoxGainProof.Floors.TQAt16041Q32
import PerBoxGainProof.Floors.TQAt16046Q32
import PerBoxGainProof.Floors.TQAt16064Q32
import PerBoxGainProof.Floors.TQAt16068Q32
import PerBoxGainProof.Floors.TQAt16074Q32
import PerBoxGainProof.Floors.TQAt16080Q32
import PerBoxGainProof.Floors.TQAt16093Q32
import PerBoxGainProof.Floors.TQAt16100Q32
import PerBoxGainProof.Floors.VAt_c098
import PerBoxGainProof.Floors.VAt_c099
namespace BoxTrial.GChunk107
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g15990 : GainClaim 40 BoxTrial.TQ15990Q32.target := BoxTrial.TQ15990Q32.gain
theorem g15994 : GainClaim 40 BoxTrial.TQ15994Q32.target := BoxTrial.TQ15994Q32.gain
theorem g15995 : GainClaim 40 BoxTrial.TQ15995Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15995Q32.marginAt (by decide +kernel)
theorem g15997 : GainClaim 40 BoxTrial.TQ15997Q32.target := BoxTrial.TQ15997Q32.gain
theorem g15998 : GainClaim 40 BoxTrial.TQ15998Q32.target := BoxTrial.TQ15998Q32.gain
theorem g16001 : GainClaim 40 BoxTrial.TQ16001Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16001Q32.marginAt (by decide +kernel)
theorem g16002 : GainClaim 40 BoxTrial.TQ16002Q32.target := BoxTrial.TQ16002Q32.gain
theorem g16004 : GainClaim 40 BoxTrial.TQ16004Q32.target := BoxTrial.TQ16004Q32.gain
theorem g16012 : GainClaim 40 BoxTrial.TQ16012Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16012Q32.marginAt (by decide +kernel)
theorem g16013 : GainClaim 40 BoxTrial.TQ16013Q32.target := BoxTrial.TQ16013Q32.gain
theorem g16014 : GainClaim 40 BoxTrial.TQ16014Q32.target := BoxTrial.TQ16014Q32.gain
theorem g16017 : GainClaim 40 BoxTrial.TQ16017Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16017Q32.marginAt (by decide +kernel)
theorem g16018 : GainClaim 40 BoxTrial.TQ16018Q32.target := BoxTrial.TQ16018Q32.gain
theorem g16019 : GainClaim 40 BoxTrial.TQ16019Q32.target := BoxTrial.TQ16019Q32.gain
theorem g16023 : GainClaim 40 BoxTrial.TQ16023Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16023Q32.marginAt (by decide +kernel)
theorem g16024 : GainClaim 40 BoxTrial.TQ16024Q32.target := BoxTrial.TQ16024Q32.gain
theorem g16026 : GainClaim 40 BoxTrial.TQ16026Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16026Q32.marginAt (by decide +kernel)
theorem g16027 : GainClaim 40 BoxTrial.TQ16027Q32.target := BoxTrial.TQ16027Q32.gain
theorem g16030 : GainClaim 40 BoxTrial.TQ16030Q32.target := BoxTrial.TQ16030Q32.gain
theorem g16033 : GainClaim 40 BoxTrial.TQ16033Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16033Q32.marginAt (by decide +kernel)
theorem g16038 : GainClaim 40 BoxTrial.TQ16038Q32.target := BoxTrial.TQ16038Q32.gain
theorem g16039 : GainClaim 40 BoxTrial.TQ16039Q32.target := BoxTrial.TQ16039Q32.gain
theorem g16041 : GainClaim 40 BoxTrial.TQ16041Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16041Q32.marginAt (by decide +kernel)
theorem g16042 : GainClaim 40 BoxTrial.TQ16042Q32.target := BoxTrial.TQ16042Q32.gain
theorem g16045 : GainClaim 40 BoxTrial.TQ16045Q32.target := BoxTrial.TQ16045Q32.gain
theorem g16046 : GainClaim 40 BoxTrial.TQ16046Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16046Q32.marginAt (by decide +kernel)
theorem g16053 : GainClaim 40 BoxTrial.TQ16053Q32.target := BoxTrial.TQ16053Q32.gain
theorem g16055 : GainClaim 40 BoxTrial.TQ16055Q32.target := BoxTrial.TQ16055Q32.gain
theorem g16064 : GainClaim 40 BoxTrial.TQ16064Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16064Q32.marginAt (by decide +kernel)
theorem g16065 : GainClaim 40 BoxTrial.TQ16065Q32.target := BoxTrial.TQ16065Q32.gain
theorem g16067 : GainClaim 40 BoxTrial.TQ16067Q32.target := BoxTrial.TQ16067Q32.gain
theorem g16068 : GainClaim 40 BoxTrial.TQ16068Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16068Q32.marginAt (by decide +kernel)
theorem g16071 : GainClaim 40 BoxTrial.TQ16071Q32.target := BoxTrial.TQ16071Q32.gain
theorem g16072 : GainClaim 40 BoxTrial.TQ16072Q32.target := BoxTrial.TQ16072Q32.gain
theorem g16074 : GainClaim 40 BoxTrial.TQ16074Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16074Q32.marginAt (by decide +kernel)
theorem g16075 : GainClaim 40 BoxTrial.TQ16075Q32.target := BoxTrial.TQ16075Q32.gain
theorem g16079 : GainClaim 40 BoxTrial.TQ16079Q32.target := BoxTrial.TQ16079Q32.gain
theorem g16080 : GainClaim 40 BoxTrial.TQ16080Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16080Q32.marginAt (by decide +kernel)
theorem g16082 : GainClaim 40 BoxTrial.TQ16082Q32.target := BoxTrial.TQ16082Q32.gain
theorem g16086 : GainClaim 40 BoxTrial.TQ16086Q32.target := BoxTrial.TQ16086Q32.gain
theorem g16093 : GainClaim 40 BoxTrial.TQ16093Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16093Q32.marginAt (by decide +kernel)
theorem g16094 : GainClaim 40 BoxTrial.TQ16094Q32.target := BoxTrial.TQ16094Q32.gain
theorem g16096 : GainClaim 40 BoxTrial.TQ16096Q32.target := BoxTrial.TQ16096Q32.gain
theorem g16100 : GainClaim 40 BoxTrial.TQ16100Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt16100Q32.marginAt (by decide +kernel)
theorem g16110 : GainClaim 40 BoxTrial.TQ16110Q32.target := BoxTrial.TQ16110Q32.gain
theorem g16124 : GainClaim 40 BoxTrial.GK16124.target := BoxTrial.GK16124.gain
theorem g16139 : GainClaim 40 BoxTrial.VBox16139.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16139 (by decide +kernel)
theorem g16140 : GainClaim 40 BoxTrial.VBox16140.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16140 (by decide +kernel)
theorem g16143 : GainClaim 40 BoxTrial.VBox16143.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16143 (by decide +kernel)
theorem g16144 : GainClaim 40 BoxTrial.T16144.target := BoxTrial.T16144.gain
theorem g16147 : GainClaim 40 BoxTrial.VBox16147.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16147 (by decide +kernel)
theorem g16148 : GainClaim 40 BoxTrial.VBox16148.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16148 (by decide +kernel)
theorem g16150 : GainClaim 40 BoxTrial.VBox16150.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16150 (by decide +kernel)
theorem g16151 : GainClaim 40 BoxTrial.VBox16151.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16151 (by decide +kernel)
theorem g16154 : GainClaim 40 BoxTrial.VBox16154.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16154 (by decide +kernel)
theorem g16156 : GainClaim 40 BoxTrial.VBox16156.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c098.marginAt_16156 (by decide +kernel)
theorem g16157 : GainClaim 40 BoxTrial.VBox16157.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16157 (by decide +kernel)
theorem g16160 : GainClaim 40 BoxTrial.T16160.target := BoxTrial.T16160.gain
theorem g16161 : GainClaim 40 BoxTrial.T16161.target := BoxTrial.T16161.gain
theorem g16164 : GainClaim 40 BoxTrial.VBox16164.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c099.marginAt_16164 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.TQ15990Q32.target, BoxTrial.TQ15994Q32.target, BoxTrial.TQ15995Q32.target, BoxTrial.TQ15997Q32.target, BoxTrial.TQ15998Q32.target, BoxTrial.TQ16001Q32.target, BoxTrial.TQ16002Q32.target, BoxTrial.TQ16004Q32.target, BoxTrial.TQ16012Q32.target, BoxTrial.TQ16013Q32.target, BoxTrial.TQ16014Q32.target, BoxTrial.TQ16017Q32.target, BoxTrial.TQ16018Q32.target, BoxTrial.TQ16019Q32.target, BoxTrial.TQ16023Q32.target, BoxTrial.TQ16024Q32.target, BoxTrial.TQ16026Q32.target, BoxTrial.TQ16027Q32.target, BoxTrial.TQ16030Q32.target, BoxTrial.TQ16033Q32.target, BoxTrial.TQ16038Q32.target, BoxTrial.TQ16039Q32.target, BoxTrial.TQ16041Q32.target, BoxTrial.TQ16042Q32.target, BoxTrial.TQ16045Q32.target, BoxTrial.TQ16046Q32.target, BoxTrial.TQ16053Q32.target, BoxTrial.TQ16055Q32.target, BoxTrial.TQ16064Q32.target, BoxTrial.TQ16065Q32.target, BoxTrial.TQ16067Q32.target, BoxTrial.TQ16068Q32.target, BoxTrial.TQ16071Q32.target, BoxTrial.TQ16072Q32.target, BoxTrial.TQ16074Q32.target, BoxTrial.TQ16075Q32.target, BoxTrial.TQ16079Q32.target, BoxTrial.TQ16080Q32.target, BoxTrial.TQ16082Q32.target, BoxTrial.TQ16086Q32.target, BoxTrial.TQ16093Q32.target, BoxTrial.TQ16094Q32.target, BoxTrial.TQ16096Q32.target, BoxTrial.TQ16100Q32.target, BoxTrial.TQ16110Q32.target, BoxTrial.GK16124.target, BoxTrial.VBox16139.target, BoxTrial.VBox16140.target, BoxTrial.VBox16143.target, BoxTrial.T16144.target, BoxTrial.VBox16147.target, BoxTrial.VBox16148.target, BoxTrial.VBox16150.target, BoxTrial.VBox16151.target, BoxTrial.VBox16154.target, BoxTrial.VBox16156.target, BoxTrial.VBox16157.target, BoxTrial.T16160.target, BoxTrial.T16161.target, BoxTrial.VBox16164.target]
def select (n : ℕ) : Option (Fin 60) := if n < 16067 then (if n < 16024 then (if n < 16004 then (if n < 15997 then (if n < 15994 then (if n = 15990 then some 0 else none) else (if n < 15995 then (if n = 15994 then some 1 else none) else (if n = 15995 then some 2 else none))) else (if n < 16001 then (if n < 15998 then (if n = 15997 then some 3 else none) else (if n = 15998 then some 4 else none)) else (if n < 16002 then (if n = 16001 then some 5 else none) else (if n = 16002 then some 6 else none)))) else (if n < 16017 then (if n < 16013 then (if n < 16012 then (if n = 16004 then some 7 else none) else (if n = 16012 then some 8 else none)) else (if n < 16014 then (if n = 16013 then some 9 else none) else (if n = 16014 then some 10 else none))) else (if n < 16019 then (if n < 16018 then (if n = 16017 then some 11 else none) else (if n = 16018 then some 12 else none)) else (if n < 16023 then (if n = 16019 then some 13 else none) else (if n = 16023 then some 14 else none))))) else (if n < 16041 then (if n < 16030 then (if n < 16026 then (if n = 16024 then some 15 else none) else (if n < 16027 then (if n = 16026 then some 16 else none) else (if n = 16027 then some 17 else none))) else (if n < 16038 then (if n < 16033 then (if n = 16030 then some 18 else none) else (if n = 16033 then some 19 else none)) else (if n < 16039 then (if n = 16038 then some 20 else none) else (if n = 16039 then some 21 else none)))) else (if n < 16053 then (if n < 16045 then (if n < 16042 then (if n = 16041 then some 22 else none) else (if n = 16042 then some 23 else none)) else (if n < 16046 then (if n = 16045 then some 24 else none) else (if n = 16046 then some 25 else none))) else (if n < 16064 then (if n < 16055 then (if n = 16053 then some 26 else none) else (if n = 16055 then some 27 else none)) else (if n < 16065 then (if n = 16064 then some 28 else none) else (if n = 16065 then some 29 else none)))))) else (if n < 16124 then (if n < 16080 then (if n < 16072 then (if n < 16068 then (if n = 16067 then some 30 else none) else (if n < 16071 then (if n = 16068 then some 31 else none) else (if n = 16071 then some 32 else none))) else (if n < 16075 then (if n < 16074 then (if n = 16072 then some 33 else none) else (if n = 16074 then some 34 else none)) else (if n < 16079 then (if n = 16075 then some 35 else none) else (if n = 16079 then some 36 else none)))) else (if n < 16094 then (if n < 16086 then (if n < 16082 then (if n = 16080 then some 37 else none) else (if n = 16082 then some 38 else none)) else (if n < 16093 then (if n = 16086 then some 39 else none) else (if n = 16093 then some 40 else none))) else (if n < 16100 then (if n < 16096 then (if n = 16094 then some 41 else none) else (if n = 16096 then some 42 else none)) else (if n < 16110 then (if n = 16100 then some 43 else none) else (if n = 16110 then some 44 else none))))) else (if n < 16150 then (if n < 16143 then (if n < 16139 then (if n = 16124 then some 45 else none) else (if n < 16140 then (if n = 16139 then some 46 else none) else (if n = 16140 then some 47 else none))) else (if n < 16147 then (if n < 16144 then (if n = 16143 then some 48 else none) else (if n = 16144 then some 49 else none)) else (if n < 16148 then (if n = 16147 then some 50 else none) else (if n = 16148 then some 51 else none)))) else (if n < 16157 then (if n < 16154 then (if n < 16151 then (if n = 16150 then some 52 else none) else (if n = 16151 then some 53 else none)) else (if n < 16156 then (if n = 16154 then some 54 else none) else (if n = 16156 then some 55 else none))) else (if n < 16161 then (if n < 16160 then (if n = 16157 then some 56 else none) else (if n = 16160 then some 57 else none)) else (if n < 16164 then (if n = 16161 then some 58 else none) else (if n = 16164 then some 59 else none))))))
def rows : List ℕ := [15990, 15994, 15995, 15997, 15998, 16001, 16002, 16004, 16012, 16013, 16014, 16017, 16018, 16019, 16023, 16024, 16026, 16027, 16030, 16033, 16038, 16039, 16041, 16042, 16045, 16046, 16053, 16055, 16064, 16065, 16067, 16068, 16071, 16072, 16074, 16075, 16079, 16080, 16082, 16086, 16093, 16094, 16096, 16100, 16110, 16124, 16139, 16140, 16143, 16144, 16147, 16148, 16150, 16151, 16154, 16156, 16157, 16160, 16161, 16164]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g15990
  · exact g15994
  · exact g15995
  · exact g15997
  · exact g15998
  · exact g16001
  · exact g16002
  · exact g16004
  · exact g16012
  · exact g16013
  · exact g16014
  · exact g16017
  · exact g16018
  · exact g16019
  · exact g16023
  · exact g16024
  · exact g16026
  · exact g16027
  · exact g16030
  · exact g16033
  · exact g16038
  · exact g16039
  · exact g16041
  · exact g16042
  · exact g16045
  · exact g16046
  · exact g16053
  · exact g16055
  · exact g16064
  · exact g16065
  · exact g16067
  · exact g16068
  · exact g16071
  · exact g16072
  · exact g16074
  · exact g16075
  · exact g16079
  · exact g16080
  · exact g16082
  · exact g16086
  · exact g16093
  · exact g16094
  · exact g16096
  · exact g16100
  · exact g16110
  · exact g16124
  · exact g16139
  · exact g16140
  · exact g16143
  · exact g16144
  · exact g16147
  · exact g16148
  · exact g16150
  · exact g16151
  · exact g16154
  · exact g16156
  · exact g16157
  · exact g16160
  · exact g16161
  · exact g16164
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk107
