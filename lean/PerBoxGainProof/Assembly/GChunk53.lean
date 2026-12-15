import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK8042
import PerBoxGainProof.Gains.GK8086
import PerBoxGainProof.Gains.GK8087
import PerBoxGainProof.Gains.GK8090
import PerBoxGainProof.Gains.GK8096
import PerBoxGainProof.Gains.GK8097
import PerBoxGainProof.Gains.GK8134
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8058
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8069
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8076
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8089
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8108
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8120
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8127
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8153
import PerBoxGainProof.Enclosures.TaylorBoxes.R08.T8162
import PerBoxGainProof.Floors.TAt8026
import PerBoxGainProof.Floors.TAt8027
import PerBoxGainProof.Floors.TAt8029
import PerBoxGainProof.Floors.TAt8031
import PerBoxGainProof.Floors.TAt8032
import PerBoxGainProof.Floors.TAt8038
import PerBoxGainProof.Floors.TAt8045
import PerBoxGainProof.Floors.TAt8046
import PerBoxGainProof.Floors.TAt8050
import PerBoxGainProof.Floors.TAt8051
import PerBoxGainProof.Floors.TAt8053
import PerBoxGainProof.Floors.TAt8054
import PerBoxGainProof.Floors.TAt8057
import PerBoxGainProof.Floors.TAt8060
import PerBoxGainProof.Floors.TAt8066
import PerBoxGainProof.Floors.TAt8067
import PerBoxGainProof.Floors.TAt8070
import PerBoxGainProof.Floors.TAt8073
import PerBoxGainProof.Floors.TAt8075
import PerBoxGainProof.Floors.TAt8078
import PerBoxGainProof.Floors.TAt8080
import PerBoxGainProof.Floors.TAt8081
import PerBoxGainProof.Floors.TAt8101
import PerBoxGainProof.Floors.TAt8102
import PerBoxGainProof.Floors.TAt8104
import PerBoxGainProof.Floors.TAt8109
import PerBoxGainProof.Floors.TAt8111
import PerBoxGainProof.Floors.TAt8119
import PerBoxGainProof.Floors.TAt8122
import PerBoxGainProof.Floors.TAt8123
import PerBoxGainProof.Floors.TAt8126
import PerBoxGainProof.Floors.TAt8129
import PerBoxGainProof.Floors.TAt8142
import PerBoxGainProof.Floors.TAt8152
import PerBoxGainProof.Floors.TAt8155
import PerBoxGainProof.Floors.TAt8159
import PerBoxGainProof.Floors.TAt8160
import PerBoxGainProof.Floors.VAt_c058
import PerBoxGainProof.Floors.VBoxAt8176
namespace BoxTrial.GChunk53
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g8026 : GainClaim 40 BoxTrial.T8026.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8026.marginAt (by decide +kernel)
theorem g8027 : GainClaim 40 BoxTrial.T8027.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8027.marginAt (by decide +kernel)
theorem g8029 : GainClaim 40 BoxTrial.T8029.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8029.marginAt (by decide +kernel)
theorem g8031 : GainClaim 40 BoxTrial.T8031.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8031.marginAt (by decide +kernel)
theorem g8032 : GainClaim 40 BoxTrial.T8032.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8032.marginAt (by decide +kernel)
theorem g8038 : GainClaim 40 BoxTrial.T8038.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8038.marginAt (by decide +kernel)
theorem g8042 : GainClaim 40 BoxTrial.GK8042.target := BoxTrial.GK8042.gain
theorem g8045 : GainClaim 40 BoxTrial.T8045.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8045.marginAt (by decide +kernel)
theorem g8046 : GainClaim 40 BoxTrial.T8046.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8046.marginAt (by decide +kernel)
theorem g8050 : GainClaim 40 BoxTrial.T8050.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8050.marginAt (by decide +kernel)
theorem g8051 : GainClaim 40 BoxTrial.T8051.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8051.marginAt (by decide +kernel)
theorem g8053 : GainClaim 40 BoxTrial.T8053.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8053.marginAt (by decide +kernel)
theorem g8054 : GainClaim 40 BoxTrial.T8054.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8054.marginAt (by decide +kernel)
theorem g8057 : GainClaim 40 BoxTrial.T8057.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8057.marginAt (by decide +kernel)
theorem g8058 : GainClaim 40 BoxTrial.T8058.target := BoxTrial.T8058.gain
theorem g8060 : GainClaim 40 BoxTrial.T8060.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8060.marginAt (by decide +kernel)
theorem g8066 : GainClaim 40 BoxTrial.T8066.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8066.marginAt (by decide +kernel)
theorem g8067 : GainClaim 40 BoxTrial.T8067.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8067.marginAt (by decide +kernel)
theorem g8069 : GainClaim 40 BoxTrial.T8069.target := BoxTrial.T8069.gain
theorem g8070 : GainClaim 40 BoxTrial.T8070.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8070.marginAt (by decide +kernel)
theorem g8073 : GainClaim 40 BoxTrial.T8073.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8073.marginAt (by decide +kernel)
theorem g8075 : GainClaim 40 BoxTrial.T8075.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8075.marginAt (by decide +kernel)
theorem g8076 : GainClaim 40 BoxTrial.T8076.target := BoxTrial.T8076.gain
theorem g8078 : GainClaim 40 BoxTrial.T8078.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8078.marginAt (by decide +kernel)
theorem g8080 : GainClaim 40 BoxTrial.T8080.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8080.marginAt (by decide +kernel)
theorem g8081 : GainClaim 40 BoxTrial.T8081.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8081.marginAt (by decide +kernel)
theorem g8086 : GainClaim 40 BoxTrial.GK8086.target := BoxTrial.GK8086.gain
theorem g8087 : GainClaim 40 BoxTrial.GK8087.target := BoxTrial.GK8087.gain
theorem g8089 : GainClaim 40 BoxTrial.T8089.target := BoxTrial.T8089.gain
theorem g8090 : GainClaim 40 BoxTrial.GK8090.target := BoxTrial.GK8090.gain
theorem g8093 : GainClaim 40 BoxTrial.VBox8093.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c058.marginAt_8093 (by decide +kernel)
theorem g8094 : GainClaim 40 BoxTrial.VBox8094.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c058.marginAt_8094 (by decide +kernel)
theorem g8096 : GainClaim 40 BoxTrial.GK8096.target := BoxTrial.GK8096.gain
theorem g8097 : GainClaim 40 BoxTrial.GK8097.target := BoxTrial.GK8097.gain
theorem g8101 : GainClaim 40 BoxTrial.T8101.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8101.marginAt (by decide +kernel)
theorem g8102 : GainClaim 40 BoxTrial.T8102.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8102.marginAt (by decide +kernel)
theorem g8104 : GainClaim 40 BoxTrial.T8104.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8104.marginAt (by decide +kernel)
theorem g8108 : GainClaim 40 BoxTrial.T8108.target := BoxTrial.T8108.gain
theorem g8109 : GainClaim 40 BoxTrial.T8109.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8109.marginAt (by decide +kernel)
theorem g8111 : GainClaim 40 BoxTrial.T8111.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8111.marginAt (by decide +kernel)
theorem g8119 : GainClaim 40 BoxTrial.T8119.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8119.marginAt (by decide +kernel)
theorem g8120 : GainClaim 40 BoxTrial.T8120.target := BoxTrial.T8120.gain
theorem g8122 : GainClaim 40 BoxTrial.T8122.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8122.marginAt (by decide +kernel)
theorem g8123 : GainClaim 40 BoxTrial.T8123.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8123.marginAt (by decide +kernel)
theorem g8126 : GainClaim 40 BoxTrial.T8126.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8126.marginAt (by decide +kernel)
theorem g8127 : GainClaim 40 BoxTrial.T8127.target := BoxTrial.T8127.gain
theorem g8129 : GainClaim 40 BoxTrial.T8129.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8129.marginAt (by decide +kernel)
theorem g8134 : GainClaim 40 BoxTrial.GK8134.target := BoxTrial.GK8134.gain
theorem g8142 : GainClaim 40 BoxTrial.T8142.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8142.marginAt (by decide +kernel)
theorem g8152 : GainClaim 40 BoxTrial.T8152.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8152.marginAt (by decide +kernel)
theorem g8153 : GainClaim 40 BoxTrial.T8153.target := BoxTrial.T8153.gain
theorem g8155 : GainClaim 40 BoxTrial.T8155.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8155.marginAt (by decide +kernel)
theorem g8159 : GainClaim 40 BoxTrial.T8159.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8159.marginAt (by decide +kernel)
theorem g8160 : GainClaim 40 BoxTrial.T8160.target := gainClaim_of_at (by norm_num) BoxTrial.TAt8160.marginAt (by decide +kernel)
theorem g8162 : GainClaim 40 BoxTrial.T8162.target := BoxTrial.T8162.gain
theorem g8173 : GainClaim 40 BoxTrial.VBox8173.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c058.marginAt_8173 (by decide +kernel)
theorem g8174 : GainClaim 40 BoxTrial.VBox8174.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c058.marginAt_8174 (by decide +kernel)
theorem g8176 : GainClaim 40 BoxTrial.VBoxAt8176.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt8176.marginAt (by decide +kernel)
theorem g8177 : GainClaim 40 BoxTrial.VBox8177.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c058.marginAt_8177 (by decide +kernel)
theorem g8180 : GainClaim 40 BoxTrial.VBox8180.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c058.marginAt_8180 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.T8026.target, BoxTrial.T8027.target, BoxTrial.T8029.target, BoxTrial.T8031.target, BoxTrial.T8032.target, BoxTrial.T8038.target, BoxTrial.GK8042.target, BoxTrial.T8045.target, BoxTrial.T8046.target, BoxTrial.T8050.target, BoxTrial.T8051.target, BoxTrial.T8053.target, BoxTrial.T8054.target, BoxTrial.T8057.target, BoxTrial.T8058.target, BoxTrial.T8060.target, BoxTrial.T8066.target, BoxTrial.T8067.target, BoxTrial.T8069.target, BoxTrial.T8070.target, BoxTrial.T8073.target, BoxTrial.T8075.target, BoxTrial.T8076.target, BoxTrial.T8078.target, BoxTrial.T8080.target, BoxTrial.T8081.target, BoxTrial.GK8086.target, BoxTrial.GK8087.target, BoxTrial.T8089.target, BoxTrial.GK8090.target, BoxTrial.VBox8093.target, BoxTrial.VBox8094.target, BoxTrial.GK8096.target, BoxTrial.GK8097.target, BoxTrial.T8101.target, BoxTrial.T8102.target, BoxTrial.T8104.target, BoxTrial.T8108.target, BoxTrial.T8109.target, BoxTrial.T8111.target, BoxTrial.T8119.target, BoxTrial.T8120.target, BoxTrial.T8122.target, BoxTrial.T8123.target, BoxTrial.T8126.target, BoxTrial.T8127.target, BoxTrial.T8129.target, BoxTrial.GK8134.target, BoxTrial.T8142.target, BoxTrial.T8152.target, BoxTrial.T8153.target, BoxTrial.T8155.target, BoxTrial.T8159.target, BoxTrial.T8160.target, BoxTrial.T8162.target, BoxTrial.VBox8173.target, BoxTrial.VBox8174.target, BoxTrial.VBoxAt8176.target, BoxTrial.VBox8177.target, BoxTrial.VBox8180.target]
def select (n : ℕ) : Option (Fin 60) := if n < 8093 then (if n < 8060 then (if n < 8045 then (if n < 8031 then (if n < 8027 then (if n = 8026 then some 0 else none) else (if n < 8029 then (if n = 8027 then some 1 else none) else (if n = 8029 then some 2 else none))) else (if n < 8038 then (if n < 8032 then (if n = 8031 then some 3 else none) else (if n = 8032 then some 4 else none)) else (if n < 8042 then (if n = 8038 then some 5 else none) else (if n = 8042 then some 6 else none)))) else (if n < 8053 then (if n < 8050 then (if n < 8046 then (if n = 8045 then some 7 else none) else (if n = 8046 then some 8 else none)) else (if n < 8051 then (if n = 8050 then some 9 else none) else (if n = 8051 then some 10 else none))) else (if n < 8057 then (if n < 8054 then (if n = 8053 then some 11 else none) else (if n = 8054 then some 12 else none)) else (if n < 8058 then (if n = 8057 then some 13 else none) else (if n = 8058 then some 14 else none))))) else (if n < 8076 then (if n < 8069 then (if n < 8066 then (if n = 8060 then some 15 else none) else (if n < 8067 then (if n = 8066 then some 16 else none) else (if n = 8067 then some 17 else none))) else (if n < 8073 then (if n < 8070 then (if n = 8069 then some 18 else none) else (if n = 8070 then some 19 else none)) else (if n < 8075 then (if n = 8073 then some 20 else none) else (if n = 8075 then some 21 else none)))) else (if n < 8086 then (if n < 8080 then (if n < 8078 then (if n = 8076 then some 22 else none) else (if n = 8078 then some 23 else none)) else (if n < 8081 then (if n = 8080 then some 24 else none) else (if n = 8081 then some 25 else none))) else (if n < 8089 then (if n < 8087 then (if n = 8086 then some 26 else none) else (if n = 8087 then some 27 else none)) else (if n < 8090 then (if n = 8089 then some 28 else none) else (if n = 8090 then some 29 else none)))))) else (if n < 8127 then (if n < 8108 then (if n < 8097 then (if n < 8094 then (if n = 8093 then some 30 else none) else (if n < 8096 then (if n = 8094 then some 31 else none) else (if n = 8096 then some 32 else none))) else (if n < 8102 then (if n < 8101 then (if n = 8097 then some 33 else none) else (if n = 8101 then some 34 else none)) else (if n < 8104 then (if n = 8102 then some 35 else none) else (if n = 8104 then some 36 else none)))) else (if n < 8120 then (if n < 8111 then (if n < 8109 then (if n = 8108 then some 37 else none) else (if n = 8109 then some 38 else none)) else (if n < 8119 then (if n = 8111 then some 39 else none) else (if n = 8119 then some 40 else none))) else (if n < 8123 then (if n < 8122 then (if n = 8120 then some 41 else none) else (if n = 8122 then some 42 else none)) else (if n < 8126 then (if n = 8123 then some 43 else none) else (if n = 8126 then some 44 else none))))) else (if n < 8159 then (if n < 8142 then (if n < 8129 then (if n = 8127 then some 45 else none) else (if n < 8134 then (if n = 8129 then some 46 else none) else (if n = 8134 then some 47 else none))) else (if n < 8153 then (if n < 8152 then (if n = 8142 then some 48 else none) else (if n = 8152 then some 49 else none)) else (if n < 8155 then (if n = 8153 then some 50 else none) else (if n = 8155 then some 51 else none)))) else (if n < 8174 then (if n < 8162 then (if n < 8160 then (if n = 8159 then some 52 else none) else (if n = 8160 then some 53 else none)) else (if n < 8173 then (if n = 8162 then some 54 else none) else (if n = 8173 then some 55 else none))) else (if n < 8177 then (if n < 8176 then (if n = 8174 then some 56 else none) else (if n = 8176 then some 57 else none)) else (if n < 8180 then (if n = 8177 then some 58 else none) else (if n = 8180 then some 59 else none))))))
def rows : List ℕ := [8026, 8027, 8029, 8031, 8032, 8038, 8042, 8045, 8046, 8050, 8051, 8053, 8054, 8057, 8058, 8060, 8066, 8067, 8069, 8070, 8073, 8075, 8076, 8078, 8080, 8081, 8086, 8087, 8089, 8090, 8093, 8094, 8096, 8097, 8101, 8102, 8104, 8108, 8109, 8111, 8119, 8120, 8122, 8123, 8126, 8127, 8129, 8134, 8142, 8152, 8153, 8155, 8159, 8160, 8162, 8173, 8174, 8176, 8177, 8180]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g8026
  · exact g8027
  · exact g8029
  · exact g8031
  · exact g8032
  · exact g8038
  · exact g8042
  · exact g8045
  · exact g8046
  · exact g8050
  · exact g8051
  · exact g8053
  · exact g8054
  · exact g8057
  · exact g8058
  · exact g8060
  · exact g8066
  · exact g8067
  · exact g8069
  · exact g8070
  · exact g8073
  · exact g8075
  · exact g8076
  · exact g8078
  · exact g8080
  · exact g8081
  · exact g8086
  · exact g8087
  · exact g8089
  · exact g8090
  · exact g8093
  · exact g8094
  · exact g8096
  · exact g8097
  · exact g8101
  · exact g8102
  · exact g8104
  · exact g8108
  · exact g8109
  · exact g8111
  · exact g8119
  · exact g8120
  · exact g8122
  · exact g8123
  · exact g8126
  · exact g8127
  · exact g8129
  · exact g8134
  · exact g8142
  · exact g8152
  · exact g8153
  · exact g8155
  · exact g8159
  · exact g8160
  · exact g8162
  · exact g8173
  · exact g8174
  · exact g8176
  · exact g8177
  · exact g8180
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk53
