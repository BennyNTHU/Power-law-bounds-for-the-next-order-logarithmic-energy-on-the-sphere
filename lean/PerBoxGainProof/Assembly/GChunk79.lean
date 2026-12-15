import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK11656
import PerBoxGainProof.Gains.GK11663
import PerBoxGainProof.Gains.GK11782
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11662
import PerBoxGainProof.Enclosures.TaylorBoxes.R11.T11785
import PerBoxGainProof.Floors.TAt11688
import PerBoxGainProof.Floors.TAt11689
import PerBoxGainProof.Floors.TAt11691
import PerBoxGainProof.Floors.TAt11798
import PerBoxGainProof.Floors.VAt_c078
import PerBoxGainProof.Floors.VAt_c079
import PerBoxGainProof.Floors.VBoxAt11815
import PerBoxGainProof.Floors.VBoxAt11818
namespace BoxTrial.GChunk79
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g11656 : GainClaim 40 BoxTrial.GK11656.target := BoxTrial.GK11656.gain
theorem g11659 : GainClaim 40 BoxTrial.VBox11659.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11659 (by decide +kernel)
theorem g11660 : GainClaim 40 BoxTrial.VBox11660.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11660 (by decide +kernel)
theorem g11662 : GainClaim 40 BoxTrial.T11662.target := BoxTrial.T11662.gain
theorem g11663 : GainClaim 40 BoxTrial.GK11663.target := BoxTrial.GK11663.gain
theorem g11667 : GainClaim 40 BoxTrial.VBox11667.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11667 (by decide +kernel)
theorem g11668 : GainClaim 40 BoxTrial.VBox11668.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11668 (by decide +kernel)
theorem g11670 : GainClaim 40 BoxTrial.VBox11670.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11670 (by decide +kernel)
theorem g11671 : GainClaim 40 BoxTrial.VBox11671.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11671 (by decide +kernel)
theorem g11674 : GainClaim 40 BoxTrial.VBox11674.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11674 (by decide +kernel)
theorem g11681 : GainClaim 40 BoxTrial.VBox11681.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11681 (by decide +kernel)
theorem g11682 : GainClaim 40 BoxTrial.VBox11682.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11682 (by decide +kernel)
theorem g11684 : GainClaim 40 BoxTrial.VBox11684.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11684 (by decide +kernel)
theorem g11685 : GainClaim 40 BoxTrial.VBox11685.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11685 (by decide +kernel)
theorem g11688 : GainClaim 40 BoxTrial.T11688.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11688.marginAt (by decide +kernel)
theorem g11689 : GainClaim 40 BoxTrial.T11689.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11689.marginAt (by decide +kernel)
theorem g11691 : GainClaim 40 BoxTrial.T11691.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11691.marginAt (by decide +kernel)
theorem g11696 : GainClaim 40 BoxTrial.VBox11696.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11696 (by decide +kernel)
theorem g11697 : GainClaim 40 BoxTrial.VBox11697.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11697 (by decide +kernel)
theorem g11699 : GainClaim 40 BoxTrial.VBox11699.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11699 (by decide +kernel)
theorem g11706 : GainClaim 40 BoxTrial.VBox11706.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11706 (by decide +kernel)
theorem g11708 : GainClaim 40 BoxTrial.VBox11708.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11708 (by decide +kernel)
theorem g11710 : GainClaim 40 BoxTrial.VBox11710.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c078.marginAt_11710 (by decide +kernel)
theorem g11711 : GainClaim 40 BoxTrial.VBox11711.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11711 (by decide +kernel)
theorem g11714 : GainClaim 40 BoxTrial.VBox11714.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11714 (by decide +kernel)
theorem g11715 : GainClaim 40 BoxTrial.VBox11715.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11715 (by decide +kernel)
theorem g11718 : GainClaim 40 BoxTrial.VBox11718.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11718 (by decide +kernel)
theorem g11724 : GainClaim 40 BoxTrial.VBox11724.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11724 (by decide +kernel)
theorem g11725 : GainClaim 40 BoxTrial.VBox11725.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11725 (by decide +kernel)
theorem g11728 : GainClaim 40 BoxTrial.VBox11728.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11728 (by decide +kernel)
theorem g11729 : GainClaim 40 BoxTrial.VBox11729.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11729 (by decide +kernel)
theorem g11731 : GainClaim 40 BoxTrial.VBox11731.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11731 (by decide +kernel)
theorem g11736 : GainClaim 40 BoxTrial.VBox11736.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11736 (by decide +kernel)
theorem g11737 : GainClaim 40 BoxTrial.VBox11737.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11737 (by decide +kernel)
theorem g11739 : GainClaim 40 BoxTrial.VBox11739.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11739 (by decide +kernel)
theorem g11747 : GainClaim 40 BoxTrial.VBox11747.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11747 (by decide +kernel)
theorem g11761 : GainClaim 40 BoxTrial.VBox11761.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11761 (by decide +kernel)
theorem g11762 : GainClaim 40 BoxTrial.VBox11762.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11762 (by decide +kernel)
theorem g11764 : GainClaim 40 BoxTrial.VBox11764.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11764 (by decide +kernel)
theorem g11765 : GainClaim 40 BoxTrial.VBox11765.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11765 (by decide +kernel)
theorem g11768 : GainClaim 40 BoxTrial.VBox11768.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11768 (by decide +kernel)
theorem g11774 : GainClaim 40 BoxTrial.VBox11774.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11774 (by decide +kernel)
theorem g11782 : GainClaim 40 BoxTrial.GK11782.target := BoxTrial.GK11782.gain
theorem g11783 : GainClaim 40 BoxTrial.VBox11783.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11783 (by decide +kernel)
theorem g11785 : GainClaim 40 BoxTrial.T11785.target := BoxTrial.T11785.gain
theorem g11798 : GainClaim 40 BoxTrial.T11798.target := gainClaim_of_at (by norm_num) BoxTrial.TAt11798.marginAt (by decide +kernel)
theorem g11815 : GainClaim 40 BoxTrial.VBoxAt11815.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt11815.marginAt (by decide +kernel)
theorem g11816 : GainClaim 40 BoxTrial.VBox11816.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11816 (by decide +kernel)
theorem g11818 : GainClaim 40 BoxTrial.VBoxAt11818.target := gainClaim_of_at (by norm_num) BoxTrial.VBoxAt11818.marginAt (by decide +kernel)
theorem g11819 : GainClaim 40 BoxTrial.VBox11819.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11819 (by decide +kernel)
theorem g11822 : GainClaim 40 BoxTrial.VBox11822.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11822 (by decide +kernel)
theorem g11823 : GainClaim 40 BoxTrial.VBox11823.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11823 (by decide +kernel)
theorem g11825 : GainClaim 40 BoxTrial.VBox11825.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11825 (by decide +kernel)
theorem g11826 : GainClaim 40 BoxTrial.VBox11826.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11826 (by decide +kernel)
theorem g11830 : GainClaim 40 BoxTrial.VBox11830.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11830 (by decide +kernel)
theorem g11832 : GainClaim 40 BoxTrial.VBox11832.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11832 (by decide +kernel)
theorem g11833 : GainClaim 40 BoxTrial.VBox11833.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11833 (by decide +kernel)
theorem g11835 : GainClaim 40 BoxTrial.VBox11835.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11835 (by decide +kernel)
theorem g11837 : GainClaim 40 BoxTrial.VBox11837.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11837 (by decide +kernel)
theorem g11838 : GainClaim 40 BoxTrial.VBox11838.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c079.marginAt_11838 (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.GK11656.target, BoxTrial.VBox11659.target, BoxTrial.VBox11660.target, BoxTrial.T11662.target, BoxTrial.GK11663.target, BoxTrial.VBox11667.target, BoxTrial.VBox11668.target, BoxTrial.VBox11670.target, BoxTrial.VBox11671.target, BoxTrial.VBox11674.target, BoxTrial.VBox11681.target, BoxTrial.VBox11682.target, BoxTrial.VBox11684.target, BoxTrial.VBox11685.target, BoxTrial.T11688.target, BoxTrial.T11689.target, BoxTrial.T11691.target, BoxTrial.VBox11696.target, BoxTrial.VBox11697.target, BoxTrial.VBox11699.target, BoxTrial.VBox11706.target, BoxTrial.VBox11708.target, BoxTrial.VBox11710.target, BoxTrial.VBox11711.target, BoxTrial.VBox11714.target, BoxTrial.VBox11715.target, BoxTrial.VBox11718.target, BoxTrial.VBox11724.target, BoxTrial.VBox11725.target, BoxTrial.VBox11728.target, BoxTrial.VBox11729.target, BoxTrial.VBox11731.target, BoxTrial.VBox11736.target, BoxTrial.VBox11737.target, BoxTrial.VBox11739.target, BoxTrial.VBox11747.target, BoxTrial.VBox11761.target, BoxTrial.VBox11762.target, BoxTrial.VBox11764.target, BoxTrial.VBox11765.target, BoxTrial.VBox11768.target, BoxTrial.VBox11774.target, BoxTrial.GK11782.target, BoxTrial.VBox11783.target, BoxTrial.T11785.target, BoxTrial.T11798.target, BoxTrial.VBoxAt11815.target, BoxTrial.VBox11816.target, BoxTrial.VBoxAt11818.target, BoxTrial.VBox11819.target, BoxTrial.VBox11822.target, BoxTrial.VBox11823.target, BoxTrial.VBox11825.target, BoxTrial.VBox11826.target, BoxTrial.VBox11830.target, BoxTrial.VBox11832.target, BoxTrial.VBox11833.target, BoxTrial.VBox11835.target, BoxTrial.VBox11837.target, BoxTrial.VBox11838.target]
def select (n : ℕ) : Option (Fin 60) := if n < 11729 then (if n < 11689 then (if n < 11670 then (if n < 11662 then (if n < 11659 then (if n = 11656 then some 0 else none) else (if n < 11660 then (if n = 11659 then some 1 else none) else (if n = 11660 then some 2 else none))) else (if n < 11667 then (if n < 11663 then (if n = 11662 then some 3 else none) else (if n = 11663 then some 4 else none)) else (if n < 11668 then (if n = 11667 then some 5 else none) else (if n = 11668 then some 6 else none)))) else (if n < 11682 then (if n < 11674 then (if n < 11671 then (if n = 11670 then some 7 else none) else (if n = 11671 then some 8 else none)) else (if n < 11681 then (if n = 11674 then some 9 else none) else (if n = 11681 then some 10 else none))) else (if n < 11685 then (if n < 11684 then (if n = 11682 then some 11 else none) else (if n = 11684 then some 12 else none)) else (if n < 11688 then (if n = 11685 then some 13 else none) else (if n = 11688 then some 14 else none))))) else (if n < 11710 then (if n < 11697 then (if n < 11691 then (if n = 11689 then some 15 else none) else (if n < 11696 then (if n = 11691 then some 16 else none) else (if n = 11696 then some 17 else none))) else (if n < 11706 then (if n < 11699 then (if n = 11697 then some 18 else none) else (if n = 11699 then some 19 else none)) else (if n < 11708 then (if n = 11706 then some 20 else none) else (if n = 11708 then some 21 else none)))) else (if n < 11718 then (if n < 11714 then (if n < 11711 then (if n = 11710 then some 22 else none) else (if n = 11711 then some 23 else none)) else (if n < 11715 then (if n = 11714 then some 24 else none) else (if n = 11715 then some 25 else none))) else (if n < 11725 then (if n < 11724 then (if n = 11718 then some 26 else none) else (if n = 11724 then some 27 else none)) else (if n < 11728 then (if n = 11725 then some 28 else none) else (if n = 11728 then some 29 else none)))))) else (if n < 11798 then (if n < 11762 then (if n < 11737 then (if n < 11731 then (if n = 11729 then some 30 else none) else (if n < 11736 then (if n = 11731 then some 31 else none) else (if n = 11736 then some 32 else none))) else (if n < 11747 then (if n < 11739 then (if n = 11737 then some 33 else none) else (if n = 11739 then some 34 else none)) else (if n < 11761 then (if n = 11747 then some 35 else none) else (if n = 11761 then some 36 else none)))) else (if n < 11774 then (if n < 11765 then (if n < 11764 then (if n = 11762 then some 37 else none) else (if n = 11764 then some 38 else none)) else (if n < 11768 then (if n = 11765 then some 39 else none) else (if n = 11768 then some 40 else none))) else (if n < 11783 then (if n < 11782 then (if n = 11774 then some 41 else none) else (if n = 11782 then some 42 else none)) else (if n < 11785 then (if n = 11783 then some 43 else none) else (if n = 11785 then some 44 else none))))) else (if n < 11825 then (if n < 11818 then (if n < 11815 then (if n = 11798 then some 45 else none) else (if n < 11816 then (if n = 11815 then some 46 else none) else (if n = 11816 then some 47 else none))) else (if n < 11822 then (if n < 11819 then (if n = 11818 then some 48 else none) else (if n = 11819 then some 49 else none)) else (if n < 11823 then (if n = 11822 then some 50 else none) else (if n = 11823 then some 51 else none)))) else (if n < 11833 then (if n < 11830 then (if n < 11826 then (if n = 11825 then some 52 else none) else (if n = 11826 then some 53 else none)) else (if n < 11832 then (if n = 11830 then some 54 else none) else (if n = 11832 then some 55 else none))) else (if n < 11837 then (if n < 11835 then (if n = 11833 then some 56 else none) else (if n = 11835 then some 57 else none)) else (if n < 11838 then (if n = 11837 then some 58 else none) else (if n = 11838 then some 59 else none))))))
def rows : List ℕ := [11656, 11659, 11660, 11662, 11663, 11667, 11668, 11670, 11671, 11674, 11681, 11682, 11684, 11685, 11688, 11689, 11691, 11696, 11697, 11699, 11706, 11708, 11710, 11711, 11714, 11715, 11718, 11724, 11725, 11728, 11729, 11731, 11736, 11737, 11739, 11747, 11761, 11762, 11764, 11765, 11768, 11774, 11782, 11783, 11785, 11798, 11815, 11816, 11818, 11819, 11822, 11823, 11825, 11826, 11830, 11832, 11833, 11835, 11837, 11838]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g11656
  · exact g11659
  · exact g11660
  · exact g11662
  · exact g11663
  · exact g11667
  · exact g11668
  · exact g11670
  · exact g11671
  · exact g11674
  · exact g11681
  · exact g11682
  · exact g11684
  · exact g11685
  · exact g11688
  · exact g11689
  · exact g11691
  · exact g11696
  · exact g11697
  · exact g11699
  · exact g11706
  · exact g11708
  · exact g11710
  · exact g11711
  · exact g11714
  · exact g11715
  · exact g11718
  · exact g11724
  · exact g11725
  · exact g11728
  · exact g11729
  · exact g11731
  · exact g11736
  · exact g11737
  · exact g11739
  · exact g11747
  · exact g11761
  · exact g11762
  · exact g11764
  · exact g11765
  · exact g11768
  · exact g11774
  · exact g11782
  · exact g11783
  · exact g11785
  · exact g11798
  · exact g11815
  · exact g11816
  · exact g11818
  · exact g11819
  · exact g11822
  · exact g11823
  · exact g11825
  · exact g11826
  · exact g11830
  · exact g11832
  · exact g11833
  · exact g11835
  · exact g11837
  · exact g11838
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk79
