import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK15239
import PerBoxGainProof.Gains.GK15240
import PerBoxGainProof.Gains.GK15246
import PerBoxGainProof.Gains.GK15247
import PerBoxGainProof.Enclosures.QMBoxes.TQ15219Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15223Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15227Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15230Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15236Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15244Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15252Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15255Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15259Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15262Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15269Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15272Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15275Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15281Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15284Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15287Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15293Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15300Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15303Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15307Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15310Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15316Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15321Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15331Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15335Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15338Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15342Q32
import PerBoxGainProof.Floors.TQAt15218Q32
import PerBoxGainProof.Floors.TQAt15222Q32
import PerBoxGainProof.Floors.TQAt15224Q32
import PerBoxGainProof.Floors.TQAt15228Q32
import PerBoxGainProof.Floors.TQAt15231Q32
import PerBoxGainProof.Floors.TQAt15237Q32
import PerBoxGainProof.Floors.TQAt15243Q32
import PerBoxGainProof.Floors.TQAt15251Q32
import PerBoxGainProof.Floors.TQAt15254Q32
import PerBoxGainProof.Floors.TQAt15258Q32
import PerBoxGainProof.Floors.TQAt15261Q32
import PerBoxGainProof.Floors.TQAt15268Q32
import PerBoxGainProof.Floors.TQAt15271Q32
import PerBoxGainProof.Floors.TQAt15274Q32
import PerBoxGainProof.Floors.TQAt15279Q32
import PerBoxGainProof.Floors.TQAt15282Q32
import PerBoxGainProof.Floors.TQAt15286Q32
import PerBoxGainProof.Floors.TQAt15290Q32
import PerBoxGainProof.Floors.TQAt15299Q32
import PerBoxGainProof.Floors.TQAt15302Q32
import PerBoxGainProof.Floors.TQAt15306Q32
import PerBoxGainProof.Floors.TQAt15309Q32
import PerBoxGainProof.Floors.TQAt15314Q32
import PerBoxGainProof.Floors.TQAt15320Q32
import PerBoxGainProof.Floors.TQAt15323Q32
import PerBoxGainProof.Floors.TQAt15334Q32
import PerBoxGainProof.Floors.TQAt15337Q32
import PerBoxGainProof.Floors.TQAt15340Q32
import PerBoxGainProof.Floors.TQAt15343Q32
namespace BoxTrial.GChunk102
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g15218 : GainClaim 40 BoxTrial.TQ15218Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15218Q32.marginAt (by decide +kernel)
theorem g15219 : GainClaim 40 BoxTrial.TQ15219Q32.target := BoxTrial.TQ15219Q32.gain
theorem g15222 : GainClaim 40 BoxTrial.TQ15222Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15222Q32.marginAt (by decide +kernel)
theorem g15223 : GainClaim 40 BoxTrial.TQ15223Q32.target := BoxTrial.TQ15223Q32.gain
theorem g15224 : GainClaim 40 BoxTrial.TQ15224Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15224Q32.marginAt (by decide +kernel)
theorem g15227 : GainClaim 40 BoxTrial.TQ15227Q32.target := BoxTrial.TQ15227Q32.gain
theorem g15228 : GainClaim 40 BoxTrial.TQ15228Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15228Q32.marginAt (by decide +kernel)
theorem g15230 : GainClaim 40 BoxTrial.TQ15230Q32.target := BoxTrial.TQ15230Q32.gain
theorem g15231 : GainClaim 40 BoxTrial.TQ15231Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15231Q32.marginAt (by decide +kernel)
theorem g15236 : GainClaim 40 BoxTrial.TQ15236Q32.target := BoxTrial.TQ15236Q32.gain
theorem g15237 : GainClaim 40 BoxTrial.TQ15237Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15237Q32.marginAt (by decide +kernel)
theorem g15239 : GainClaim 40 BoxTrial.GK15239.target := BoxTrial.GK15239.gain
theorem g15240 : GainClaim 40 BoxTrial.GK15240.target := BoxTrial.GK15240.gain
theorem g15243 : GainClaim 40 BoxTrial.TQ15243Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15243Q32.marginAt (by decide +kernel)
theorem g15244 : GainClaim 40 BoxTrial.TQ15244Q32.target := BoxTrial.TQ15244Q32.gain
theorem g15246 : GainClaim 40 BoxTrial.GK15246.target := BoxTrial.GK15246.gain
theorem g15247 : GainClaim 40 BoxTrial.GK15247.target := BoxTrial.GK15247.gain
theorem g15251 : GainClaim 40 BoxTrial.TQ15251Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15251Q32.marginAt (by decide +kernel)
theorem g15252 : GainClaim 40 BoxTrial.TQ15252Q32.target := BoxTrial.TQ15252Q32.gain
theorem g15254 : GainClaim 40 BoxTrial.TQ15254Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15254Q32.marginAt (by decide +kernel)
theorem g15255 : GainClaim 40 BoxTrial.TQ15255Q32.target := BoxTrial.TQ15255Q32.gain
theorem g15258 : GainClaim 40 BoxTrial.TQ15258Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15258Q32.marginAt (by decide +kernel)
theorem g15259 : GainClaim 40 BoxTrial.TQ15259Q32.target := BoxTrial.TQ15259Q32.gain
theorem g15261 : GainClaim 40 BoxTrial.TQ15261Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15261Q32.marginAt (by decide +kernel)
theorem g15262 : GainClaim 40 BoxTrial.TQ15262Q32.target := BoxTrial.TQ15262Q32.gain
theorem g15268 : GainClaim 40 BoxTrial.TQ15268Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15268Q32.marginAt (by decide +kernel)
theorem g15269 : GainClaim 40 BoxTrial.TQ15269Q32.target := BoxTrial.TQ15269Q32.gain
theorem g15271 : GainClaim 40 BoxTrial.TQ15271Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15271Q32.marginAt (by decide +kernel)
theorem g15272 : GainClaim 40 BoxTrial.TQ15272Q32.target := BoxTrial.TQ15272Q32.gain
theorem g15274 : GainClaim 40 BoxTrial.TQ15274Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15274Q32.marginAt (by decide +kernel)
theorem g15275 : GainClaim 40 BoxTrial.TQ15275Q32.target := BoxTrial.TQ15275Q32.gain
theorem g15279 : GainClaim 40 BoxTrial.TQ15279Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15279Q32.marginAt (by decide +kernel)
theorem g15281 : GainClaim 40 BoxTrial.TQ15281Q32.target := BoxTrial.TQ15281Q32.gain
theorem g15282 : GainClaim 40 BoxTrial.TQ15282Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15282Q32.marginAt (by decide +kernel)
theorem g15284 : GainClaim 40 BoxTrial.TQ15284Q32.target := BoxTrial.TQ15284Q32.gain
theorem g15286 : GainClaim 40 BoxTrial.TQ15286Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15286Q32.marginAt (by decide +kernel)
theorem g15287 : GainClaim 40 BoxTrial.TQ15287Q32.target := BoxTrial.TQ15287Q32.gain
theorem g15290 : GainClaim 40 BoxTrial.TQ15290Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15290Q32.marginAt (by decide +kernel)
theorem g15293 : GainClaim 40 BoxTrial.TQ15293Q32.target := BoxTrial.TQ15293Q32.gain
theorem g15299 : GainClaim 40 BoxTrial.TQ15299Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15299Q32.marginAt (by decide +kernel)
theorem g15300 : GainClaim 40 BoxTrial.TQ15300Q32.target := BoxTrial.TQ15300Q32.gain
theorem g15302 : GainClaim 40 BoxTrial.TQ15302Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15302Q32.marginAt (by decide +kernel)
theorem g15303 : GainClaim 40 BoxTrial.TQ15303Q32.target := BoxTrial.TQ15303Q32.gain
theorem g15306 : GainClaim 40 BoxTrial.TQ15306Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15306Q32.marginAt (by decide +kernel)
theorem g15307 : GainClaim 40 BoxTrial.TQ15307Q32.target := BoxTrial.TQ15307Q32.gain
theorem g15309 : GainClaim 40 BoxTrial.TQ15309Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15309Q32.marginAt (by decide +kernel)
theorem g15310 : GainClaim 40 BoxTrial.TQ15310Q32.target := BoxTrial.TQ15310Q32.gain
theorem g15314 : GainClaim 40 BoxTrial.TQ15314Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15314Q32.marginAt (by decide +kernel)
theorem g15316 : GainClaim 40 BoxTrial.TQ15316Q32.target := BoxTrial.TQ15316Q32.gain
theorem g15320 : GainClaim 40 BoxTrial.TQ15320Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15320Q32.marginAt (by decide +kernel)
theorem g15321 : GainClaim 40 BoxTrial.TQ15321Q32.target := BoxTrial.TQ15321Q32.gain
theorem g15323 : GainClaim 40 BoxTrial.TQ15323Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15323Q32.marginAt (by decide +kernel)
theorem g15331 : GainClaim 40 BoxTrial.TQ15331Q32.target := BoxTrial.TQ15331Q32.gain
theorem g15334 : GainClaim 40 BoxTrial.TQ15334Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15334Q32.marginAt (by decide +kernel)
theorem g15335 : GainClaim 40 BoxTrial.TQ15335Q32.target := BoxTrial.TQ15335Q32.gain
theorem g15337 : GainClaim 40 BoxTrial.TQ15337Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15337Q32.marginAt (by decide +kernel)
theorem g15338 : GainClaim 40 BoxTrial.TQ15338Q32.target := BoxTrial.TQ15338Q32.gain
theorem g15340 : GainClaim 40 BoxTrial.TQ15340Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15340Q32.marginAt (by decide +kernel)
theorem g15342 : GainClaim 40 BoxTrial.TQ15342Q32.target := BoxTrial.TQ15342Q32.gain
theorem g15343 : GainClaim 40 BoxTrial.TQ15343Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15343Q32.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.TQ15218Q32.target, BoxTrial.TQ15219Q32.target, BoxTrial.TQ15222Q32.target, BoxTrial.TQ15223Q32.target, BoxTrial.TQ15224Q32.target, BoxTrial.TQ15227Q32.target, BoxTrial.TQ15228Q32.target, BoxTrial.TQ15230Q32.target, BoxTrial.TQ15231Q32.target, BoxTrial.TQ15236Q32.target, BoxTrial.TQ15237Q32.target, BoxTrial.GK15239.target, BoxTrial.GK15240.target, BoxTrial.TQ15243Q32.target, BoxTrial.TQ15244Q32.target, BoxTrial.GK15246.target, BoxTrial.GK15247.target, BoxTrial.TQ15251Q32.target, BoxTrial.TQ15252Q32.target, BoxTrial.TQ15254Q32.target, BoxTrial.TQ15255Q32.target, BoxTrial.TQ15258Q32.target, BoxTrial.TQ15259Q32.target, BoxTrial.TQ15261Q32.target, BoxTrial.TQ15262Q32.target, BoxTrial.TQ15268Q32.target, BoxTrial.TQ15269Q32.target, BoxTrial.TQ15271Q32.target, BoxTrial.TQ15272Q32.target, BoxTrial.TQ15274Q32.target, BoxTrial.TQ15275Q32.target, BoxTrial.TQ15279Q32.target, BoxTrial.TQ15281Q32.target, BoxTrial.TQ15282Q32.target, BoxTrial.TQ15284Q32.target, BoxTrial.TQ15286Q32.target, BoxTrial.TQ15287Q32.target, BoxTrial.TQ15290Q32.target, BoxTrial.TQ15293Q32.target, BoxTrial.TQ15299Q32.target, BoxTrial.TQ15300Q32.target, BoxTrial.TQ15302Q32.target, BoxTrial.TQ15303Q32.target, BoxTrial.TQ15306Q32.target, BoxTrial.TQ15307Q32.target, BoxTrial.TQ15309Q32.target, BoxTrial.TQ15310Q32.target, BoxTrial.TQ15314Q32.target, BoxTrial.TQ15316Q32.target, BoxTrial.TQ15320Q32.target, BoxTrial.TQ15321Q32.target, BoxTrial.TQ15323Q32.target, BoxTrial.TQ15331Q32.target, BoxTrial.TQ15334Q32.target, BoxTrial.TQ15335Q32.target, BoxTrial.TQ15337Q32.target, BoxTrial.TQ15338Q32.target, BoxTrial.TQ15340Q32.target, BoxTrial.TQ15342Q32.target, BoxTrial.TQ15343Q32.target]
def select (n : ℕ) : Option (Fin 60) := if n < 15275 then (if n < 15246 then (if n < 15230 then (if n < 15223 then (if n < 15219 then (if n = 15218 then some 0 else none) else (if n < 15222 then (if n = 15219 then some 1 else none) else (if n = 15222 then some 2 else none))) else (if n < 15227 then (if n < 15224 then (if n = 15223 then some 3 else none) else (if n = 15224 then some 4 else none)) else (if n < 15228 then (if n = 15227 then some 5 else none) else (if n = 15228 then some 6 else none)))) else (if n < 15239 then (if n < 15236 then (if n < 15231 then (if n = 15230 then some 7 else none) else (if n = 15231 then some 8 else none)) else (if n < 15237 then (if n = 15236 then some 9 else none) else (if n = 15237 then some 10 else none))) else (if n < 15243 then (if n < 15240 then (if n = 15239 then some 11 else none) else (if n = 15240 then some 12 else none)) else (if n < 15244 then (if n = 15243 then some 13 else none) else (if n = 15244 then some 14 else none))))) else (if n < 15259 then (if n < 15252 then (if n < 15247 then (if n = 15246 then some 15 else none) else (if n < 15251 then (if n = 15247 then some 16 else none) else (if n = 15251 then some 17 else none))) else (if n < 15255 then (if n < 15254 then (if n = 15252 then some 18 else none) else (if n = 15254 then some 19 else none)) else (if n < 15258 then (if n = 15255 then some 20 else none) else (if n = 15258 then some 21 else none)))) else (if n < 15269 then (if n < 15262 then (if n < 15261 then (if n = 15259 then some 22 else none) else (if n = 15261 then some 23 else none)) else (if n < 15268 then (if n = 15262 then some 24 else none) else (if n = 15268 then some 25 else none))) else (if n < 15272 then (if n < 15271 then (if n = 15269 then some 26 else none) else (if n = 15271 then some 27 else none)) else (if n < 15274 then (if n = 15272 then some 28 else none) else (if n = 15274 then some 29 else none)))))) else (if n < 15309 then (if n < 15290 then (if n < 15282 then (if n < 15279 then (if n = 15275 then some 30 else none) else (if n < 15281 then (if n = 15279 then some 31 else none) else (if n = 15281 then some 32 else none))) else (if n < 15286 then (if n < 15284 then (if n = 15282 then some 33 else none) else (if n = 15284 then some 34 else none)) else (if n < 15287 then (if n = 15286 then some 35 else none) else (if n = 15287 then some 36 else none)))) else (if n < 15302 then (if n < 15299 then (if n < 15293 then (if n = 15290 then some 37 else none) else (if n = 15293 then some 38 else none)) else (if n < 15300 then (if n = 15299 then some 39 else none) else (if n = 15300 then some 40 else none))) else (if n < 15306 then (if n < 15303 then (if n = 15302 then some 41 else none) else (if n = 15303 then some 42 else none)) else (if n < 15307 then (if n = 15306 then some 43 else none) else (if n = 15307 then some 44 else none))))) else (if n < 15331 then (if n < 15316 then (if n < 15310 then (if n = 15309 then some 45 else none) else (if n < 15314 then (if n = 15310 then some 46 else none) else (if n = 15314 then some 47 else none))) else (if n < 15321 then (if n < 15320 then (if n = 15316 then some 48 else none) else (if n = 15320 then some 49 else none)) else (if n < 15323 then (if n = 15321 then some 50 else none) else (if n = 15323 then some 51 else none)))) else (if n < 15338 then (if n < 15335 then (if n < 15334 then (if n = 15331 then some 52 else none) else (if n = 15334 then some 53 else none)) else (if n < 15337 then (if n = 15335 then some 54 else none) else (if n = 15337 then some 55 else none))) else (if n < 15342 then (if n < 15340 then (if n = 15338 then some 56 else none) else (if n = 15340 then some 57 else none)) else (if n < 15343 then (if n = 15342 then some 58 else none) else (if n = 15343 then some 59 else none))))))
def rows : List ℕ := [15218, 15219, 15222, 15223, 15224, 15227, 15228, 15230, 15231, 15236, 15237, 15239, 15240, 15243, 15244, 15246, 15247, 15251, 15252, 15254, 15255, 15258, 15259, 15261, 15262, 15268, 15269, 15271, 15272, 15274, 15275, 15279, 15281, 15282, 15284, 15286, 15287, 15290, 15293, 15299, 15300, 15302, 15303, 15306, 15307, 15309, 15310, 15314, 15316, 15320, 15321, 15323, 15331, 15334, 15335, 15337, 15338, 15340, 15342, 15343]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g15218
  · exact g15219
  · exact g15222
  · exact g15223
  · exact g15224
  · exact g15227
  · exact g15228
  · exact g15230
  · exact g15231
  · exact g15236
  · exact g15237
  · exact g15239
  · exact g15240
  · exact g15243
  · exact g15244
  · exact g15246
  · exact g15247
  · exact g15251
  · exact g15252
  · exact g15254
  · exact g15255
  · exact g15258
  · exact g15259
  · exact g15261
  · exact g15262
  · exact g15268
  · exact g15269
  · exact g15271
  · exact g15272
  · exact g15274
  · exact g15275
  · exact g15279
  · exact g15281
  · exact g15282
  · exact g15284
  · exact g15286
  · exact g15287
  · exact g15290
  · exact g15293
  · exact g15299
  · exact g15300
  · exact g15302
  · exact g15303
  · exact g15306
  · exact g15307
  · exact g15309
  · exact g15310
  · exact g15314
  · exact g15316
  · exact g15320
  · exact g15321
  · exact g15323
  · exact g15331
  · exact g15334
  · exact g15335
  · exact g15337
  · exact g15338
  · exact g15340
  · exact g15342
  · exact g15343
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk102
