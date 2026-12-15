import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK10666
import PerBoxGainProof.Gains.GK10690
import PerBoxGainProof.Gains.GK10750
import PerBoxGainProof.Gains.GK10768
import PerBoxGainProof.Gains.GK10771
import PerBoxGainProof.Gains.QKT10745
import PerBoxGainProof.Gains.QKT10747
import PerBoxGainProof.Gains.QKT10749
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10669
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10677
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10684
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10694
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10706
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10714
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10721
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10730
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10737
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10753
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10760
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10778
import PerBoxGainProof.Floors.TAt10663
import PerBoxGainProof.Floors.TAt10670
import PerBoxGainProof.Floors.TAt10674
import PerBoxGainProof.Floors.TAt10676
import PerBoxGainProof.Floors.TAt10680
import PerBoxGainProof.Floors.TAt10681
import PerBoxGainProof.Floors.TAt10683
import PerBoxGainProof.Floors.TAt10687
import PerBoxGainProof.Floors.TAt10689
import PerBoxGainProof.Floors.TAt10693
import PerBoxGainProof.Floors.TAt10696
import PerBoxGainProof.Floors.TAt10697
import PerBoxGainProof.Floors.TAt10705
import PerBoxGainProof.Floors.TAt10708
import PerBoxGainProof.Floors.TAt10709
import PerBoxGainProof.Floors.TAt10713
import PerBoxGainProof.Floors.TAt10716
import PerBoxGainProof.Floors.TAt10717
import PerBoxGainProof.Floors.TAt10720
import PerBoxGainProof.Floors.TAt10723
import PerBoxGainProof.Floors.TAt10724
import PerBoxGainProof.Floors.TAt10729
import PerBoxGainProof.Floors.TAt10732
import PerBoxGainProof.Floors.TAt10733
import PerBoxGainProof.Floors.TAt10736
import PerBoxGainProof.Floors.TAt10739
import PerBoxGainProof.Floors.TAt10740
import PerBoxGainProof.Floors.TAt10744
import PerBoxGainProof.Floors.TAt10755
import PerBoxGainProof.Floors.TAt10756
import PerBoxGainProof.Floors.TAt10759
import PerBoxGainProof.Floors.TAt10762
import PerBoxGainProof.Floors.TAt10763
import PerBoxGainProof.Floors.TAt10769
import PerBoxGainProof.Floors.TAt10779
import PerBoxGainProof.Floors.TAt10781
import PerBoxGainProof.Floors.VAt_c077
namespace BoxTrial.GChunk72
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g10662 : GainClaim 40 BoxTrial.VBox10662.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10662 (by decide +kernel)
theorem g10663 : GainClaim 40 BoxTrial.T10663.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10663.marginAt (by decide +kernel)
theorem g10666 : GainClaim 40 BoxTrial.GK10666.target := BoxTrial.GK10666.gain
theorem g10667 : GainClaim 40 BoxTrial.VBox10667.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10667 (by decide +kernel)
theorem g10669 : GainClaim 40 BoxTrial.T10669.target := BoxTrial.T10669.gain
theorem g10670 : GainClaim 40 BoxTrial.T10670.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10670.marginAt (by decide +kernel)
theorem g10674 : GainClaim 40 BoxTrial.T10674.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10674.marginAt (by decide +kernel)
theorem g10676 : GainClaim 40 BoxTrial.T10676.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10676.marginAt (by decide +kernel)
theorem g10677 : GainClaim 40 BoxTrial.T10677.target := BoxTrial.T10677.gain
theorem g10680 : GainClaim 40 BoxTrial.T10680.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10680.marginAt (by decide +kernel)
theorem g10681 : GainClaim 40 BoxTrial.T10681.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10681.marginAt (by decide +kernel)
theorem g10683 : GainClaim 40 BoxTrial.T10683.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10683.marginAt (by decide +kernel)
theorem g10684 : GainClaim 40 BoxTrial.T10684.target := BoxTrial.T10684.gain
theorem g10687 : GainClaim 40 BoxTrial.T10687.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10687.marginAt (by decide +kernel)
theorem g10689 : GainClaim 40 BoxTrial.T10689.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10689.marginAt (by decide +kernel)
theorem g10690 : GainClaim 40 BoxTrial.GK10690.target := BoxTrial.GK10690.gain
theorem g10693 : GainClaim 40 BoxTrial.T10693.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10693.marginAt (by decide +kernel)
theorem g10694 : GainClaim 40 BoxTrial.T10694.target := BoxTrial.T10694.gain
theorem g10696 : GainClaim 40 BoxTrial.T10696.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10696.marginAt (by decide +kernel)
theorem g10697 : GainClaim 40 BoxTrial.T10697.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10697.marginAt (by decide +kernel)
theorem g10705 : GainClaim 40 BoxTrial.T10705.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10705.marginAt (by decide +kernel)
theorem g10706 : GainClaim 40 BoxTrial.T10706.target := BoxTrial.T10706.gain
theorem g10708 : GainClaim 40 BoxTrial.T10708.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10708.marginAt (by decide +kernel)
theorem g10709 : GainClaim 40 BoxTrial.T10709.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10709.marginAt (by decide +kernel)
theorem g10713 : GainClaim 40 BoxTrial.T10713.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10713.marginAt (by decide +kernel)
theorem g10714 : GainClaim 40 BoxTrial.T10714.target := BoxTrial.T10714.gain
theorem g10716 : GainClaim 40 BoxTrial.T10716.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10716.marginAt (by decide +kernel)
theorem g10717 : GainClaim 40 BoxTrial.T10717.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10717.marginAt (by decide +kernel)
theorem g10720 : GainClaim 40 BoxTrial.T10720.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10720.marginAt (by decide +kernel)
theorem g10721 : GainClaim 40 BoxTrial.T10721.target := BoxTrial.T10721.gain
theorem g10723 : GainClaim 40 BoxTrial.T10723.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10723.marginAt (by decide +kernel)
theorem g10724 : GainClaim 40 BoxTrial.T10724.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10724.marginAt (by decide +kernel)
theorem g10729 : GainClaim 40 BoxTrial.T10729.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10729.marginAt (by decide +kernel)
theorem g10730 : GainClaim 40 BoxTrial.T10730.target := BoxTrial.T10730.gain
theorem g10732 : GainClaim 40 BoxTrial.T10732.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10732.marginAt (by decide +kernel)
theorem g10733 : GainClaim 40 BoxTrial.T10733.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10733.marginAt (by decide +kernel)
theorem g10736 : GainClaim 40 BoxTrial.T10736.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10736.marginAt (by decide +kernel)
theorem g10737 : GainClaim 40 BoxTrial.T10737.target := BoxTrial.T10737.gain
theorem g10739 : GainClaim 40 BoxTrial.T10739.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10739.marginAt (by decide +kernel)
theorem g10740 : GainClaim 40 BoxTrial.T10740.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10740.marginAt (by decide +kernel)
theorem g10744 : GainClaim 40 BoxTrial.T10744.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10744.marginAt (by decide +kernel)
theorem g10745 : GainClaim 40 BoxTrial.QKT10745.target := BoxTrial.QKT10745.gain
theorem g10747 : GainClaim 40 BoxTrial.QKT10747.target := BoxTrial.QKT10747.gain
theorem g10749 : GainClaim 40 BoxTrial.QKT10749.target := BoxTrial.QKT10749.gain
theorem g10750 : GainClaim 40 BoxTrial.GK10750.target := BoxTrial.GK10750.gain
theorem g10753 : GainClaim 40 BoxTrial.T10753.target := BoxTrial.T10753.gain
theorem g10755 : GainClaim 40 BoxTrial.T10755.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10755.marginAt (by decide +kernel)
theorem g10756 : GainClaim 40 BoxTrial.T10756.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10756.marginAt (by decide +kernel)
theorem g10759 : GainClaim 40 BoxTrial.T10759.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10759.marginAt (by decide +kernel)
theorem g10760 : GainClaim 40 BoxTrial.T10760.target := BoxTrial.T10760.gain
theorem g10762 : GainClaim 40 BoxTrial.T10762.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10762.marginAt (by decide +kernel)
theorem g10763 : GainClaim 40 BoxTrial.T10763.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10763.marginAt (by decide +kernel)
theorem g10768 : GainClaim 40 BoxTrial.GK10768.target := BoxTrial.GK10768.gain
theorem g10769 : GainClaim 40 BoxTrial.T10769.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10769.marginAt (by decide +kernel)
theorem g10771 : GainClaim 40 BoxTrial.GK10771.target := BoxTrial.GK10771.gain
theorem g10773 : GainClaim 40 BoxTrial.VBox10773.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10773 (by decide +kernel)
theorem g10774 : GainClaim 40 BoxTrial.VBox10774.target := gainClaim_of_at (by norm_num) BoxTrial.VAt_c077.marginAt_10774 (by decide +kernel)
theorem g10778 : GainClaim 40 BoxTrial.T10778.target := BoxTrial.T10778.gain
theorem g10779 : GainClaim 40 BoxTrial.T10779.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10779.marginAt (by decide +kernel)
theorem g10781 : GainClaim 40 BoxTrial.T10781.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10781.marginAt (by decide +kernel)
def boxes : Fin 60 → Box := ![BoxTrial.VBox10662.target, BoxTrial.T10663.target, BoxTrial.GK10666.target, BoxTrial.VBox10667.target, BoxTrial.T10669.target, BoxTrial.T10670.target, BoxTrial.T10674.target, BoxTrial.T10676.target, BoxTrial.T10677.target, BoxTrial.T10680.target, BoxTrial.T10681.target, BoxTrial.T10683.target, BoxTrial.T10684.target, BoxTrial.T10687.target, BoxTrial.T10689.target, BoxTrial.GK10690.target, BoxTrial.T10693.target, BoxTrial.T10694.target, BoxTrial.T10696.target, BoxTrial.T10697.target, BoxTrial.T10705.target, BoxTrial.T10706.target, BoxTrial.T10708.target, BoxTrial.T10709.target, BoxTrial.T10713.target, BoxTrial.T10714.target, BoxTrial.T10716.target, BoxTrial.T10717.target, BoxTrial.T10720.target, BoxTrial.T10721.target, BoxTrial.T10723.target, BoxTrial.T10724.target, BoxTrial.T10729.target, BoxTrial.T10730.target, BoxTrial.T10732.target, BoxTrial.T10733.target, BoxTrial.T10736.target, BoxTrial.T10737.target, BoxTrial.T10739.target, BoxTrial.T10740.target, BoxTrial.T10744.target, BoxTrial.QKT10745.target, BoxTrial.QKT10747.target, BoxTrial.QKT10749.target, BoxTrial.GK10750.target, BoxTrial.T10753.target, BoxTrial.T10755.target, BoxTrial.T10756.target, BoxTrial.T10759.target, BoxTrial.T10760.target, BoxTrial.T10762.target, BoxTrial.T10763.target, BoxTrial.GK10768.target, BoxTrial.T10769.target, BoxTrial.GK10771.target, BoxTrial.VBox10773.target, BoxTrial.VBox10774.target, BoxTrial.T10778.target, BoxTrial.T10779.target, BoxTrial.T10781.target]
def select (n : ℕ) : Option (Fin 60) := if n < 10723 then (if n < 10690 then (if n < 10676 then (if n < 10667 then (if n < 10663 then (if n = 10662 then some 0 else none) else (if n < 10666 then (if n = 10663 then some 1 else none) else (if n = 10666 then some 2 else none))) else (if n < 10670 then (if n < 10669 then (if n = 10667 then some 3 else none) else (if n = 10669 then some 4 else none)) else (if n < 10674 then (if n = 10670 then some 5 else none) else (if n = 10674 then some 6 else none)))) else (if n < 10683 then (if n < 10680 then (if n < 10677 then (if n = 10676 then some 7 else none) else (if n = 10677 then some 8 else none)) else (if n < 10681 then (if n = 10680 then some 9 else none) else (if n = 10681 then some 10 else none))) else (if n < 10687 then (if n < 10684 then (if n = 10683 then some 11 else none) else (if n = 10684 then some 12 else none)) else (if n < 10689 then (if n = 10687 then some 13 else none) else (if n = 10689 then some 14 else none))))) else (if n < 10708 then (if n < 10696 then (if n < 10693 then (if n = 10690 then some 15 else none) else (if n < 10694 then (if n = 10693 then some 16 else none) else (if n = 10694 then some 17 else none))) else (if n < 10705 then (if n < 10697 then (if n = 10696 then some 18 else none) else (if n = 10697 then some 19 else none)) else (if n < 10706 then (if n = 10705 then some 20 else none) else (if n = 10706 then some 21 else none)))) else (if n < 10716 then (if n < 10713 then (if n < 10709 then (if n = 10708 then some 22 else none) else (if n = 10709 then some 23 else none)) else (if n < 10714 then (if n = 10713 then some 24 else none) else (if n = 10714 then some 25 else none))) else (if n < 10720 then (if n < 10717 then (if n = 10716 then some 26 else none) else (if n = 10717 then some 27 else none)) else (if n < 10721 then (if n = 10720 then some 28 else none) else (if n = 10721 then some 29 else none)))))) else (if n < 10753 then (if n < 10737 then (if n < 10730 then (if n < 10724 then (if n = 10723 then some 30 else none) else (if n < 10729 then (if n = 10724 then some 31 else none) else (if n = 10729 then some 32 else none))) else (if n < 10733 then (if n < 10732 then (if n = 10730 then some 33 else none) else (if n = 10732 then some 34 else none)) else (if n < 10736 then (if n = 10733 then some 35 else none) else (if n = 10736 then some 36 else none)))) else (if n < 10745 then (if n < 10740 then (if n < 10739 then (if n = 10737 then some 37 else none) else (if n = 10739 then some 38 else none)) else (if n < 10744 then (if n = 10740 then some 39 else none) else (if n = 10744 then some 40 else none))) else (if n < 10749 then (if n < 10747 then (if n = 10745 then some 41 else none) else (if n = 10747 then some 42 else none)) else (if n < 10750 then (if n = 10749 then some 43 else none) else (if n = 10750 then some 44 else none))))) else (if n < 10768 then (if n < 10759 then (if n < 10755 then (if n = 10753 then some 45 else none) else (if n < 10756 then (if n = 10755 then some 46 else none) else (if n = 10756 then some 47 else none))) else (if n < 10762 then (if n < 10760 then (if n = 10759 then some 48 else none) else (if n = 10760 then some 49 else none)) else (if n < 10763 then (if n = 10762 then some 50 else none) else (if n = 10763 then some 51 else none)))) else (if n < 10774 then (if n < 10771 then (if n < 10769 then (if n = 10768 then some 52 else none) else (if n = 10769 then some 53 else none)) else (if n < 10773 then (if n = 10771 then some 54 else none) else (if n = 10773 then some 55 else none))) else (if n < 10779 then (if n < 10778 then (if n = 10774 then some 56 else none) else (if n = 10778 then some 57 else none)) else (if n < 10781 then (if n = 10779 then some 58 else none) else (if n = 10781 then some 59 else none))))))
def rows : List ℕ := [10662, 10663, 10666, 10667, 10669, 10670, 10674, 10676, 10677, 10680, 10681, 10683, 10684, 10687, 10689, 10690, 10693, 10694, 10696, 10697, 10705, 10706, 10708, 10709, 10713, 10714, 10716, 10717, 10720, 10721, 10723, 10724, 10729, 10730, 10732, 10733, 10736, 10737, 10739, 10740, 10744, 10745, 10747, 10749, 10750, 10753, 10755, 10756, 10759, 10760, 10762, 10763, 10768, 10769, 10771, 10773, 10774, 10778, 10779, 10781]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g10662
  · exact g10663
  · exact g10666
  · exact g10667
  · exact g10669
  · exact g10670
  · exact g10674
  · exact g10676
  · exact g10677
  · exact g10680
  · exact g10681
  · exact g10683
  · exact g10684
  · exact g10687
  · exact g10689
  · exact g10690
  · exact g10693
  · exact g10694
  · exact g10696
  · exact g10697
  · exact g10705
  · exact g10706
  · exact g10708
  · exact g10709
  · exact g10713
  · exact g10714
  · exact g10716
  · exact g10717
  · exact g10720
  · exact g10721
  · exact g10723
  · exact g10724
  · exact g10729
  · exact g10730
  · exact g10732
  · exact g10733
  · exact g10736
  · exact g10737
  · exact g10739
  · exact g10740
  · exact g10744
  · exact g10745
  · exact g10747
  · exact g10749
  · exact g10750
  · exact g10753
  · exact g10755
  · exact g10756
  · exact g10759
  · exact g10760
  · exact g10762
  · exact g10763
  · exact g10768
  · exact g10769
  · exact g10771
  · exact g10773
  · exact g10774
  · exact g10778
  · exact g10779
  · exact g10781
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk72
