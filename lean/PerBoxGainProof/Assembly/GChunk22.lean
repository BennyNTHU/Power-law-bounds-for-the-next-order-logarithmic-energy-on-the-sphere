import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Floors.VAt_c023
import PerBoxGainProof.Floors.VAt_c024
import PerBoxGainProof.Gains.VK3450
import PerBoxGainProof.Gains.VK3453
import PerBoxGainProof.Gains.VK3475
import PerBoxGainProof.Gains.VK3476
import PerBoxGainProof.Gains.VK3481
import PerBoxGainProof.Gains.VK3484
import PerBoxGainProof.Gains.VK3490
import PerBoxGainProof.Gains.VK3491
import PerBoxGainProof.Gains.VK3496
import PerBoxGainProof.Gains.VK3499
namespace BoxTrial.GChunk22
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g3450 : GainClaim 40 BoxTrial.VK3450.target := BoxTrial.VK3450.gain
theorem g3451 : GainClaim 40 BoxTrial.VBox3451.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3451 (by decide +kernel)
theorem g3453 : GainClaim 40 BoxTrial.VK3453.target := BoxTrial.VK3453.gain
theorem g3454 : GainClaim 40 BoxTrial.VBox3454.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3454 (by decide +kernel)
theorem g3458 : GainClaim 40 BoxTrial.VBox3458.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3458 (by decide +kernel)
theorem g3459 : GainClaim 40 BoxTrial.VBox3459.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3459 (by decide +kernel)
theorem g3461 : GainClaim 40 BoxTrial.VBox3461.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3461 (by decide +kernel)
theorem g3462 : GainClaim 40 BoxTrial.VBox3462.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3462 (by decide +kernel)
theorem g3465 : GainClaim 40 BoxTrial.VBox3465.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3465 (by decide +kernel)
theorem g3466 : GainClaim 40 BoxTrial.VBox3466.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3466 (by decide +kernel)
theorem g3468 : GainClaim 40 BoxTrial.VBox3468.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3468 (by decide +kernel)
theorem g3469 : GainClaim 40 BoxTrial.VBox3469.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3469 (by decide +kernel)
theorem g3475 : GainClaim 40 BoxTrial.VK3475.target := BoxTrial.VK3475.gain
theorem g3476 : GainClaim 40 BoxTrial.VK3476.target := BoxTrial.VK3476.gain
theorem g3477 : GainClaim 40 BoxTrial.VBox3477.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3477 (by decide +kernel)
theorem g3481 : GainClaim 40 BoxTrial.VK3481.target := BoxTrial.VK3481.gain
theorem g3482 : GainClaim 40 BoxTrial.VBox3482.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3482 (by decide +kernel)
theorem g3484 : GainClaim 40 BoxTrial.VK3484.target := BoxTrial.VK3484.gain
theorem g3485 : GainClaim 40 BoxTrial.VBox3485.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3485 (by decide +kernel)
theorem g3486 : GainClaim 40 BoxTrial.VBox3486.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3486 (by decide +kernel)
theorem g3490 : GainClaim 40 BoxTrial.VK3490.target := BoxTrial.VK3490.gain
theorem g3491 : GainClaim 40 BoxTrial.VK3491.target := BoxTrial.VK3491.gain
theorem g3492 : GainClaim 40 BoxTrial.VBox3492.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3492 (by decide +kernel)
theorem g3496 : GainClaim 40 BoxTrial.VK3496.target := BoxTrial.VK3496.gain
theorem g3497 : GainClaim 40 BoxTrial.VBox3497.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3497 (by decide +kernel)
theorem g3499 : GainClaim 40 BoxTrial.VK3499.target := BoxTrial.VK3499.gain
theorem g3500 : GainClaim 40 BoxTrial.VBox3500.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3500 (by decide +kernel)
theorem g3502 : GainClaim 40 BoxTrial.VBox3502.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3502 (by decide +kernel)
theorem g3503 : GainClaim 40 BoxTrial.VBox3503.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3503 (by decide +kernel)
theorem g3507 : GainClaim 40 BoxTrial.VBox3507.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3507 (by decide +kernel)
theorem g3508 : GainClaim 40 BoxTrial.VBox3508.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3508 (by decide +kernel)
theorem g3510 : GainClaim 40 BoxTrial.VBox3510.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3510 (by decide +kernel)
theorem g3511 : GainClaim 40 BoxTrial.VBox3511.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3511 (by decide +kernel)
theorem g3514 : GainClaim 40 BoxTrial.VBox3514.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3514 (by decide +kernel)
theorem g3515 : GainClaim 40 BoxTrial.VBox3515.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3515 (by decide +kernel)
theorem g3518 : GainClaim 40 BoxTrial.VBox3518.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3518 (by decide +kernel)
theorem g3519 : GainClaim 40 BoxTrial.VBox3519.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3519 (by decide +kernel)
theorem g3521 : GainClaim 40 BoxTrial.VBox3521.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3521 (by decide +kernel)
theorem g3522 : GainClaim 40 BoxTrial.VBox3522.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3522 (by decide +kernel)
theorem g3529 : GainClaim 40 BoxTrial.VBox3529.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3529 (by decide +kernel)
theorem g3530 : GainClaim 40 BoxTrial.VBox3530.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c023.marginAt_3530 (by decide +kernel)
theorem g3532 : GainClaim 40 BoxTrial.VBox3532.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3532 (by decide +kernel)
theorem g3533 : GainClaim 40 BoxTrial.VBox3533.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3533 (by decide +kernel)
theorem g3536 : GainClaim 40 BoxTrial.VBox3536.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3536 (by decide +kernel)
theorem g3537 : GainClaim 40 BoxTrial.VBox3537.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3537 (by decide +kernel)
theorem g3539 : GainClaim 40 BoxTrial.VBox3539.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3539 (by decide +kernel)
theorem g3540 : GainClaim 40 BoxTrial.VBox3540.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3540 (by decide +kernel)
theorem g3544 : GainClaim 40 BoxTrial.VBox3544.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3544 (by decide +kernel)
theorem g3545 : GainClaim 40 BoxTrial.VBox3545.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3545 (by decide +kernel)
theorem g3547 : GainClaim 40 BoxTrial.VBox3547.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3547 (by decide +kernel)
theorem g3548 : GainClaim 40 BoxTrial.VBox3548.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3548 (by decide +kernel)
theorem g3551 : GainClaim 40 BoxTrial.VBox3551.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3551 (by decide +kernel)
theorem g3552 : GainClaim 40 BoxTrial.VBox3552.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3552 (by decide +kernel)
theorem g3554 : GainClaim 40 BoxTrial.VBox3554.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3554 (by decide +kernel)
theorem g3556 : GainClaim 40 BoxTrial.VBox3556.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3556 (by decide +kernel)
theorem g3557 : GainClaim 40 BoxTrial.VBox3557.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3557 (by decide +kernel)
theorem g3562 : GainClaim 40 BoxTrial.VBox3562.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3562 (by decide +kernel)
theorem g3563 : GainClaim 40 BoxTrial.VBox3563.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3563 (by decide +kernel)
theorem g3565 : GainClaim 40 BoxTrial.VBox3565.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3565 (by decide +kernel)
theorem g3567 : GainClaim 40 BoxTrial.VBox3567.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c024.marginAt_3567 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VK3450.target, BoxTrial.VBox3451.target, BoxTrial.VK3453.target, BoxTrial.VBox3454.target, BoxTrial.VBox3458.target, BoxTrial.VBox3459.target, BoxTrial.VBox3461.target, BoxTrial.VBox3462.target, BoxTrial.VBox3465.target, BoxTrial.VBox3466.target, BoxTrial.VBox3468.target, BoxTrial.VBox3469.target, BoxTrial.VK3475.target, BoxTrial.VK3476.target, BoxTrial.VBox3477.target, BoxTrial.VK3481.target, BoxTrial.VBox3482.target, BoxTrial.VK3484.target, BoxTrial.VBox3485.target, BoxTrial.VBox3486.target, BoxTrial.VK3490.target, BoxTrial.VK3491.target, BoxTrial.VBox3492.target, BoxTrial.VK3496.target, BoxTrial.VBox3497.target, BoxTrial.VK3499.target, BoxTrial.VBox3500.target, BoxTrial.VBox3502.target, BoxTrial.VBox3503.target, BoxTrial.VBox3507.target, BoxTrial.VBox3508.target, BoxTrial.VBox3510.target, BoxTrial.VBox3511.target, BoxTrial.VBox3514.target, BoxTrial.VBox3515.target, BoxTrial.VBox3518.target, BoxTrial.VBox3519.target, BoxTrial.VBox3521.target, BoxTrial.VBox3522.target, BoxTrial.VBox3529.target, BoxTrial.VBox3530.target, BoxTrial.VBox3532.target, BoxTrial.VBox3533.target, BoxTrial.VBox3536.target, BoxTrial.VBox3537.target, BoxTrial.VBox3539.target, BoxTrial.VBox3540.target, BoxTrial.VBox3544.target, BoxTrial.VBox3545.target, BoxTrial.VBox3547.target, BoxTrial.VBox3548.target, BoxTrial.VBox3551.target, BoxTrial.VBox3552.target, BoxTrial.VBox3554.target, BoxTrial.VBox3556.target, BoxTrial.VBox3557.target, BoxTrial.VBox3562.target, BoxTrial.VBox3563.target, BoxTrial.VBox3565.target, BoxTrial.VBox3567.target]
def select (n : ℕ) : Option (Fin 60) := if n < 3508 then (if n < 3481 then (if n < 3462 then (if n < 3454 then (if n < 3451 then (if n = 3450 then some 0 else none) else (if n < 3453 then (if n = 3451 then some 1 else none) else (if n = 3453 then some 2 else none))) else (if n < 3459 then (if n < 3458 then (if n = 3454 then some 3 else none) else (if n = 3458 then some 4 else none)) else (if n < 3461 then (if n = 3459 then some 5 else none) else (if n = 3461 then some 6 else none)))) else (if n < 3469 then (if n < 3466 then (if n < 3465 then (if n = 3462 then some 7 else none) else (if n = 3465 then some 8 else none)) else (if n < 3468 then (if n = 3466 then some 9 else none) else (if n = 3468 then some 10 else none))) else (if n < 3476 then (if n < 3475 then (if n = 3469 then some 11 else none) else (if n = 3475 then some 12 else none)) else (if n < 3477 then (if n = 3476 then some 13 else none) else (if n = 3477 then some 14 else none))))) else (if n < 3492 then (if n < 3485 then (if n < 3482 then (if n = 3481 then some 15 else none) else (if n < 3484 then (if n = 3482 then some 16 else none) else (if n = 3484 then some 17 else none))) else (if n < 3490 then (if n < 3486 then (if n = 3485 then some 18 else none) else (if n = 3486 then some 19 else none)) else (if n < 3491 then (if n = 3490 then some 20 else none) else (if n = 3491 then some 21 else none)))) else (if n < 3500 then (if n < 3497 then (if n < 3496 then (if n = 3492 then some 22 else none) else (if n = 3496 then some 23 else none)) else (if n < 3499 then (if n = 3497 then some 24 else none) else (if n = 3499 then some 25 else none))) else (if n < 3503 then (if n < 3502 then (if n = 3500 then some 26 else none) else (if n = 3502 then some 27 else none)) else (if n < 3507 then (if n = 3503 then some 28 else none) else (if n = 3507 then some 29 else none)))))) else (if n < 3539 then (if n < 3521 then (if n < 3514 then (if n < 3510 then (if n = 3508 then some 30 else none) else (if n < 3511 then (if n = 3510 then some 31 else none) else (if n = 3511 then some 32 else none))) else (if n < 3518 then (if n < 3515 then (if n = 3514 then some 33 else none) else (if n = 3515 then some 34 else none)) else (if n < 3519 then (if n = 3518 then some 35 else none) else (if n = 3519 then some 36 else none)))) else (if n < 3532 then (if n < 3529 then (if n < 3522 then (if n = 3521 then some 37 else none) else (if n = 3522 then some 38 else none)) else (if n < 3530 then (if n = 3529 then some 39 else none) else (if n = 3530 then some 40 else none))) else (if n < 3536 then (if n < 3533 then (if n = 3532 then some 41 else none) else (if n = 3533 then some 42 else none)) else (if n < 3537 then (if n = 3536 then some 43 else none) else (if n = 3537 then some 44 else none))))) else (if n < 3552 then (if n < 3545 then (if n < 3540 then (if n = 3539 then some 45 else none) else (if n < 3544 then (if n = 3540 then some 46 else none) else (if n = 3544 then some 47 else none))) else (if n < 3548 then (if n < 3547 then (if n = 3545 then some 48 else none) else (if n = 3547 then some 49 else none)) else (if n < 3551 then (if n = 3548 then some 50 else none) else (if n = 3551 then some 51 else none)))) else (if n < 3562 then (if n < 3556 then (if n < 3554 then (if n = 3552 then some 52 else none) else (if n = 3554 then some 53 else none)) else (if n < 3557 then (if n = 3556 then some 54 else none) else (if n = 3557 then some 55 else none))) else (if n < 3565 then (if n < 3563 then (if n = 3562 then some 56 else none) else (if n = 3563 then some 57 else none)) else (if n < 3567 then (if n = 3565 then some 58 else none) else (if n = 3567 then some 59 else none))))))
def rows : List ℕ := [3450, 3451, 3453, 3454, 3458, 3459, 3461, 3462, 3465, 3466, 3468, 3469, 3475, 3476, 3477, 3481, 3482, 3484, 3485, 3486, 3490, 3491, 3492, 3496, 3497, 3499, 3500, 3502, 3503, 3507, 3508, 3510, 3511, 3514, 3515, 3518, 3519, 3521, 3522, 3529, 3530, 3532, 3533, 3536, 3537, 3539, 3540, 3544, 3545, 3547, 3548, 3551, 3552, 3554, 3556, 3557, 3562, 3563, 3565, 3567]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g3450
  · exact g3451
  · exact g3453
  · exact g3454
  · exact g3458
  · exact g3459
  · exact g3461
  · exact g3462
  · exact g3465
  · exact g3466
  · exact g3468
  · exact g3469
  · exact g3475
  · exact g3476
  · exact g3477
  · exact g3481
  · exact g3482
  · exact g3484
  · exact g3485
  · exact g3486
  · exact g3490
  · exact g3491
  · exact g3492
  · exact g3496
  · exact g3497
  · exact g3499
  · exact g3500
  · exact g3502
  · exact g3503
  · exact g3507
  · exact g3508
  · exact g3510
  · exact g3511
  · exact g3514
  · exact g3515
  · exact g3518
  · exact g3519
  · exact g3521
  · exact g3522
  · exact g3529
  · exact g3530
  · exact g3532
  · exact g3533
  · exact g3536
  · exact g3537
  · exact g3539
  · exact g3540
  · exact g3544
  · exact g3545
  · exact g3547
  · exact g3548
  · exact g3551
  · exact g3552
  · exact g3554
  · exact g3556
  · exact g3557
  · exact g3562
  · exact g3563
  · exact g3565
  · exact g3567
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk22
