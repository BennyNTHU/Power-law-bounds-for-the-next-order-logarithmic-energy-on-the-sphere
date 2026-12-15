import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK15399
import PerBoxGainProof.Gains.GK15449
import PerBoxGainProof.Gains.GK15450
import PerBoxGainProof.Gains.GK15461
import PerBoxGainProof.Gains.QKTQ15400Q32
import PerBoxGainProof.Gains.QKTQ15406Q32
import PerBoxGainProof.Gains.QKTQ15407Q32
import PerBoxGainProof.Gains.QKTQ15446Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15346Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15349Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15353Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15358Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15361Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15364Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15369Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15372Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15380Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15383Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15387Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15390Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15396Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15403Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15411Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15414Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15418Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15421Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15427Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15428Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15431Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15434Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15437Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15438Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15444Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15455Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15457Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15467Q32
import PerBoxGainProof.Floors.TQAt15348Q32
import PerBoxGainProof.Floors.TQAt15351Q32
import PerBoxGainProof.Floors.TQAt15354Q32
import PerBoxGainProof.Floors.TQAt15360Q32
import PerBoxGainProof.Floors.TQAt15363Q32
import PerBoxGainProof.Floors.TQAt15367Q32
import PerBoxGainProof.Floors.TQAt15370Q32
import PerBoxGainProof.Floors.TQAt15373Q32
import PerBoxGainProof.Floors.TQAt15381Q32
import PerBoxGainProof.Floors.TQAt15384Q32
import PerBoxGainProof.Floors.TQAt15388Q32
import PerBoxGainProof.Floors.TQAt15391Q32
import PerBoxGainProof.Floors.TQAt15397Q32
import PerBoxGainProof.Floors.TQAt15404Q32
import PerBoxGainProof.Floors.TQAt15412Q32
import PerBoxGainProof.Floors.TQAt15415Q32
import PerBoxGainProof.Floors.TQAt15419Q32
import PerBoxGainProof.Floors.TQAt15422Q32
import PerBoxGainProof.Floors.TQAt15430Q32
import PerBoxGainProof.Floors.TQAt15435Q32
import PerBoxGainProof.Floors.TQAt15443Q32
import PerBoxGainProof.Floors.TQAt15447Q32
import PerBoxGainProof.Floors.TQAt15454Q32
import PerBoxGainProof.Floors.TQAt15460Q32
namespace BoxTrial.GChunk103
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g15346 : GainClaim 40 BoxTrial.TQ15346Q32.target := BoxTrial.TQ15346Q32.gain
theorem g15348 : GainClaim 40 BoxTrial.TQ15348Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15348Q32.marginAt (by decide +kernel)
theorem g15349 : GainClaim 40 BoxTrial.TQ15349Q32.target := BoxTrial.TQ15349Q32.gain
theorem g15351 : GainClaim 40 BoxTrial.TQ15351Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15351Q32.marginAt (by decide +kernel)
theorem g15353 : GainClaim 40 BoxTrial.TQ15353Q32.target := BoxTrial.TQ15353Q32.gain
theorem g15354 : GainClaim 40 BoxTrial.TQ15354Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15354Q32.marginAt (by decide +kernel)
theorem g15358 : GainClaim 40 BoxTrial.TQ15358Q32.target := BoxTrial.TQ15358Q32.gain
theorem g15360 : GainClaim 40 BoxTrial.TQ15360Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15360Q32.marginAt (by decide +kernel)
theorem g15361 : GainClaim 40 BoxTrial.TQ15361Q32.target := BoxTrial.TQ15361Q32.gain
theorem g15363 : GainClaim 40 BoxTrial.TQ15363Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15363Q32.marginAt (by decide +kernel)
theorem g15364 : GainClaim 40 BoxTrial.TQ15364Q32.target := BoxTrial.TQ15364Q32.gain
theorem g15367 : GainClaim 40 BoxTrial.TQ15367Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15367Q32.marginAt (by decide +kernel)
theorem g15369 : GainClaim 40 BoxTrial.TQ15369Q32.target := BoxTrial.TQ15369Q32.gain
theorem g15370 : GainClaim 40 BoxTrial.TQ15370Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15370Q32.marginAt (by decide +kernel)
theorem g15372 : GainClaim 40 BoxTrial.TQ15372Q32.target := BoxTrial.TQ15372Q32.gain
theorem g15373 : GainClaim 40 BoxTrial.TQ15373Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15373Q32.marginAt (by decide +kernel)
theorem g15380 : GainClaim 40 BoxTrial.TQ15380Q32.target := BoxTrial.TQ15380Q32.gain
theorem g15381 : GainClaim 40 BoxTrial.TQ15381Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15381Q32.marginAt (by decide +kernel)
theorem g15383 : GainClaim 40 BoxTrial.TQ15383Q32.target := BoxTrial.TQ15383Q32.gain
theorem g15384 : GainClaim 40 BoxTrial.TQ15384Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15384Q32.marginAt (by decide +kernel)
theorem g15387 : GainClaim 40 BoxTrial.TQ15387Q32.target := BoxTrial.TQ15387Q32.gain
theorem g15388 : GainClaim 40 BoxTrial.TQ15388Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15388Q32.marginAt (by decide +kernel)
theorem g15390 : GainClaim 40 BoxTrial.TQ15390Q32.target := BoxTrial.TQ15390Q32.gain
theorem g15391 : GainClaim 40 BoxTrial.TQ15391Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15391Q32.marginAt (by decide +kernel)
theorem g15396 : GainClaim 40 BoxTrial.TQ15396Q32.target := BoxTrial.TQ15396Q32.gain
theorem g15397 : GainClaim 40 BoxTrial.TQ15397Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15397Q32.marginAt (by decide +kernel)
theorem g15399 : GainClaim 40 BoxTrial.GK15399.target := BoxTrial.GK15399.gain
theorem g15400 : GainClaim 40 BoxTrial.QKTQ15400Q32.target := BoxTrial.QKTQ15400Q32.gain
theorem g15403 : GainClaim 40 BoxTrial.TQ15403Q32.target := BoxTrial.TQ15403Q32.gain
theorem g15404 : GainClaim 40 BoxTrial.TQ15404Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15404Q32.marginAt (by decide +kernel)
theorem g15406 : GainClaim 40 BoxTrial.QKTQ15406Q32.target := BoxTrial.QKTQ15406Q32.gain
theorem g15407 : GainClaim 40 BoxTrial.QKTQ15407Q32.target := BoxTrial.QKTQ15407Q32.gain
theorem g15411 : GainClaim 40 BoxTrial.TQ15411Q32.target := BoxTrial.TQ15411Q32.gain
theorem g15412 : GainClaim 40 BoxTrial.TQ15412Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15412Q32.marginAt (by decide +kernel)
theorem g15414 : GainClaim 40 BoxTrial.TQ15414Q32.target := BoxTrial.TQ15414Q32.gain
theorem g15415 : GainClaim 40 BoxTrial.TQ15415Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15415Q32.marginAt (by decide +kernel)
theorem g15418 : GainClaim 40 BoxTrial.TQ15418Q32.target := BoxTrial.TQ15418Q32.gain
theorem g15419 : GainClaim 40 BoxTrial.TQ15419Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15419Q32.marginAt (by decide +kernel)
theorem g15421 : GainClaim 40 BoxTrial.TQ15421Q32.target := BoxTrial.TQ15421Q32.gain
theorem g15422 : GainClaim 40 BoxTrial.TQ15422Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15422Q32.marginAt (by decide +kernel)
theorem g15427 : GainClaim 40 BoxTrial.TQ15427Q32.target := BoxTrial.TQ15427Q32.gain
theorem g15428 : GainClaim 40 BoxTrial.TQ15428Q32.target := BoxTrial.TQ15428Q32.gain
theorem g15430 : GainClaim 40 BoxTrial.TQ15430Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15430Q32.marginAt (by decide +kernel)
theorem g15431 : GainClaim 40 BoxTrial.TQ15431Q32.target := BoxTrial.TQ15431Q32.gain
theorem g15434 : GainClaim 40 BoxTrial.TQ15434Q32.target := BoxTrial.TQ15434Q32.gain
theorem g15435 : GainClaim 40 BoxTrial.TQ15435Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15435Q32.marginAt (by decide +kernel)
theorem g15437 : GainClaim 40 BoxTrial.TQ15437Q32.target := BoxTrial.TQ15437Q32.gain
theorem g15438 : GainClaim 40 BoxTrial.TQ15438Q32.target := BoxTrial.TQ15438Q32.gain
theorem g15443 : GainClaim 40 BoxTrial.TQ15443Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15443Q32.marginAt (by decide +kernel)
theorem g15444 : GainClaim 40 BoxTrial.TQ15444Q32.target := BoxTrial.TQ15444Q32.gain
theorem g15446 : GainClaim 40 BoxTrial.QKTQ15446Q32.target := BoxTrial.QKTQ15446Q32.gain
theorem g15447 : GainClaim 40 BoxTrial.TQ15447Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15447Q32.marginAt (by decide +kernel)
theorem g15449 : GainClaim 40 BoxTrial.GK15449.target := BoxTrial.GK15449.gain
theorem g15450 : GainClaim 40 BoxTrial.GK15450.target := BoxTrial.GK15450.gain
theorem g15454 : GainClaim 40 BoxTrial.TQ15454Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15454Q32.marginAt (by decide +kernel)
theorem g15455 : GainClaim 40 BoxTrial.TQ15455Q32.target := BoxTrial.TQ15455Q32.gain
theorem g15457 : GainClaim 40 BoxTrial.TQ15457Q32.target := BoxTrial.TQ15457Q32.gain
theorem g15460 : GainClaim 40 BoxTrial.TQ15460Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15460Q32.marginAt (by decide +kernel)
theorem g15461 : GainClaim 40 BoxTrial.GK15461.target := BoxTrial.GK15461.gain
theorem g15467 : GainClaim 40 BoxTrial.TQ15467Q32.target := BoxTrial.TQ15467Q32.gain
def boxes : Fin 60 → Box := ![BoxTrial.TQ15346Q32.target, BoxTrial.TQ15348Q32.target, BoxTrial.TQ15349Q32.target, BoxTrial.TQ15351Q32.target, BoxTrial.TQ15353Q32.target, BoxTrial.TQ15354Q32.target, BoxTrial.TQ15358Q32.target, BoxTrial.TQ15360Q32.target, BoxTrial.TQ15361Q32.target, BoxTrial.TQ15363Q32.target, BoxTrial.TQ15364Q32.target, BoxTrial.TQ15367Q32.target, BoxTrial.TQ15369Q32.target, BoxTrial.TQ15370Q32.target, BoxTrial.TQ15372Q32.target, BoxTrial.TQ15373Q32.target, BoxTrial.TQ15380Q32.target, BoxTrial.TQ15381Q32.target, BoxTrial.TQ15383Q32.target, BoxTrial.TQ15384Q32.target, BoxTrial.TQ15387Q32.target, BoxTrial.TQ15388Q32.target, BoxTrial.TQ15390Q32.target, BoxTrial.TQ15391Q32.target, BoxTrial.TQ15396Q32.target, BoxTrial.TQ15397Q32.target, BoxTrial.GK15399.target, BoxTrial.QKTQ15400Q32.target, BoxTrial.TQ15403Q32.target, BoxTrial.TQ15404Q32.target, BoxTrial.QKTQ15406Q32.target, BoxTrial.QKTQ15407Q32.target, BoxTrial.TQ15411Q32.target, BoxTrial.TQ15412Q32.target, BoxTrial.TQ15414Q32.target, BoxTrial.TQ15415Q32.target, BoxTrial.TQ15418Q32.target, BoxTrial.TQ15419Q32.target, BoxTrial.TQ15421Q32.target, BoxTrial.TQ15422Q32.target, BoxTrial.TQ15427Q32.target, BoxTrial.TQ15428Q32.target, BoxTrial.TQ15430Q32.target, BoxTrial.TQ15431Q32.target, BoxTrial.TQ15434Q32.target, BoxTrial.TQ15435Q32.target, BoxTrial.TQ15437Q32.target, BoxTrial.TQ15438Q32.target, BoxTrial.TQ15443Q32.target, BoxTrial.TQ15444Q32.target, BoxTrial.QKTQ15446Q32.target, BoxTrial.TQ15447Q32.target, BoxTrial.GK15449.target, BoxTrial.GK15450.target, BoxTrial.TQ15454Q32.target, BoxTrial.TQ15455Q32.target, BoxTrial.TQ15457Q32.target, BoxTrial.TQ15460Q32.target, BoxTrial.GK15461.target, BoxTrial.TQ15467Q32.target]
def select (n : ℕ) : Option (Fin 60) := if n < 15406 then (if n < 15373 then (if n < 15360 then (if n < 15351 then (if n < 15348 then (if n = 15346 then some 0 else none) else (if n < 15349 then (if n = 15348 then some 1 else none) else (if n = 15349 then some 2 else none))) else (if n < 15354 then (if n < 15353 then (if n = 15351 then some 3 else none) else (if n = 15353 then some 4 else none)) else (if n < 15358 then (if n = 15354 then some 5 else none) else (if n = 15358 then some 6 else none)))) else (if n < 15367 then (if n < 15363 then (if n < 15361 then (if n = 15360 then some 7 else none) else (if n = 15361 then some 8 else none)) else (if n < 15364 then (if n = 15363 then some 9 else none) else (if n = 15364 then some 10 else none))) else (if n < 15370 then (if n < 15369 then (if n = 15367 then some 11 else none) else (if n = 15369 then some 12 else none)) else (if n < 15372 then (if n = 15370 then some 13 else none) else (if n = 15372 then some 14 else none))))) else (if n < 15390 then (if n < 15383 then (if n < 15380 then (if n = 15373 then some 15 else none) else (if n < 15381 then (if n = 15380 then some 16 else none) else (if n = 15381 then some 17 else none))) else (if n < 15387 then (if n < 15384 then (if n = 15383 then some 18 else none) else (if n = 15384 then some 19 else none)) else (if n < 15388 then (if n = 15387 then some 20 else none) else (if n = 15388 then some 21 else none)))) else (if n < 15399 then (if n < 15396 then (if n < 15391 then (if n = 15390 then some 22 else none) else (if n = 15391 then some 23 else none)) else (if n < 15397 then (if n = 15396 then some 24 else none) else (if n = 15397 then some 25 else none))) else (if n < 15403 then (if n < 15400 then (if n = 15399 then some 26 else none) else (if n = 15400 then some 27 else none)) else (if n < 15404 then (if n = 15403 then some 28 else none) else (if n = 15404 then some 29 else none)))))) else (if n < 15435 then (if n < 15419 then (if n < 15412 then (if n < 15407 then (if n = 15406 then some 30 else none) else (if n < 15411 then (if n = 15407 then some 31 else none) else (if n = 15411 then some 32 else none))) else (if n < 15415 then (if n < 15414 then (if n = 15412 then some 33 else none) else (if n = 15414 then some 34 else none)) else (if n < 15418 then (if n = 15415 then some 35 else none) else (if n = 15418 then some 36 else none)))) else (if n < 15428 then (if n < 15422 then (if n < 15421 then (if n = 15419 then some 37 else none) else (if n = 15421 then some 38 else none)) else (if n < 15427 then (if n = 15422 then some 39 else none) else (if n = 15427 then some 40 else none))) else (if n < 15431 then (if n < 15430 then (if n = 15428 then some 41 else none) else (if n = 15430 then some 42 else none)) else (if n < 15434 then (if n = 15431 then some 43 else none) else (if n = 15434 then some 44 else none))))) else (if n < 15449 then (if n < 15443 then (if n < 15437 then (if n = 15435 then some 45 else none) else (if n < 15438 then (if n = 15437 then some 46 else none) else (if n = 15438 then some 47 else none))) else (if n < 15446 then (if n < 15444 then (if n = 15443 then some 48 else none) else (if n = 15444 then some 49 else none)) else (if n < 15447 then (if n = 15446 then some 50 else none) else (if n = 15447 then some 51 else none)))) else (if n < 15457 then (if n < 15454 then (if n < 15450 then (if n = 15449 then some 52 else none) else (if n = 15450 then some 53 else none)) else (if n < 15455 then (if n = 15454 then some 54 else none) else (if n = 15455 then some 55 else none))) else (if n < 15461 then (if n < 15460 then (if n = 15457 then some 56 else none) else (if n = 15460 then some 57 else none)) else (if n < 15467 then (if n = 15461 then some 58 else none) else (if n = 15467 then some 59 else none))))))
def rows : List ℕ := [15346, 15348, 15349, 15351, 15353, 15354, 15358, 15360, 15361, 15363, 15364, 15367, 15369, 15370, 15372, 15373, 15380, 15381, 15383, 15384, 15387, 15388, 15390, 15391, 15396, 15397, 15399, 15400, 15403, 15404, 15406, 15407, 15411, 15412, 15414, 15415, 15418, 15419, 15421, 15422, 15427, 15428, 15430, 15431, 15434, 15435, 15437, 15438, 15443, 15444, 15446, 15447, 15449, 15450, 15454, 15455, 15457, 15460, 15461, 15467]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g15346
  · exact g15348
  · exact g15349
  · exact g15351
  · exact g15353
  · exact g15354
  · exact g15358
  · exact g15360
  · exact g15361
  · exact g15363
  · exact g15364
  · exact g15367
  · exact g15369
  · exact g15370
  · exact g15372
  · exact g15373
  · exact g15380
  · exact g15381
  · exact g15383
  · exact g15384
  · exact g15387
  · exact g15388
  · exact g15390
  · exact g15391
  · exact g15396
  · exact g15397
  · exact g15399
  · exact g15400
  · exact g15403
  · exact g15404
  · exact g15406
  · exact g15407
  · exact g15411
  · exact g15412
  · exact g15414
  · exact g15415
  · exact g15418
  · exact g15419
  · exact g15421
  · exact g15422
  · exact g15427
  · exact g15428
  · exact g15430
  · exact g15431
  · exact g15434
  · exact g15435
  · exact g15437
  · exact g15438
  · exact g15443
  · exact g15444
  · exact g15446
  · exact g15447
  · exact g15449
  · exact g15450
  · exact g15454
  · exact g15455
  · exact g15457
  · exact g15460
  · exact g15461
  · exact g15467
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk103
