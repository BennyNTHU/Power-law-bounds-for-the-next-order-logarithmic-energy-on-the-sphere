import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK15569
import PerBoxGainProof.Gains.GK15570
import PerBoxGainProof.Gains.GK15584
import PerBoxGainProof.Gains.GK15585
import PerBoxGainProof.Gains.GK15591
import PerBoxGainProof.Gains.GK15599
import PerBoxGainProof.Gains.GK15602
import PerBoxGainProof.Gains.GK15608
import PerBoxGainProof.Gains.GK15609
import PerBoxGainProof.Gains.GK15612
import PerBoxGainProof.Gains.GK15613
import PerBoxGainProof.Gains.GK15616
import PerBoxGainProof.Gains.GK15618
import PerBoxGainProof.Gains.GK15619
import PerBoxGainProof.Gains.GK15621
import PerBoxGainProof.Gains.GK15622
import PerBoxGainProof.Gains.GK15624
import PerBoxGainProof.Gains.GK15627
import PerBoxGainProof.Gains.GK15628
import PerBoxGainProof.Enclosures.TaylorBoxes.R15.T15520
import PerBoxGainProof.Enclosures.QMBoxes.TQ15470Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15471Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15477Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15482Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15492Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15493Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15496Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15505Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15508Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15509Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15513Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15515Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15530Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15540Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15543Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15547Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15564Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15566Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15567Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15574Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15577Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15579Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15581Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15582Q64
import PerBoxGainProof.Enclosures.QMBoxes.TQ15589Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15595Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15596Q32
import PerBoxGainProof.Enclosures.QMBoxes.TQ15601Q32
import PerBoxGainProof.Floors.TQAt15468Q32
import PerBoxGainProof.Floors.TQAt15474Q32
import PerBoxGainProof.Floors.TQAt15485Q32
import PerBoxGainProof.Floors.TQAt15495Q32
import PerBoxGainProof.Floors.TQAt15506Q32
import PerBoxGainProof.Floors.TQAt15512Q32
import PerBoxGainProof.Floors.TQAt15529Q32
import PerBoxGainProof.Floors.TQAt15541Q32
import PerBoxGainProof.Floors.TQAt15563Q32
import PerBoxGainProof.Floors.TQAt15576Q32
import PerBoxGainProof.Floors.TQAt15590Q32
import PerBoxGainProof.Floors.TQAt15597Q32
namespace BoxTrial.GChunk104
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g15468 : GainClaim 40 BoxTrial.TQ15468Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15468Q32.marginAt (by decide +kernel)
theorem g15470 : GainClaim 40 BoxTrial.TQ15470Q32.target := BoxTrial.TQ15470Q32.gain
theorem g15471 : GainClaim 40 BoxTrial.TQ15471Q32.target := BoxTrial.TQ15471Q32.gain
theorem g15474 : GainClaim 40 BoxTrial.TQ15474Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15474Q32.marginAt (by decide +kernel)
theorem g15477 : GainClaim 40 BoxTrial.TQ15477Q32.target := BoxTrial.TQ15477Q32.gain
theorem g15482 : GainClaim 40 BoxTrial.TQ15482Q32.target := BoxTrial.TQ15482Q32.gain
theorem g15485 : GainClaim 40 BoxTrial.TQ15485Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15485Q32.marginAt (by decide +kernel)
theorem g15492 : GainClaim 40 BoxTrial.TQ15492Q32.target := BoxTrial.TQ15492Q32.gain
theorem g15493 : GainClaim 40 BoxTrial.TQ15493Q32.target := BoxTrial.TQ15493Q32.gain
theorem g15495 : GainClaim 40 BoxTrial.TQ15495Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15495Q32.marginAt (by decide +kernel)
theorem g15496 : GainClaim 40 BoxTrial.TQ15496Q32.target := BoxTrial.TQ15496Q32.gain
theorem g15505 : GainClaim 40 BoxTrial.TQ15505Q32.target := BoxTrial.TQ15505Q32.gain
theorem g15506 : GainClaim 40 BoxTrial.TQ15506Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15506Q32.marginAt (by decide +kernel)
theorem g15508 : GainClaim 40 BoxTrial.TQ15508Q32.target := BoxTrial.TQ15508Q32.gain
theorem g15509 : GainClaim 40 BoxTrial.TQ15509Q32.target := BoxTrial.TQ15509Q32.gain
theorem g15512 : GainClaim 40 BoxTrial.TQ15512Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15512Q32.marginAt (by decide +kernel)
theorem g15513 : GainClaim 40 BoxTrial.TQ15513Q32.target := BoxTrial.TQ15513Q32.gain
theorem g15515 : GainClaim 40 BoxTrial.TQ15515Q32.target := BoxTrial.TQ15515Q32.gain
theorem g15520 : GainClaim 40 BoxTrial.T15520.target := BoxTrial.T15520.gain
theorem g15529 : GainClaim 40 BoxTrial.TQ15529Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15529Q32.marginAt (by decide +kernel)
theorem g15530 : GainClaim 40 BoxTrial.TQ15530Q32.target := BoxTrial.TQ15530Q32.gain
theorem g15540 : GainClaim 40 BoxTrial.TQ15540Q32.target := BoxTrial.TQ15540Q32.gain
theorem g15541 : GainClaim 40 BoxTrial.TQ15541Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15541Q32.marginAt (by decide +kernel)
theorem g15543 : GainClaim 40 BoxTrial.TQ15543Q32.target := BoxTrial.TQ15543Q32.gain
theorem g15547 : GainClaim 40 BoxTrial.TQ15547Q32.target := BoxTrial.TQ15547Q32.gain
theorem g15563 : GainClaim 40 BoxTrial.TQ15563Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15563Q32.marginAt (by decide +kernel)
theorem g15564 : GainClaim 40 BoxTrial.TQ15564Q64.target := BoxTrial.TQ15564Q64.gain
theorem g15566 : GainClaim 40 BoxTrial.TQ15566Q32.target := BoxTrial.TQ15566Q32.gain
theorem g15567 : GainClaim 40 BoxTrial.TQ15567Q32.target := BoxTrial.TQ15567Q32.gain
theorem g15569 : GainClaim 40 BoxTrial.GK15569.target := BoxTrial.GK15569.gain
theorem g15570 : GainClaim 40 BoxTrial.GK15570.target := BoxTrial.GK15570.gain
theorem g15574 : GainClaim 40 BoxTrial.TQ15574Q64.target := BoxTrial.TQ15574Q64.gain
theorem g15576 : GainClaim 40 BoxTrial.TQ15576Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15576Q32.marginAt (by decide +kernel)
theorem g15577 : GainClaim 40 BoxTrial.TQ15577Q64.target := BoxTrial.TQ15577Q64.gain
theorem g15579 : GainClaim 40 BoxTrial.TQ15579Q64.target := BoxTrial.TQ15579Q64.gain
theorem g15581 : GainClaim 40 BoxTrial.TQ15581Q32.target := BoxTrial.TQ15581Q32.gain
theorem g15582 : GainClaim 40 BoxTrial.TQ15582Q64.target := BoxTrial.TQ15582Q64.gain
theorem g15584 : GainClaim 40 BoxTrial.GK15584.target := BoxTrial.GK15584.gain
theorem g15585 : GainClaim 40 BoxTrial.GK15585.target := BoxTrial.GK15585.gain
theorem g15589 : GainClaim 40 BoxTrial.TQ15589Q32.target := BoxTrial.TQ15589Q32.gain
theorem g15590 : GainClaim 40 BoxTrial.TQ15590Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15590Q32.marginAt (by decide +kernel)
theorem g15591 : GainClaim 40 BoxTrial.GK15591.target := BoxTrial.GK15591.gain
theorem g15595 : GainClaim 40 BoxTrial.TQ15595Q32.target := BoxTrial.TQ15595Q32.gain
theorem g15596 : GainClaim 40 BoxTrial.TQ15596Q32.target := BoxTrial.TQ15596Q32.gain
theorem g15597 : GainClaim 40 BoxTrial.TQ15597Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt15597Q32.marginAt (by decide +kernel)
theorem g15599 : GainClaim 40 BoxTrial.GK15599.target := BoxTrial.GK15599.gain
theorem g15601 : GainClaim 40 BoxTrial.TQ15601Q32.target := BoxTrial.TQ15601Q32.gain
theorem g15602 : GainClaim 40 BoxTrial.GK15602.target := BoxTrial.GK15602.gain
theorem g15608 : GainClaim 40 BoxTrial.GK15608.target := BoxTrial.GK15608.gain
theorem g15609 : GainClaim 40 BoxTrial.GK15609.target := BoxTrial.GK15609.gain
theorem g15612 : GainClaim 40 BoxTrial.GK15612.target := BoxTrial.GK15612.gain
theorem g15613 : GainClaim 40 BoxTrial.GK15613.target := BoxTrial.GK15613.gain
theorem g15616 : GainClaim 40 BoxTrial.GK15616.target := BoxTrial.GK15616.gain
theorem g15618 : GainClaim 40 BoxTrial.GK15618.target := BoxTrial.GK15618.gain
theorem g15619 : GainClaim 40 BoxTrial.GK15619.target := BoxTrial.GK15619.gain
theorem g15621 : GainClaim 40 BoxTrial.GK15621.target := BoxTrial.GK15621.gain
theorem g15622 : GainClaim 40 BoxTrial.GK15622.target := BoxTrial.GK15622.gain
theorem g15624 : GainClaim 40 BoxTrial.GK15624.target := BoxTrial.GK15624.gain
theorem g15627 : GainClaim 40 BoxTrial.GK15627.target := BoxTrial.GK15627.gain
theorem g15628 : GainClaim 40 BoxTrial.GK15628.target := BoxTrial.GK15628.gain
def boxes : Fin 60 → Box := ![BoxTrial.TQ15468Q32.target, BoxTrial.TQ15470Q32.target, BoxTrial.TQ15471Q32.target, BoxTrial.TQ15474Q32.target, BoxTrial.TQ15477Q32.target, BoxTrial.TQ15482Q32.target, BoxTrial.TQ15485Q32.target, BoxTrial.TQ15492Q32.target, BoxTrial.TQ15493Q32.target, BoxTrial.TQ15495Q32.target, BoxTrial.TQ15496Q32.target, BoxTrial.TQ15505Q32.target, BoxTrial.TQ15506Q32.target, BoxTrial.TQ15508Q32.target, BoxTrial.TQ15509Q32.target, BoxTrial.TQ15512Q32.target, BoxTrial.TQ15513Q32.target, BoxTrial.TQ15515Q32.target, BoxTrial.T15520.target, BoxTrial.TQ15529Q32.target, BoxTrial.TQ15530Q32.target, BoxTrial.TQ15540Q32.target, BoxTrial.TQ15541Q32.target, BoxTrial.TQ15543Q32.target, BoxTrial.TQ15547Q32.target, BoxTrial.TQ15563Q32.target, BoxTrial.TQ15564Q64.target, BoxTrial.TQ15566Q32.target, BoxTrial.TQ15567Q32.target, BoxTrial.GK15569.target, BoxTrial.GK15570.target, BoxTrial.TQ15574Q64.target, BoxTrial.TQ15576Q32.target, BoxTrial.TQ15577Q64.target, BoxTrial.TQ15579Q64.target, BoxTrial.TQ15581Q32.target, BoxTrial.TQ15582Q64.target, BoxTrial.GK15584.target, BoxTrial.GK15585.target, BoxTrial.TQ15589Q32.target, BoxTrial.TQ15590Q32.target, BoxTrial.GK15591.target, BoxTrial.TQ15595Q32.target, BoxTrial.TQ15596Q32.target, BoxTrial.TQ15597Q32.target, BoxTrial.GK15599.target, BoxTrial.TQ15601Q32.target, BoxTrial.GK15602.target, BoxTrial.GK15608.target, BoxTrial.GK15609.target, BoxTrial.GK15612.target, BoxTrial.GK15613.target, BoxTrial.GK15616.target, BoxTrial.GK15618.target, BoxTrial.GK15619.target, BoxTrial.GK15621.target, BoxTrial.GK15622.target, BoxTrial.GK15624.target, BoxTrial.GK15627.target, BoxTrial.GK15628.target]
def select (n : ℕ) : Option (Fin 60) := if n < 15570 then (if n < 15512 then (if n < 15492 then (if n < 15474 then (if n < 15470 then (if n = 15468 then some 0 else none) else (if n < 15471 then (if n = 15470 then some 1 else none) else (if n = 15471 then some 2 else none))) else (if n < 15482 then (if n < 15477 then (if n = 15474 then some 3 else none) else (if n = 15477 then some 4 else none)) else (if n < 15485 then (if n = 15482 then some 5 else none) else (if n = 15485 then some 6 else none)))) else (if n < 15505 then (if n < 15495 then (if n < 15493 then (if n = 15492 then some 7 else none) else (if n = 15493 then some 8 else none)) else (if n < 15496 then (if n = 15495 then some 9 else none) else (if n = 15496 then some 10 else none))) else (if n < 15508 then (if n < 15506 then (if n = 15505 then some 11 else none) else (if n = 15506 then some 12 else none)) else (if n < 15509 then (if n = 15508 then some 13 else none) else (if n = 15509 then some 14 else none))))) else (if n < 15541 then (if n < 15520 then (if n < 15513 then (if n = 15512 then some 15 else none) else (if n < 15515 then (if n = 15513 then some 16 else none) else (if n = 15515 then some 17 else none))) else (if n < 15530 then (if n < 15529 then (if n = 15520 then some 18 else none) else (if n = 15529 then some 19 else none)) else (if n < 15540 then (if n = 15530 then some 20 else none) else (if n = 15540 then some 21 else none)))) else (if n < 15564 then (if n < 15547 then (if n < 15543 then (if n = 15541 then some 22 else none) else (if n = 15543 then some 23 else none)) else (if n < 15563 then (if n = 15547 then some 24 else none) else (if n = 15563 then some 25 else none))) else (if n < 15567 then (if n < 15566 then (if n = 15564 then some 26 else none) else (if n = 15566 then some 27 else none)) else (if n < 15569 then (if n = 15567 then some 28 else none) else (if n = 15569 then some 29 else none)))))) else (if n < 15599 then (if n < 15584 then (if n < 15577 then (if n < 15574 then (if n = 15570 then some 30 else none) else (if n < 15576 then (if n = 15574 then some 31 else none) else (if n = 15576 then some 32 else none))) else (if n < 15581 then (if n < 15579 then (if n = 15577 then some 33 else none) else (if n = 15579 then some 34 else none)) else (if n < 15582 then (if n = 15581 then some 35 else none) else (if n = 15582 then some 36 else none)))) else (if n < 15591 then (if n < 15589 then (if n < 15585 then (if n = 15584 then some 37 else none) else (if n = 15585 then some 38 else none)) else (if n < 15590 then (if n = 15589 then some 39 else none) else (if n = 15590 then some 40 else none))) else (if n < 15596 then (if n < 15595 then (if n = 15591 then some 41 else none) else (if n = 15595 then some 42 else none)) else (if n < 15597 then (if n = 15596 then some 43 else none) else (if n = 15597 then some 44 else none))))) else (if n < 15616 then (if n < 15608 then (if n < 15601 then (if n = 15599 then some 45 else none) else (if n < 15602 then (if n = 15601 then some 46 else none) else (if n = 15602 then some 47 else none))) else (if n < 15612 then (if n < 15609 then (if n = 15608 then some 48 else none) else (if n = 15609 then some 49 else none)) else (if n < 15613 then (if n = 15612 then some 50 else none) else (if n = 15613 then some 51 else none)))) else (if n < 15622 then (if n < 15619 then (if n < 15618 then (if n = 15616 then some 52 else none) else (if n = 15618 then some 53 else none)) else (if n < 15621 then (if n = 15619 then some 54 else none) else (if n = 15621 then some 55 else none))) else (if n < 15627 then (if n < 15624 then (if n = 15622 then some 56 else none) else (if n = 15624 then some 57 else none)) else (if n < 15628 then (if n = 15627 then some 58 else none) else (if n = 15628 then some 59 else none))))))
def rows : List ℕ := [15468, 15470, 15471, 15474, 15477, 15482, 15485, 15492, 15493, 15495, 15496, 15505, 15506, 15508, 15509, 15512, 15513, 15515, 15520, 15529, 15530, 15540, 15541, 15543, 15547, 15563, 15564, 15566, 15567, 15569, 15570, 15574, 15576, 15577, 15579, 15581, 15582, 15584, 15585, 15589, 15590, 15591, 15595, 15596, 15597, 15599, 15601, 15602, 15608, 15609, 15612, 15613, 15616, 15618, 15619, 15621, 15622, 15624, 15627, 15628]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g15468
  · exact g15470
  · exact g15471
  · exact g15474
  · exact g15477
  · exact g15482
  · exact g15485
  · exact g15492
  · exact g15493
  · exact g15495
  · exact g15496
  · exact g15505
  · exact g15506
  · exact g15508
  · exact g15509
  · exact g15512
  · exact g15513
  · exact g15515
  · exact g15520
  · exact g15529
  · exact g15530
  · exact g15540
  · exact g15541
  · exact g15543
  · exact g15547
  · exact g15563
  · exact g15564
  · exact g15566
  · exact g15567
  · exact g15569
  · exact g15570
  · exact g15574
  · exact g15576
  · exact g15577
  · exact g15579
  · exact g15581
  · exact g15582
  · exact g15584
  · exact g15585
  · exact g15589
  · exact g15590
  · exact g15591
  · exact g15595
  · exact g15596
  · exact g15597
  · exact g15599
  · exact g15601
  · exact g15602
  · exact g15608
  · exact g15609
  · exact g15612
  · exact g15613
  · exact g15616
  · exact g15618
  · exact g15619
  · exact g15621
  · exact g15622
  · exact g15624
  · exact g15627
  · exact g15628
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk104
