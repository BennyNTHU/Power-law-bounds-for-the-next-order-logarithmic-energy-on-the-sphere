import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK2579
import PerBoxGainProof.Floors.TAt2485
import PerBoxGainProof.Floors.TAt2512
import PerBoxGainProof.Floors.TAt2522
import PerBoxGainProof.Floors.TAt2580
import PerBoxGainProof.Floors.TAt2583
import PerBoxGainProof.Floors.TAt2594
import PerBoxGainProof.Floors.TAt2597
import PerBoxGainProof.Floors.TAt2627
import PerBoxGainProof.Floors.TQAt2483Q32
import PerBoxGainProof.Floors.VAt_c017
import PerBoxGainProof.Floors.VAt_c018
namespace BoxTrial.GChunk16
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g2481 : GainClaim 40 BoxTrial.VBox2481.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2481 (by decide +kernel)
theorem g2483 : GainClaim 40 BoxTrial.TQ2483Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt2483Q32.marginAt (by decide +kernel)
theorem g2485 : GainClaim 40 BoxTrial.T2485.target := gainClaim_of_at (by norm_num) BoxTrial.TAt2485.marginAt (by decide +kernel)
theorem g2486 : GainClaim 40 BoxTrial.VBox2486.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2486 (by decide +kernel)
theorem g2491 : GainClaim 40 BoxTrial.VBox2491.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2491 (by decide +kernel)
theorem g2496 : GainClaim 40 BoxTrial.VBox2496.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2496 (by decide +kernel)
theorem g2502 : GainClaim 40 BoxTrial.VBox2502.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2502 (by decide +kernel)
theorem g2503 : GainClaim 40 BoxTrial.VBox2503.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2503 (by decide +kernel)
theorem g2505 : GainClaim 40 BoxTrial.VBox2505.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2505 (by decide +kernel)
theorem g2506 : GainClaim 40 BoxTrial.VBox2506.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2506 (by decide +kernel)
theorem g2509 : GainClaim 40 BoxTrial.VBox2509.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2509 (by decide +kernel)
theorem g2510 : GainClaim 40 BoxTrial.VBox2510.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2510 (by decide +kernel)
theorem g2512 : GainClaim 40 BoxTrial.T2512.target := gainClaim_of_at (by norm_num) BoxTrial.TAt2512.marginAt (by decide +kernel)
theorem g2513 : GainClaim 40 BoxTrial.VBox2513.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2513 (by decide +kernel)
theorem g2517 : GainClaim 40 BoxTrial.VBox2517.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2517 (by decide +kernel)
theorem g2522 : GainClaim 40 BoxTrial.T2522.target := gainClaim_of_at (by norm_num) BoxTrial.TAt2522.marginAt (by decide +kernel)
theorem g2531 : GainClaim 40 BoxTrial.VBox2531.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2531 (by decide +kernel)
theorem g2532 : GainClaim 40 BoxTrial.VBox2532.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2532 (by decide +kernel)
theorem g2534 : GainClaim 40 BoxTrial.VBox2534.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2534 (by decide +kernel)
theorem g2538 : GainClaim 40 BoxTrial.VBox2538.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2538 (by decide +kernel)
theorem g2539 : GainClaim 40 BoxTrial.VBox2539.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2539 (by decide +kernel)
theorem g2542 : GainClaim 40 BoxTrial.VBox2542.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2542 (by decide +kernel)
theorem g2552 : GainClaim 40 BoxTrial.VBox2552.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2552 (by decide +kernel)
theorem g2557 : GainClaim 40 BoxTrial.VBox2557.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2557 (by decide +kernel)
theorem g2579 : GainClaim 40 BoxTrial.GK2579.target := BoxTrial.GK2579.gain
theorem g2580 : GainClaim 40 BoxTrial.T2580.target := gainClaim_of_at (by norm_num) BoxTrial.TAt2580.marginAt (by decide +kernel)
theorem g2582 : GainClaim 40 BoxTrial.VBox2582.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2582 (by decide +kernel)
theorem g2583 : GainClaim 40 BoxTrial.T2583.target := gainClaim_of_at (by norm_num) BoxTrial.TAt2583.marginAt (by decide +kernel)
theorem g2586 : GainClaim 40 BoxTrial.VBox2586.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2586 (by decide +kernel)
theorem g2587 : GainClaim 40 BoxTrial.VBox2587.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2587 (by decide +kernel)
theorem g2589 : GainClaim 40 BoxTrial.VBox2589.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2589 (by decide +kernel)
theorem g2590 : GainClaim 40 BoxTrial.VBox2590.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2590 (by decide +kernel)
theorem g2594 : GainClaim 40 BoxTrial.T2594.target := gainClaim_of_at (by norm_num) BoxTrial.TAt2594.marginAt (by decide +kernel)
theorem g2597 : GainClaim 40 BoxTrial.T2597.target := gainClaim_of_at (by norm_num) BoxTrial.TAt2597.marginAt (by decide +kernel)
theorem g2599 : GainClaim 40 BoxTrial.VBox2599.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2599 (by decide +kernel)
theorem g2600 : GainClaim 40 BoxTrial.VBox2600.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2600 (by decide +kernel)
theorem g2603 : GainClaim 40 BoxTrial.VBox2603.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2603 (by decide +kernel)
theorem g2604 : GainClaim 40 BoxTrial.VBox2604.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2604 (by decide +kernel)
theorem g2606 : GainClaim 40 BoxTrial.VBox2606.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2606 (by decide +kernel)
theorem g2612 : GainClaim 40 BoxTrial.VBox2612.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2612 (by decide +kernel)
theorem g2613 : GainClaim 40 BoxTrial.VBox2613.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2613 (by decide +kernel)
theorem g2615 : GainClaim 40 BoxTrial.VBox2615.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2615 (by decide +kernel)
theorem g2616 : GainClaim 40 BoxTrial.VBox2616.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2616 (by decide +kernel)
theorem g2619 : GainClaim 40 BoxTrial.VBox2619.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2619 (by decide +kernel)
theorem g2620 : GainClaim 40 BoxTrial.VBox2620.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2620 (by decide +kernel)
theorem g2622 : GainClaim 40 BoxTrial.VBox2622.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2622 (by decide +kernel)
theorem g2627 : GainClaim 40 BoxTrial.T2627.target := gainClaim_of_at (by norm_num) BoxTrial.TAt2627.marginAt (by decide +kernel)
theorem g2636 : GainClaim 40 BoxTrial.VBox2636.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2636 (by decide +kernel)
theorem g2637 : GainClaim 40 BoxTrial.VBox2637.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2637 (by decide +kernel)
theorem g2639 : GainClaim 40 BoxTrial.VBox2639.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2639 (by decide +kernel)
theorem g2640 : GainClaim 40 BoxTrial.VBox2640.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2640 (by decide +kernel)
theorem g2643 : GainClaim 40 BoxTrial.VBox2643.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2643 (by decide +kernel)
theorem g2644 : GainClaim 40 BoxTrial.VBox2644.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2644 (by decide +kernel)
theorem g2646 : GainClaim 40 BoxTrial.VBox2646.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2646 (by decide +kernel)
theorem g2647 : GainClaim 40 BoxTrial.VBox2647.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2647 (by decide +kernel)
theorem g2651 : GainClaim 40 BoxTrial.VBox2651.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2651 (by decide +kernel)
theorem g2652 : GainClaim 40 BoxTrial.VBox2652.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c017.marginAt_2652 (by decide +kernel)
theorem g2654 : GainClaim 40 BoxTrial.VBox2654.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c018.marginAt_2654 (by decide +kernel)
theorem g2658 : GainClaim 40 BoxTrial.VBox2658.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c018.marginAt_2658 (by decide +kernel)
theorem g2659 : GainClaim 40 BoxTrial.VBox2659.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c018.marginAt_2659 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VBox2481.target, BoxTrial.TQ2483Q32.target, BoxTrial.T2485.target, BoxTrial.VBox2486.target, BoxTrial.VBox2491.target, BoxTrial.VBox2496.target, BoxTrial.VBox2502.target, BoxTrial.VBox2503.target, BoxTrial.VBox2505.target, BoxTrial.VBox2506.target, BoxTrial.VBox2509.target, BoxTrial.VBox2510.target, BoxTrial.T2512.target, BoxTrial.VBox2513.target, BoxTrial.VBox2517.target, BoxTrial.T2522.target, BoxTrial.VBox2531.target, BoxTrial.VBox2532.target, BoxTrial.VBox2534.target, BoxTrial.VBox2538.target, BoxTrial.VBox2539.target, BoxTrial.VBox2542.target, BoxTrial.VBox2552.target, BoxTrial.VBox2557.target, BoxTrial.GK2579.target, BoxTrial.T2580.target, BoxTrial.VBox2582.target, BoxTrial.T2583.target, BoxTrial.VBox2586.target, BoxTrial.VBox2587.target, BoxTrial.VBox2589.target, BoxTrial.VBox2590.target, BoxTrial.T2594.target, BoxTrial.T2597.target, BoxTrial.VBox2599.target, BoxTrial.VBox2600.target, BoxTrial.VBox2603.target, BoxTrial.VBox2604.target, BoxTrial.VBox2606.target, BoxTrial.VBox2612.target, BoxTrial.VBox2613.target, BoxTrial.VBox2615.target, BoxTrial.VBox2616.target, BoxTrial.VBox2619.target, BoxTrial.VBox2620.target, BoxTrial.VBox2622.target, BoxTrial.T2627.target, BoxTrial.VBox2636.target, BoxTrial.VBox2637.target, BoxTrial.VBox2639.target, BoxTrial.VBox2640.target, BoxTrial.VBox2643.target, BoxTrial.VBox2644.target, BoxTrial.VBox2646.target, BoxTrial.VBox2647.target, BoxTrial.VBox2651.target, BoxTrial.VBox2652.target, BoxTrial.VBox2654.target, BoxTrial.VBox2658.target, BoxTrial.VBox2659.target]
def select (n : ℕ) : Option (Fin 60) := if n < 2589 then (if n < 2522 then (if n < 2503 then (if n < 2486 then (if n < 2483 then (if n = 2481 then some 0 else none) else (if n < 2485 then (if n = 2483 then some 1 else none) else (if n = 2485 then some 2 else none))) else (if n < 2496 then (if n < 2491 then (if n = 2486 then some 3 else none) else (if n = 2491 then some 4 else none)) else (if n < 2502 then (if n = 2496 then some 5 else none) else (if n = 2502 then some 6 else none)))) else (if n < 2510 then (if n < 2506 then (if n < 2505 then (if n = 2503 then some 7 else none) else (if n = 2505 then some 8 else none)) else (if n < 2509 then (if n = 2506 then some 9 else none) else (if n = 2509 then some 10 else none))) else (if n < 2513 then (if n < 2512 then (if n = 2510 then some 11 else none) else (if n = 2512 then some 12 else none)) else (if n < 2517 then (if n = 2513 then some 13 else none) else (if n = 2517 then some 14 else none))))) else (if n < 2552 then (if n < 2534 then (if n < 2531 then (if n = 2522 then some 15 else none) else (if n < 2532 then (if n = 2531 then some 16 else none) else (if n = 2532 then some 17 else none))) else (if n < 2539 then (if n < 2538 then (if n = 2534 then some 18 else none) else (if n = 2538 then some 19 else none)) else (if n < 2542 then (if n = 2539 then some 20 else none) else (if n = 2542 then some 21 else none)))) else (if n < 2582 then (if n < 2579 then (if n < 2557 then (if n = 2552 then some 22 else none) else (if n = 2557 then some 23 else none)) else (if n < 2580 then (if n = 2579 then some 24 else none) else (if n = 2580 then some 25 else none))) else (if n < 2586 then (if n < 2583 then (if n = 2582 then some 26 else none) else (if n = 2583 then some 27 else none)) else (if n < 2587 then (if n = 2586 then some 28 else none) else (if n = 2587 then some 29 else none)))))) else (if n < 2622 then (if n < 2604 then (if n < 2597 then (if n < 2590 then (if n = 2589 then some 30 else none) else (if n < 2594 then (if n = 2590 then some 31 else none) else (if n = 2594 then some 32 else none))) else (if n < 2600 then (if n < 2599 then (if n = 2597 then some 33 else none) else (if n = 2599 then some 34 else none)) else (if n < 2603 then (if n = 2600 then some 35 else none) else (if n = 2603 then some 36 else none)))) else (if n < 2615 then (if n < 2612 then (if n < 2606 then (if n = 2604 then some 37 else none) else (if n = 2606 then some 38 else none)) else (if n < 2613 then (if n = 2612 then some 39 else none) else (if n = 2613 then some 40 else none))) else (if n < 2619 then (if n < 2616 then (if n = 2615 then some 41 else none) else (if n = 2616 then some 42 else none)) else (if n < 2620 then (if n = 2619 then some 43 else none) else (if n = 2620 then some 44 else none))))) else (if n < 2644 then (if n < 2637 then (if n < 2627 then (if n = 2622 then some 45 else none) else (if n < 2636 then (if n = 2627 then some 46 else none) else (if n = 2636 then some 47 else none))) else (if n < 2640 then (if n < 2639 then (if n = 2637 then some 48 else none) else (if n = 2639 then some 49 else none)) else (if n < 2643 then (if n = 2640 then some 50 else none) else (if n = 2643 then some 51 else none)))) else (if n < 2652 then (if n < 2647 then (if n < 2646 then (if n = 2644 then some 52 else none) else (if n = 2646 then some 53 else none)) else (if n < 2651 then (if n = 2647 then some 54 else none) else (if n = 2651 then some 55 else none))) else (if n < 2658 then (if n < 2654 then (if n = 2652 then some 56 else none) else (if n = 2654 then some 57 else none)) else (if n < 2659 then (if n = 2658 then some 58 else none) else (if n = 2659 then some 59 else none))))))
def rows : List ℕ := [2481, 2483, 2485, 2486, 2491, 2496, 2502, 2503, 2505, 2506, 2509, 2510, 2512, 2513, 2517, 2522, 2531, 2532, 2534, 2538, 2539, 2542, 2552, 2557, 2579, 2580, 2582, 2583, 2586, 2587, 2589, 2590, 2594, 2597, 2599, 2600, 2603, 2604, 2606, 2612, 2613, 2615, 2616, 2619, 2620, 2622, 2627, 2636, 2637, 2639, 2640, 2643, 2644, 2646, 2647, 2651, 2652, 2654, 2658, 2659]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g2481
  · exact g2483
  · exact g2485
  · exact g2486
  · exact g2491
  · exact g2496
  · exact g2502
  · exact g2503
  · exact g2505
  · exact g2506
  · exact g2509
  · exact g2510
  · exact g2512
  · exact g2513
  · exact g2517
  · exact g2522
  · exact g2531
  · exact g2532
  · exact g2534
  · exact g2538
  · exact g2539
  · exact g2542
  · exact g2552
  · exact g2557
  · exact g2579
  · exact g2580
  · exact g2582
  · exact g2583
  · exact g2586
  · exact g2587
  · exact g2589
  · exact g2590
  · exact g2594
  · exact g2597
  · exact g2599
  · exact g2600
  · exact g2603
  · exact g2604
  · exact g2606
  · exact g2612
  · exact g2613
  · exact g2615
  · exact g2616
  · exact g2619
  · exact g2620
  · exact g2622
  · exact g2627
  · exact g2636
  · exact g2637
  · exact g2639
  · exact g2640
  · exact g2643
  · exact g2644
  · exact g2646
  · exact g2647
  · exact g2651
  · exact g2652
  · exact g2654
  · exact g2658
  · exact g2659
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk16
