import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK106
import PerBoxGainProof.Gains.GK107
import PerBoxGainProof.Gains.GK140
import PerBoxGainProof.Gains.GK142
import PerBoxGainProof.Gains.GK143
import PerBoxGainProof.Gains.GK154
import PerBoxGainProof.Gains.GK155
import PerBoxGainProof.Gains.GK73
import PerBoxGainProof.Gains.GK79
import PerBoxGainProof.Gains.GK92
import PerBoxGainProof.Gains.GK94
import PerBoxGainProof.Gains.GK95
import PerBoxGainProof.Gains.GK99
import PerBoxGainProof.Enclosures.QMBoxes.TQ129Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ132Q32
import PerBoxGainProof.Floors.TQAt102Q32
import PerBoxGainProof.Floors.TQAt103Q32
import PerBoxGainProof.Floors.TQAt109Q32
import PerBoxGainProof.Floors.TQAt110Q32
import PerBoxGainProof.Floors.TQAt117Q32
import PerBoxGainProof.Floors.TQAt130Q32
import PerBoxGainProof.Floors.TQAt135Q32
import PerBoxGainProof.Floors.TQAt158Q32
import PerBoxGainProof.Floors.VAt_c000
import PerBoxGainProof.Floors.VBoxAt15
import PerBoxGainProof.Floors.VBoxAt17
import PerBoxGainProof.Floors.VBoxAt18
import PerBoxGainProof.Floors.VBoxAt20
import PerBoxGainProof.Floors.VBoxAt22
import PerBoxGainProof.Floors.VBoxAt23
import PerBoxGainProof.Floors.VBoxAt40
import PerBoxGainProof.Floors.VBoxAt41
import PerBoxGainProof.Gains.VK100
import PerBoxGainProof.Gains.VK146
import PerBoxGainProof.Gains.VK147
import PerBoxGainProof.Gains.VK149
import PerBoxGainProof.Gains.VK150
import PerBoxGainProof.Gains.VK161
import PerBoxGainProof.Gains.VK162
import PerBoxGainProof.Gains.VK29
import PerBoxGainProof.Gains.VK32
import PerBoxGainProof.Gains.VK33
import PerBoxGainProof.Gains.VK37
import PerBoxGainProof.Gains.VK38
import PerBoxGainProof.Gains.VK44
import PerBoxGainProof.Gains.VK45
import PerBoxGainProof.Gains.VK81
import PerBoxGainProof.Gains.VK82
import PerBoxGainProof.Gains.VK89
import PerBoxGainProof.Gains.VK90
namespace BoxTrial.GChunk0
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g15 : GainClaim 40 BoxTrial.VBoxAt15.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt15.marginAt (by decide +kernel)
theorem g17 : GainClaim 40 BoxTrial.VBoxAt17.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt17.marginAt (by decide +kernel)
theorem g18 : GainClaim 40 BoxTrial.VBoxAt18.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt18.marginAt (by decide +kernel)
theorem g20 : GainClaim 40 BoxTrial.VBoxAt20.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt20.marginAt (by decide +kernel)
theorem g22 : GainClaim 40 BoxTrial.VBoxAt22.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt22.marginAt (by decide +kernel)
theorem g23 : GainClaim 40 BoxTrial.VBoxAt23.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt23.marginAt (by decide +kernel)
theorem g29 : GainClaim 40 BoxTrial.VK29.target := BoxTrial.VK29.gain
theorem g32 : GainClaim 40 BoxTrial.VK32.target := BoxTrial.VK32.gain
theorem g33 : GainClaim 40 BoxTrial.VK33.target := BoxTrial.VK33.gain
theorem g37 : GainClaim 40 BoxTrial.VK37.target := BoxTrial.VK37.gain
theorem g38 : GainClaim 40 BoxTrial.VK38.target := BoxTrial.VK38.gain
theorem g40 : GainClaim 40 BoxTrial.VBoxAt40.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt40.marginAt (by decide +kernel)
theorem g41 : GainClaim 40 BoxTrial.VBoxAt41.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt41.marginAt (by decide +kernel)
theorem g44 : GainClaim 40 BoxTrial.VK44.target := BoxTrial.VK44.gain
theorem g45 : GainClaim 40 BoxTrial.VK45.target := BoxTrial.VK45.gain
theorem g47 : GainClaim 40 BoxTrial.VBox47.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_47 (by decide +kernel)
theorem g48 : GainClaim 40 BoxTrial.VBox48.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_48 (by decide +kernel)
theorem g55 : GainClaim 40 BoxTrial.VBox55.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_55 (by decide +kernel)
theorem g59 : GainClaim 40 BoxTrial.VBox59.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_59 (by decide +kernel)
theorem g62 : GainClaim 40 BoxTrial.VBox62.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_62 (by decide +kernel)
theorem g63 : GainClaim 40 BoxTrial.VBox63.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_63 (by decide +kernel)
theorem g73 : GainClaim 40 BoxTrial.GK73.target := BoxTrial.GK73.gain
theorem g79 : GainClaim 40 BoxTrial.GK79.target := BoxTrial.GK79.gain
theorem g81 : GainClaim 40 BoxTrial.VK81.target := BoxTrial.VK81.gain
theorem g82 : GainClaim 40 BoxTrial.VK82.target := BoxTrial.VK82.gain
theorem g89 : GainClaim 40 BoxTrial.VK89.target := BoxTrial.VK89.gain
theorem g90 : GainClaim 40 BoxTrial.VK90.target := BoxTrial.VK90.gain
theorem g92 : GainClaim 40 BoxTrial.GK92.target := BoxTrial.GK92.gain
theorem g94 : GainClaim 40 BoxTrial.GK94.target := BoxTrial.GK94.gain
theorem g95 : GainClaim 40 BoxTrial.GK95.target := BoxTrial.GK95.gain
theorem g99 : GainClaim 40 BoxTrial.GK99.target := BoxTrial.GK99.gain
theorem g100 : GainClaim 40 BoxTrial.VK100.target := BoxTrial.VK100.gain
theorem g102 : GainClaim 40 BoxTrial.TQ102Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt102Q32.marginAt (by decide +kernel)
theorem g103 : GainClaim 40 BoxTrial.TQ103Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt103Q32.marginAt (by decide +kernel)
theorem g106 : GainClaim 40 BoxTrial.GK106.target := BoxTrial.GK106.gain
theorem g107 : GainClaim 40 BoxTrial.GK107.target := BoxTrial.GK107.gain
theorem g109 : GainClaim 40 BoxTrial.TQ109Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt109Q32.marginAt (by decide +kernel)
theorem g110 : GainClaim 40 BoxTrial.TQ110Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt110Q32.marginAt (by decide +kernel)
theorem g117 : GainClaim 40 BoxTrial.TQ117Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt117Q32.marginAt (by decide +kernel)
theorem g122 : GainClaim 40 BoxTrial.VBox122.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_122 (by decide +kernel)
theorem g125 : GainClaim 40 BoxTrial.VBox125.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_125 (by decide +kernel)
theorem g126 : GainClaim 40 BoxTrial.VBox126.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_126 (by decide +kernel)
theorem g129 : GainClaim 40 BoxTrial.TQ129Q32.target := BoxTrial.TQ129Q32.gain
theorem g130 : GainClaim 40 BoxTrial.TQ130Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt130Q32.marginAt (by decide +kernel)
theorem g132 : GainClaim 40 BoxTrial.TQ132Q32.target := BoxTrial.TQ132Q32.gain
theorem g134 : GainClaim 40 BoxTrial.VBox134.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_134 (by decide +kernel)
theorem g135 : GainClaim 40 BoxTrial.TQ135Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt135Q32.marginAt (by decide +kernel)
theorem g140 : GainClaim 40 BoxTrial.GK140.target := BoxTrial.GK140.gain
theorem g142 : GainClaim 40 BoxTrial.GK142.target := BoxTrial.GK142.gain
theorem g143 : GainClaim 40 BoxTrial.GK143.target := BoxTrial.GK143.gain
theorem g146 : GainClaim 40 BoxTrial.VK146.target := BoxTrial.VK146.gain
theorem g147 : GainClaim 40 BoxTrial.VK147.target := BoxTrial.VK147.gain
theorem g149 : GainClaim 40 BoxTrial.VK149.target := BoxTrial.VK149.gain
theorem g150 : GainClaim 40 BoxTrial.VK150.target := BoxTrial.VK150.gain
theorem g154 : GainClaim 40 BoxTrial.GK154.target := BoxTrial.GK154.gain
theorem g155 : GainClaim 40 BoxTrial.GK155.target := BoxTrial.GK155.gain
theorem g157 : GainClaim 40 BoxTrial.VBox157.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c000.marginAt_157 (by decide +kernel)
theorem g158 : GainClaim 40 BoxTrial.TQ158Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt158Q32.marginAt (by decide +kernel)
theorem g161 : GainClaim 40 BoxTrial.VK161.target := BoxTrial.VK161.gain
theorem g162 : GainClaim 40 BoxTrial.VK162.target := BoxTrial.VK162.gain
def boxes : Fin 60 → Box := ![BoxTrial.VBoxAt15.target, BoxTrial.VBoxAt17.target, BoxTrial.VBoxAt18.target, BoxTrial.VBoxAt20.target, BoxTrial.VBoxAt22.target, BoxTrial.VBoxAt23.target, BoxTrial.VK29.target, BoxTrial.VK32.target, BoxTrial.VK33.target, BoxTrial.VK37.target, BoxTrial.VK38.target, BoxTrial.VBoxAt40.target, BoxTrial.VBoxAt41.target, BoxTrial.VK44.target, BoxTrial.VK45.target, BoxTrial.VBox47.target, BoxTrial.VBox48.target, BoxTrial.VBox55.target, BoxTrial.VBox59.target, BoxTrial.VBox62.target, BoxTrial.VBox63.target, BoxTrial.GK73.target, BoxTrial.GK79.target, BoxTrial.VK81.target, BoxTrial.VK82.target, BoxTrial.VK89.target, BoxTrial.VK90.target, BoxTrial.GK92.target, BoxTrial.GK94.target, BoxTrial.GK95.target, BoxTrial.GK99.target, BoxTrial.VK100.target, BoxTrial.TQ102Q32.target, BoxTrial.TQ103Q32.target, BoxTrial.GK106.target, BoxTrial.GK107.target, BoxTrial.TQ109Q32.target, BoxTrial.TQ110Q32.target, BoxTrial.TQ117Q32.target, BoxTrial.VBox122.target, BoxTrial.VBox125.target, BoxTrial.VBox126.target, BoxTrial.TQ129Q32.target, BoxTrial.TQ130Q32.target, BoxTrial.TQ132Q32.target, BoxTrial.VBox134.target, BoxTrial.TQ135Q32.target, BoxTrial.GK140.target, BoxTrial.GK142.target, BoxTrial.GK143.target, BoxTrial.VK146.target, BoxTrial.VK147.target, BoxTrial.VK149.target, BoxTrial.VK150.target, BoxTrial.GK154.target, BoxTrial.GK155.target, BoxTrial.VBox157.target, BoxTrial.TQ158Q32.target, BoxTrial.VK161.target, BoxTrial.VK162.target]
def select (n : ℕ) : Option (Fin 60) := if n < 99 then (if n < 47 then (if n < 32 then (if n < 20 then (if n < 17 then (if n = 15 then some 0 else none) else (if n < 18 then (if n = 17 then some 1 else none) else (if n = 18 then some 2 else none))) else (if n < 23 then (if n < 22 then (if n = 20 then some 3 else none) else (if n = 22 then some 4 else none)) else (if n < 29 then (if n = 23 then some 5 else none) else (if n = 29 then some 6 else none)))) else (if n < 40 then (if n < 37 then (if n < 33 then (if n = 32 then some 7 else none) else (if n = 33 then some 8 else none)) else (if n < 38 then (if n = 37 then some 9 else none) else (if n = 38 then some 10 else none))) else (if n < 44 then (if n < 41 then (if n = 40 then some 11 else none) else (if n = 41 then some 12 else none)) else (if n < 45 then (if n = 44 then some 13 else none) else (if n = 45 then some 14 else none))))) else (if n < 79 then (if n < 59 then (if n < 48 then (if n = 47 then some 15 else none) else (if n < 55 then (if n = 48 then some 16 else none) else (if n = 55 then some 17 else none))) else (if n < 63 then (if n < 62 then (if n = 59 then some 18 else none) else (if n = 62 then some 19 else none)) else (if n < 73 then (if n = 63 then some 20 else none) else (if n = 73 then some 21 else none)))) else (if n < 90 then (if n < 82 then (if n < 81 then (if n = 79 then some 22 else none) else (if n = 81 then some 23 else none)) else (if n < 89 then (if n = 82 then some 24 else none) else (if n = 89 then some 25 else none))) else (if n < 94 then (if n < 92 then (if n = 90 then some 26 else none) else (if n = 92 then some 27 else none)) else (if n < 95 then (if n = 94 then some 28 else none) else (if n = 95 then some 29 else none)))))) else (if n < 134 then (if n < 110 then (if n < 103 then (if n < 100 then (if n = 99 then some 30 else none) else (if n < 102 then (if n = 100 then some 31 else none) else (if n = 102 then some 32 else none))) else (if n < 107 then (if n < 106 then (if n = 103 then some 33 else none) else (if n = 106 then some 34 else none)) else (if n < 109 then (if n = 107 then some 35 else none) else (if n = 109 then some 36 else none)))) else (if n < 126 then (if n < 122 then (if n < 117 then (if n = 110 then some 37 else none) else (if n = 117 then some 38 else none)) else (if n < 125 then (if n = 122 then some 39 else none) else (if n = 125 then some 40 else none))) else (if n < 130 then (if n < 129 then (if n = 126 then some 41 else none) else (if n = 129 then some 42 else none)) else (if n < 132 then (if n = 130 then some 43 else none) else (if n = 132 then some 44 else none))))) else (if n < 149 then (if n < 142 then (if n < 135 then (if n = 134 then some 45 else none) else (if n < 140 then (if n = 135 then some 46 else none) else (if n = 140 then some 47 else none))) else (if n < 146 then (if n < 143 then (if n = 142 then some 48 else none) else (if n = 143 then some 49 else none)) else (if n < 147 then (if n = 146 then some 50 else none) else (if n = 147 then some 51 else none)))) else (if n < 157 then (if n < 154 then (if n < 150 then (if n = 149 then some 52 else none) else (if n = 150 then some 53 else none)) else (if n < 155 then (if n = 154 then some 54 else none) else (if n = 155 then some 55 else none))) else (if n < 161 then (if n < 158 then (if n = 157 then some 56 else none) else (if n = 158 then some 57 else none)) else (if n < 162 then (if n = 161 then some 58 else none) else (if n = 162 then some 59 else none))))))
def rows : List ℕ := [15, 17, 18, 20, 22, 23, 29, 32, 33, 37, 38, 40, 41, 44, 45, 47, 48, 55, 59, 62, 63, 73, 79, 81, 82, 89, 90, 92, 94, 95, 99, 100, 102, 103, 106, 107, 109, 110, 117, 122, 125, 126, 129, 130, 132, 134, 135, 140, 142, 143, 146, 147, 149, 150, 154, 155, 157, 158, 161, 162]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g15
  · exact g17
  · exact g18
  · exact g20
  · exact g22
  · exact g23
  · exact g29
  · exact g32
  · exact g33
  · exact g37
  · exact g38
  · exact g40
  · exact g41
  · exact g44
  · exact g45
  · exact g47
  · exact g48
  · exact g55
  · exact g59
  · exact g62
  · exact g63
  · exact g73
  · exact g79
  · exact g81
  · exact g82
  · exact g89
  · exact g90
  · exact g92
  · exact g94
  · exact g95
  · exact g99
  · exact g100
  · exact g102
  · exact g103
  · exact g106
  · exact g107
  · exact g109
  · exact g110
  · exact g117
  · exact g122
  · exact g125
  · exact g126
  · exact g129
  · exact g130
  · exact g132
  · exact g134
  · exact g135
  · exact g140
  · exact g142
  · exact g143
  · exact g146
  · exact g147
  · exact g149
  · exact g150
  · exact g154
  · exact g155
  · exact g157
  · exact g158
  · exact g161
  · exact g162
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk0
