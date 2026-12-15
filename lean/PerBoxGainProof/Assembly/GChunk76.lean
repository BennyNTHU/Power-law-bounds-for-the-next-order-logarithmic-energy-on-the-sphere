import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK11187
import PerBoxGainProof.Gains.GK11211
import PerBoxGainProof.Gains.GK11254
import PerBoxGainProof.Gains.GK11255
import PerBoxGainProof.Gains.GK11258
import PerBoxGainProof.Gains.GK11259
import PerBoxGainProof.Gains.GK11261
import PerBoxGainProof.Gains.GK11262
import PerBoxGainProof.Gains.GK11298
import PerBoxGainProof.Gains.GK11299
import PerBoxGainProof.Gains.GK11301
import PerBoxGainProof.Gains.GK11302
import PerBoxGainProof.Gains.GK11306
import PerBoxGainProof.Gains.GK11307
import PerBoxGainProof.Gains.GK11309
import PerBoxGainProof.Gains.GK11310
import PerBoxGainProof.Gains.GK11313
import PerBoxGainProof.Gains.GK11314
import PerBoxGainProof.Gains.GK11332
import PerBoxGainProof.Gains.GK11333
import PerBoxGainProof.Gains.GK11336
import PerBoxGainProof.Gains.QKT11183
import PerBoxGainProof.Gains.QKT11205
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11188
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11207
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11219
import PerBoxGainProof.Floors.TAt11184
import PerBoxGainProof.Floors.TAt11195
import PerBoxGainProof.Floors.TAt11204
import PerBoxGainProof.Floors.TAt11208
import PerBoxGainProof.Floors.TAt11214
import PerBoxGainProof.Floors.TAt11220
import PerBoxGainProof.Floors.TAt11222
import PerBoxGainProof.Floors.TAt11226
import PerBoxGainProof.Floors.TQAt11190Q32
import PerBoxGainProof.Floors.TQAt11212Q32
import PerBoxGainProof.Floors.TQAt11215Q32
import PerBoxGainProof.Floors.TQAt11233Q32
import PerBoxGainProof.Floors.TQAt11234Q32
import PerBoxGainProof.Floors.TQAt11236Q32
import PerBoxGainProof.Floors.TQAt11240Q32
import PerBoxGainProof.Floors.TQAt11251Q32
import PerBoxGainProof.Floors.TQAt11252Q32
import PerBoxGainProof.Floors.TQAt11266Q32
import PerBoxGainProof.Floors.TQAt11267Q32
import PerBoxGainProof.Floors.TQAt11270Q32
import PerBoxGainProof.Floors.TQAt11271Q32
import PerBoxGainProof.Floors.TQAt11273Q32
import PerBoxGainProof.Floors.TQAt11274Q32
import PerBoxGainProof.Floors.TQAt11278Q32
import PerBoxGainProof.Floors.TQAt11280Q32
import PerBoxGainProof.Floors.TQAt11281Q32
import PerBoxGainProof.Floors.TQAt11283Q32
import PerBoxGainProof.Floors.TQAt11284Q32
import PerBoxGainProof.Floors.TQAt11288Q32
import PerBoxGainProof.Floors.TQAt11289Q32
import PerBoxGainProof.Floors.TQAt11291Q32
import PerBoxGainProof.Floors.TQAt11292Q32
import PerBoxGainProof.Floors.TQAt11320Q32
import PerBoxGainProof.Floors.TQAt11322Q32
namespace BoxTrial.GChunk76
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g11183 : GainClaim 40 BoxTrial.QKT11183.target := BoxTrial.QKT11183.gain
theorem g11184 : GainClaim 40 BoxTrial.T11184.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11184.marginAt (by decide +kernel)
theorem g11187 : GainClaim 40 BoxTrial.GK11187.target := BoxTrial.GK11187.gain
theorem g11188 : GainClaim 40 BoxTrial.T11188.target := BoxTrial.T11188.gain
theorem g11190 : GainClaim 40 BoxTrial.TQ11190Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11190Q32.marginAt (by decide +kernel)
theorem g11195 : GainClaim 40 BoxTrial.T11195.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11195.marginAt (by decide +kernel)
theorem g11204 : GainClaim 40 BoxTrial.T11204.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11204.marginAt (by decide +kernel)
theorem g11205 : GainClaim 40 BoxTrial.QKT11205.target := BoxTrial.QKT11205.gain
theorem g11207 : GainClaim 40 BoxTrial.T11207.target := BoxTrial.T11207.gain
theorem g11208 : GainClaim 40 BoxTrial.T11208.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11208.marginAt (by decide +kernel)
theorem g11211 : GainClaim 40 BoxTrial.GK11211.target := BoxTrial.GK11211.gain
theorem g11212 : GainClaim 40 BoxTrial.TQ11212Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11212Q32.marginAt (by decide +kernel)
theorem g11214 : GainClaim 40 BoxTrial.T11214.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11214.marginAt (by decide +kernel)
theorem g11215 : GainClaim 40 BoxTrial.TQ11215Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11215Q32.marginAt (by decide +kernel)
theorem g11219 : GainClaim 40 BoxTrial.T11219.target := BoxTrial.T11219.gain
theorem g11220 : GainClaim 40 BoxTrial.T11220.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11220.marginAt (by decide +kernel)
theorem g11222 : GainClaim 40 BoxTrial.T11222.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11222.marginAt (by decide +kernel)
theorem g11226 : GainClaim 40 BoxTrial.T11226.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11226.marginAt (by decide +kernel)
theorem g11233 : GainClaim 40 BoxTrial.TQ11233Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11233Q32.marginAt (by decide +kernel)
theorem g11234 : GainClaim 40 BoxTrial.TQ11234Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11234Q32.marginAt (by decide +kernel)
theorem g11236 : GainClaim 40 BoxTrial.TQ11236Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11236Q32.marginAt (by decide +kernel)
theorem g11240 : GainClaim 40 BoxTrial.TQ11240Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11240Q32.marginAt (by decide +kernel)
theorem g11251 : GainClaim 40 BoxTrial.TQ11251Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11251Q32.marginAt (by decide +kernel)
theorem g11252 : GainClaim 40 BoxTrial.TQ11252Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11252Q32.marginAt (by decide +kernel)
theorem g11254 : GainClaim 40 BoxTrial.GK11254.target := BoxTrial.GK11254.gain
theorem g11255 : GainClaim 40 BoxTrial.GK11255.target := BoxTrial.GK11255.gain
theorem g11258 : GainClaim 40 BoxTrial.GK11258.target := BoxTrial.GK11258.gain
theorem g11259 : GainClaim 40 BoxTrial.GK11259.target := BoxTrial.GK11259.gain
theorem g11261 : GainClaim 40 BoxTrial.GK11261.target := BoxTrial.GK11261.gain
theorem g11262 : GainClaim 40 BoxTrial.GK11262.target := BoxTrial.GK11262.gain
theorem g11266 : GainClaim 40 BoxTrial.TQ11266Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11266Q32.marginAt (by decide +kernel)
theorem g11267 : GainClaim 40 BoxTrial.TQ11267Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11267Q32.marginAt (by decide +kernel)
theorem g11270 : GainClaim 40 BoxTrial.TQ11270Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11270Q32.marginAt (by decide +kernel)
theorem g11271 : GainClaim 40 BoxTrial.TQ11271Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11271Q32.marginAt (by decide +kernel)
theorem g11273 : GainClaim 40 BoxTrial.TQ11273Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11273Q32.marginAt (by decide +kernel)
theorem g11274 : GainClaim 40 BoxTrial.TQ11274Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11274Q32.marginAt (by decide +kernel)
theorem g11278 : GainClaim 40 BoxTrial.TQ11278Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11278Q32.marginAt (by decide +kernel)
theorem g11280 : GainClaim 40 BoxTrial.TQ11280Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11280Q32.marginAt (by decide +kernel)
theorem g11281 : GainClaim 40 BoxTrial.TQ11281Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11281Q32.marginAt (by decide +kernel)
theorem g11283 : GainClaim 40 BoxTrial.TQ11283Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11283Q32.marginAt (by decide +kernel)
theorem g11284 : GainClaim 40 BoxTrial.TQ11284Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11284Q32.marginAt (by decide +kernel)
theorem g11288 : GainClaim 40 BoxTrial.TQ11288Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11288Q32.marginAt (by decide +kernel)
theorem g11289 : GainClaim 40 BoxTrial.TQ11289Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11289Q32.marginAt (by decide +kernel)
theorem g11291 : GainClaim 40 BoxTrial.TQ11291Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11291Q32.marginAt (by decide +kernel)
theorem g11292 : GainClaim 40 BoxTrial.TQ11292Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11292Q32.marginAt (by decide +kernel)
theorem g11298 : GainClaim 40 BoxTrial.GK11298.target := BoxTrial.GK11298.gain
theorem g11299 : GainClaim 40 BoxTrial.GK11299.target := BoxTrial.GK11299.gain
theorem g11301 : GainClaim 40 BoxTrial.GK11301.target := BoxTrial.GK11301.gain
theorem g11302 : GainClaim 40 BoxTrial.GK11302.target := BoxTrial.GK11302.gain
theorem g11306 : GainClaim 40 BoxTrial.GK11306.target := BoxTrial.GK11306.gain
theorem g11307 : GainClaim 40 BoxTrial.GK11307.target := BoxTrial.GK11307.gain
theorem g11309 : GainClaim 40 BoxTrial.GK11309.target := BoxTrial.GK11309.gain
theorem g11310 : GainClaim 40 BoxTrial.GK11310.target := BoxTrial.GK11310.gain
theorem g11313 : GainClaim 40 BoxTrial.GK11313.target := BoxTrial.GK11313.gain
theorem g11314 : GainClaim 40 BoxTrial.GK11314.target := BoxTrial.GK11314.gain
theorem g11320 : GainClaim 40 BoxTrial.TQ11320Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11320Q32.marginAt (by decide +kernel)
theorem g11322 : GainClaim 40 BoxTrial.TQ11322Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt11322Q32.marginAt (by decide +kernel)
theorem g11332 : GainClaim 40 BoxTrial.GK11332.target := BoxTrial.GK11332.gain
theorem g11333 : GainClaim 40 BoxTrial.GK11333.target := BoxTrial.GK11333.gain
theorem g11336 : GainClaim 40 BoxTrial.GK11336.target := BoxTrial.GK11336.gain
def boxes : Fin 60 → Box := ![BoxTrial.QKT11183.target, BoxTrial.T11184.target, BoxTrial.GK11187.target, BoxTrial.T11188.target, BoxTrial.TQ11190Q32.target, BoxTrial.T11195.target, BoxTrial.T11204.target, BoxTrial.QKT11205.target, BoxTrial.T11207.target, BoxTrial.T11208.target, BoxTrial.GK11211.target, BoxTrial.TQ11212Q32.target, BoxTrial.T11214.target, BoxTrial.TQ11215Q32.target, BoxTrial.T11219.target, BoxTrial.T11220.target, BoxTrial.T11222.target, BoxTrial.T11226.target, BoxTrial.TQ11233Q32.target, BoxTrial.TQ11234Q32.target, BoxTrial.TQ11236Q32.target, BoxTrial.TQ11240Q32.target, BoxTrial.TQ11251Q32.target, BoxTrial.TQ11252Q32.target, BoxTrial.GK11254.target, BoxTrial.GK11255.target, BoxTrial.GK11258.target, BoxTrial.GK11259.target, BoxTrial.GK11261.target, BoxTrial.GK11262.target, BoxTrial.TQ11266Q32.target, BoxTrial.TQ11267Q32.target, BoxTrial.TQ11270Q32.target, BoxTrial.TQ11271Q32.target, BoxTrial.TQ11273Q32.target, BoxTrial.TQ11274Q32.target, BoxTrial.TQ11278Q32.target, BoxTrial.TQ11280Q32.target, BoxTrial.TQ11281Q32.target, BoxTrial.TQ11283Q32.target, BoxTrial.TQ11284Q32.target, BoxTrial.TQ11288Q32.target, BoxTrial.TQ11289Q32.target, BoxTrial.TQ11291Q32.target, BoxTrial.TQ11292Q32.target, BoxTrial.GK11298.target, BoxTrial.GK11299.target, BoxTrial.GK11301.target, BoxTrial.GK11302.target, BoxTrial.GK11306.target, BoxTrial.GK11307.target, BoxTrial.GK11309.target, BoxTrial.GK11310.target, BoxTrial.GK11313.target, BoxTrial.GK11314.target, BoxTrial.TQ11320Q32.target, BoxTrial.TQ11322Q32.target, BoxTrial.GK11332.target, BoxTrial.GK11333.target, BoxTrial.GK11336.target]
def select (n : ℕ) : Option (Fin 60) := if n < 11266 then (if n < 11220 then (if n < 11205 then (if n < 11188 then (if n < 11184 then (if n = 11183 then some 0 else none) else (if n < 11187 then (if n = 11184 then some 1 else none) else (if n = 11187 then some 2 else none))) else (if n < 11195 then (if n < 11190 then (if n = 11188 then some 3 else none) else (if n = 11190 then some 4 else none)) else (if n < 11204 then (if n = 11195 then some 5 else none) else (if n = 11204 then some 6 else none)))) else (if n < 11212 then (if n < 11208 then (if n < 11207 then (if n = 11205 then some 7 else none) else (if n = 11207 then some 8 else none)) else (if n < 11211 then (if n = 11208 then some 9 else none) else (if n = 11211 then some 10 else none))) else (if n < 11215 then (if n < 11214 then (if n = 11212 then some 11 else none) else (if n = 11214 then some 12 else none)) else (if n < 11219 then (if n = 11215 then some 13 else none) else (if n = 11219 then some 14 else none))))) else (if n < 11251 then (if n < 11233 then (if n < 11222 then (if n = 11220 then some 15 else none) else (if n < 11226 then (if n = 11222 then some 16 else none) else (if n = 11226 then some 17 else none))) else (if n < 11236 then (if n < 11234 then (if n = 11233 then some 18 else none) else (if n = 11234 then some 19 else none)) else (if n < 11240 then (if n = 11236 then some 20 else none) else (if n = 11240 then some 21 else none)))) else (if n < 11258 then (if n < 11254 then (if n < 11252 then (if n = 11251 then some 22 else none) else (if n = 11252 then some 23 else none)) else (if n < 11255 then (if n = 11254 then some 24 else none) else (if n = 11255 then some 25 else none))) else (if n < 11261 then (if n < 11259 then (if n = 11258 then some 26 else none) else (if n = 11259 then some 27 else none)) else (if n < 11262 then (if n = 11261 then some 28 else none) else (if n = 11262 then some 29 else none)))))) else (if n < 11298 then (if n < 11280 then (if n < 11271 then (if n < 11267 then (if n = 11266 then some 30 else none) else (if n < 11270 then (if n = 11267 then some 31 else none) else (if n = 11270 then some 32 else none))) else (if n < 11274 then (if n < 11273 then (if n = 11271 then some 33 else none) else (if n = 11273 then some 34 else none)) else (if n < 11278 then (if n = 11274 then some 35 else none) else (if n = 11278 then some 36 else none)))) else (if n < 11288 then (if n < 11283 then (if n < 11281 then (if n = 11280 then some 37 else none) else (if n = 11281 then some 38 else none)) else (if n < 11284 then (if n = 11283 then some 39 else none) else (if n = 11284 then some 40 else none))) else (if n < 11291 then (if n < 11289 then (if n = 11288 then some 41 else none) else (if n = 11289 then some 42 else none)) else (if n < 11292 then (if n = 11291 then some 43 else none) else (if n = 11292 then some 44 else none))))) else (if n < 11310 then (if n < 11302 then (if n < 11299 then (if n = 11298 then some 45 else none) else (if n < 11301 then (if n = 11299 then some 46 else none) else (if n = 11301 then some 47 else none))) else (if n < 11307 then (if n < 11306 then (if n = 11302 then some 48 else none) else (if n = 11306 then some 49 else none)) else (if n < 11309 then (if n = 11307 then some 50 else none) else (if n = 11309 then some 51 else none)))) else (if n < 11322 then (if n < 11314 then (if n < 11313 then (if n = 11310 then some 52 else none) else (if n = 11313 then some 53 else none)) else (if n < 11320 then (if n = 11314 then some 54 else none) else (if n = 11320 then some 55 else none))) else (if n < 11333 then (if n < 11332 then (if n = 11322 then some 56 else none) else (if n = 11332 then some 57 else none)) else (if n < 11336 then (if n = 11333 then some 58 else none) else (if n = 11336 then some 59 else none))))))
def rows : List ℕ := [11183, 11184, 11187, 11188, 11190, 11195, 11204, 11205, 11207, 11208, 11211, 11212, 11214, 11215, 11219, 11220, 11222, 11226, 11233, 11234, 11236, 11240, 11251, 11252, 11254, 11255, 11258, 11259, 11261, 11262, 11266, 11267, 11270, 11271, 11273, 11274, 11278, 11280, 11281, 11283, 11284, 11288, 11289, 11291, 11292, 11298, 11299, 11301, 11302, 11306, 11307, 11309, 11310, 11313, 11314, 11320, 11322, 11332, 11333, 11336]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g11183
  · exact g11184
  · exact g11187
  · exact g11188
  · exact g11190
  · exact g11195
  · exact g11204
  · exact g11205
  · exact g11207
  · exact g11208
  · exact g11211
  · exact g11212
  · exact g11214
  · exact g11215
  · exact g11219
  · exact g11220
  · exact g11222
  · exact g11226
  · exact g11233
  · exact g11234
  · exact g11236
  · exact g11240
  · exact g11251
  · exact g11252
  · exact g11254
  · exact g11255
  · exact g11258
  · exact g11259
  · exact g11261
  · exact g11262
  · exact g11266
  · exact g11267
  · exact g11270
  · exact g11271
  · exact g11273
  · exact g11274
  · exact g11278
  · exact g11280
  · exact g11281
  · exact g11283
  · exact g11284
  · exact g11288
  · exact g11289
  · exact g11291
  · exact g11292
  · exact g11298
  · exact g11299
  · exact g11301
  · exact g11302
  · exact g11306
  · exact g11307
  · exact g11309
  · exact g11310
  · exact g11313
  · exact g11314
  · exact g11320
  · exact g11322
  · exact g11332
  · exact g11333
  · exact g11336
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk76
