import PerBoxGainProof.Library.K6At
import PerBoxGainProof.Gains.GK10785
import PerBoxGainProof.Gains.GK10801
import PerBoxGainProof.Gains.GK10802
import PerBoxGainProof.Gains.GK10836
import PerBoxGainProof.Gains.GK10839
import PerBoxGainProof.Gains.GK10852
import PerBoxGainProof.Gains.GK10853
import PerBoxGainProof.Gains.GK10855
import PerBoxGainProof.Gains.GK10856
import PerBoxGainProof.Gains.GK10868
import PerBoxGainProof.Gains.GK10876
import PerBoxGainProof.Gains.GK10877
import PerBoxGainProof.Gains.GK10879
import PerBoxGainProof.Gains.GK10889
import PerBoxGainProof.Gains.GK10893
import PerBoxGainProof.Gains.GK10894
import PerBoxGainProof.Gains.GK10902
import PerBoxGainProof.Gains.GK10905
import PerBoxGainProof.Gains.GK10909
import PerBoxGainProof.Gains.QKT10890
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10786
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10795
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10805
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10815
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10822
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10838
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10845
import PerBoxGainProof.Enclosures.TaylorBoxes.R10.T10864
import PerBoxGainProof.Floors.TAt10782
import PerBoxGainProof.Floors.TAt10788
import PerBoxGainProof.Floors.TAt10789
import PerBoxGainProof.Floors.TAt10794
import PerBoxGainProof.Floors.TAt10797
import PerBoxGainProof.Floors.TAt10798
import PerBoxGainProof.Floors.TAt10804
import PerBoxGainProof.Floors.TAt10809
import PerBoxGainProof.Floors.TAt10811
import PerBoxGainProof.Floors.TAt10812
import PerBoxGainProof.Floors.TAt10816
import PerBoxGainProof.Floors.TAt10818
import PerBoxGainProof.Floors.TAt10819
import PerBoxGainProof.Floors.TAt10824
import PerBoxGainProof.Floors.TAt10828
import PerBoxGainProof.Floors.TAt10842
import PerBoxGainProof.Floors.TAt10843
import PerBoxGainProof.Floors.TAt10847
import PerBoxGainProof.Floors.TAt10848
import PerBoxGainProof.Floors.TAt10860
import PerBoxGainProof.Floors.TAt10861
import PerBoxGainProof.Floors.TAt10863
import PerBoxGainProof.Floors.TAt10867
import PerBoxGainProof.Floors.TAt10870
import PerBoxGainProof.Floors.TAt10886
import PerBoxGainProof.Floors.TAt10887
import PerBoxGainProof.Floors.TQAt10881Q32
import PerBoxGainProof.Floors.TQAt10882Q32
import PerBoxGainProof.Floors.TQAt10896Q32
import PerBoxGainProof.Floors.TQAt10897Q32
import PerBoxGainProof.Floors.TQAt10903Q32
import PerBoxGainProof.Floors.TQAt10906Q32
namespace BoxTrial.GChunk73
open SphericalLogEnergy SphericalLogEnergy.Sector SectorJet Smale7.Fast Smale7.Fast.Profile Smale7.Fast.Profile.Frozen BoxTrial BoxTrial.K6
set_option maxHeartbeats 0
set_option maxRecDepth 65536

theorem g10782 : GainClaim 40 BoxTrial.T10782.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10782.marginAt (by decide +kernel)
theorem g10785 : GainClaim 40 BoxTrial.GK10785.target := BoxTrial.GK10785.gain
theorem g10786 : GainClaim 40 BoxTrial.T10786.target := BoxTrial.T10786.gain
theorem g10788 : GainClaim 40 BoxTrial.T10788.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10788.marginAt (by decide +kernel)
theorem g10789 : GainClaim 40 BoxTrial.T10789.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10789.marginAt (by decide +kernel)
theorem g10794 : GainClaim 40 BoxTrial.T10794.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10794.marginAt (by decide +kernel)
theorem g10795 : GainClaim 40 BoxTrial.T10795.target := BoxTrial.T10795.gain
theorem g10797 : GainClaim 40 BoxTrial.T10797.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10797.marginAt (by decide +kernel)
theorem g10798 : GainClaim 40 BoxTrial.T10798.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10798.marginAt (by decide +kernel)
theorem g10801 : GainClaim 40 BoxTrial.GK10801.target := BoxTrial.GK10801.gain
theorem g10802 : GainClaim 40 BoxTrial.GK10802.target := BoxTrial.GK10802.gain
theorem g10804 : GainClaim 40 BoxTrial.T10804.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10804.marginAt (by decide +kernel)
theorem g10805 : GainClaim 40 BoxTrial.T10805.target := BoxTrial.T10805.gain
theorem g10809 : GainClaim 40 BoxTrial.T10809.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10809.marginAt (by decide +kernel)
theorem g10811 : GainClaim 40 BoxTrial.T10811.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10811.marginAt (by decide +kernel)
theorem g10812 : GainClaim 40 BoxTrial.T10812.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10812.marginAt (by decide +kernel)
theorem g10815 : GainClaim 40 BoxTrial.T10815.target := BoxTrial.T10815.gain
theorem g10816 : GainClaim 40 BoxTrial.T10816.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10816.marginAt (by decide +kernel)
theorem g10818 : GainClaim 40 BoxTrial.T10818.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10818.marginAt (by decide +kernel)
theorem g10819 : GainClaim 40 BoxTrial.T10819.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10819.marginAt (by decide +kernel)
theorem g10822 : GainClaim 40 BoxTrial.T10822.target := BoxTrial.T10822.gain
theorem g10824 : GainClaim 40 BoxTrial.T10824.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10824.marginAt (by decide +kernel)
theorem g10828 : GainClaim 40 BoxTrial.T10828.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10828.marginAt (by decide +kernel)
theorem g10836 : GainClaim 40 BoxTrial.GK10836.target := BoxTrial.GK10836.gain
theorem g10838 : GainClaim 40 BoxTrial.T10838.target := BoxTrial.T10838.gain
theorem g10839 : GainClaim 40 BoxTrial.GK10839.target := BoxTrial.GK10839.gain
theorem g10842 : GainClaim 40 BoxTrial.T10842.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10842.marginAt (by decide +kernel)
theorem g10843 : GainClaim 40 BoxTrial.T10843.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10843.marginAt (by decide +kernel)
theorem g10845 : GainClaim 40 BoxTrial.T10845.target := BoxTrial.T10845.gain
theorem g10847 : GainClaim 40 BoxTrial.T10847.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10847.marginAt (by decide +kernel)
theorem g10848 : GainClaim 40 BoxTrial.T10848.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10848.marginAt (by decide +kernel)
theorem g10852 : GainClaim 40 BoxTrial.GK10852.target := BoxTrial.GK10852.gain
theorem g10853 : GainClaim 40 BoxTrial.GK10853.target := BoxTrial.GK10853.gain
theorem g10855 : GainClaim 40 BoxTrial.GK10855.target := BoxTrial.GK10855.gain
theorem g10856 : GainClaim 40 BoxTrial.GK10856.target := BoxTrial.GK10856.gain
theorem g10860 : GainClaim 40 BoxTrial.T10860.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10860.marginAt (by decide +kernel)
theorem g10861 : GainClaim 40 BoxTrial.T10861.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10861.marginAt (by decide +kernel)
theorem g10863 : GainClaim 40 BoxTrial.T10863.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10863.marginAt (by decide +kernel)
theorem g10864 : GainClaim 40 BoxTrial.T10864.target := BoxTrial.T10864.gain
theorem g10867 : GainClaim 40 BoxTrial.T10867.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10867.marginAt (by decide +kernel)
theorem g10868 : GainClaim 40 BoxTrial.GK10868.target := BoxTrial.GK10868.gain
theorem g10870 : GainClaim 40 BoxTrial.T10870.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10870.marginAt (by decide +kernel)
theorem g10876 : GainClaim 40 BoxTrial.GK10876.target := BoxTrial.GK10876.gain
theorem g10877 : GainClaim 40 BoxTrial.GK10877.target := BoxTrial.GK10877.gain
theorem g10879 : GainClaim 40 BoxTrial.GK10879.target := BoxTrial.GK10879.gain
theorem g10881 : GainClaim 40 BoxTrial.TQ10881Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10881Q32.marginAt (by decide +kernel)
theorem g10882 : GainClaim 40 BoxTrial.TQ10882Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10882Q32.marginAt (by decide +kernel)
theorem g10886 : GainClaim 40 BoxTrial.T10886.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10886.marginAt (by decide +kernel)
theorem g10887 : GainClaim 40 BoxTrial.T10887.target := gainClaim_of_at (by norm_num) BoxTrial.TAt10887.marginAt (by decide +kernel)
theorem g10889 : GainClaim 40 BoxTrial.GK10889.target := BoxTrial.GK10889.gain
theorem g10890 : GainClaim 40 BoxTrial.QKT10890.target := BoxTrial.QKT10890.gain
theorem g10893 : GainClaim 40 BoxTrial.GK10893.target := BoxTrial.GK10893.gain
theorem g10894 : GainClaim 40 BoxTrial.GK10894.target := BoxTrial.GK10894.gain
theorem g10896 : GainClaim 40 BoxTrial.TQ10896Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10896Q32.marginAt (by decide +kernel)
theorem g10897 : GainClaim 40 BoxTrial.TQ10897Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10897Q32.marginAt (by decide +kernel)
theorem g10902 : GainClaim 40 BoxTrial.GK10902.target := BoxTrial.GK10902.gain
theorem g10903 : GainClaim 40 BoxTrial.TQ10903Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10903Q32.marginAt (by decide +kernel)
theorem g10905 : GainClaim 40 BoxTrial.GK10905.target := BoxTrial.GK10905.gain
theorem g10906 : GainClaim 40 BoxTrial.TQ10906Q32.target := gainClaim_of_at (by norm_num) BoxTrial.TQAt10906Q32.marginAt (by decide +kernel)
theorem g10909 : GainClaim 40 BoxTrial.GK10909.target := BoxTrial.GK10909.gain
def boxes : Fin 60 → Box := ![BoxTrial.T10782.target, BoxTrial.GK10785.target, BoxTrial.T10786.target, BoxTrial.T10788.target, BoxTrial.T10789.target, BoxTrial.T10794.target, BoxTrial.T10795.target, BoxTrial.T10797.target, BoxTrial.T10798.target, BoxTrial.GK10801.target, BoxTrial.GK10802.target, BoxTrial.T10804.target, BoxTrial.T10805.target, BoxTrial.T10809.target, BoxTrial.T10811.target, BoxTrial.T10812.target, BoxTrial.T10815.target, BoxTrial.T10816.target, BoxTrial.T10818.target, BoxTrial.T10819.target, BoxTrial.T10822.target, BoxTrial.T10824.target, BoxTrial.T10828.target, BoxTrial.GK10836.target, BoxTrial.T10838.target, BoxTrial.GK10839.target, BoxTrial.T10842.target, BoxTrial.T10843.target, BoxTrial.T10845.target, BoxTrial.T10847.target, BoxTrial.T10848.target, BoxTrial.GK10852.target, BoxTrial.GK10853.target, BoxTrial.GK10855.target, BoxTrial.GK10856.target, BoxTrial.T10860.target, BoxTrial.T10861.target, BoxTrial.T10863.target, BoxTrial.T10864.target, BoxTrial.T10867.target, BoxTrial.GK10868.target, BoxTrial.T10870.target, BoxTrial.GK10876.target, BoxTrial.GK10877.target, BoxTrial.GK10879.target, BoxTrial.TQ10881Q32.target, BoxTrial.TQ10882Q32.target, BoxTrial.T10886.target, BoxTrial.T10887.target, BoxTrial.GK10889.target, BoxTrial.QKT10890.target, BoxTrial.GK10893.target, BoxTrial.GK10894.target, BoxTrial.TQ10896Q32.target, BoxTrial.TQ10897Q32.target, BoxTrial.GK10902.target, BoxTrial.TQ10903Q32.target, BoxTrial.GK10905.target, BoxTrial.TQ10906Q32.target, BoxTrial.GK10909.target]
def select (n : ℕ) : Option (Fin 60) := if n < 10848 then (if n < 10812 then (if n < 10797 then (if n < 10788 then (if n < 10785 then (if n = 10782 then some 0 else none) else (if n < 10786 then (if n = 10785 then some 1 else none) else (if n = 10786 then some 2 else none))) else (if n < 10794 then (if n < 10789 then (if n = 10788 then some 3 else none) else (if n = 10789 then some 4 else none)) else (if n < 10795 then (if n = 10794 then some 5 else none) else (if n = 10795 then some 6 else none)))) else (if n < 10804 then (if n < 10801 then (if n < 10798 then (if n = 10797 then some 7 else none) else (if n = 10798 then some 8 else none)) else (if n < 10802 then (if n = 10801 then some 9 else none) else (if n = 10802 then some 10 else none))) else (if n < 10809 then (if n < 10805 then (if n = 10804 then some 11 else none) else (if n = 10805 then some 12 else none)) else (if n < 10811 then (if n = 10809 then some 13 else none) else (if n = 10811 then some 14 else none))))) else (if n < 10828 then (if n < 10818 then (if n < 10815 then (if n = 10812 then some 15 else none) else (if n < 10816 then (if n = 10815 then some 16 else none) else (if n = 10816 then some 17 else none))) else (if n < 10822 then (if n < 10819 then (if n = 10818 then some 18 else none) else (if n = 10819 then some 19 else none)) else (if n < 10824 then (if n = 10822 then some 20 else none) else (if n = 10824 then some 21 else none)))) else (if n < 10842 then (if n < 10838 then (if n < 10836 then (if n = 10828 then some 22 else none) else (if n = 10836 then some 23 else none)) else (if n < 10839 then (if n = 10838 then some 24 else none) else (if n = 10839 then some 25 else none))) else (if n < 10845 then (if n < 10843 then (if n = 10842 then some 26 else none) else (if n = 10843 then some 27 else none)) else (if n < 10847 then (if n = 10845 then some 28 else none) else (if n = 10847 then some 29 else none)))))) else (if n < 10881 then (if n < 10863 then (if n < 10855 then (if n < 10852 then (if n = 10848 then some 30 else none) else (if n < 10853 then (if n = 10852 then some 31 else none) else (if n = 10853 then some 32 else none))) else (if n < 10860 then (if n < 10856 then (if n = 10855 then some 33 else none) else (if n = 10856 then some 34 else none)) else (if n < 10861 then (if n = 10860 then some 35 else none) else (if n = 10861 then some 36 else none)))) else (if n < 10870 then (if n < 10867 then (if n < 10864 then (if n = 10863 then some 37 else none) else (if n = 10864 then some 38 else none)) else (if n < 10868 then (if n = 10867 then some 39 else none) else (if n = 10868 then some 40 else none))) else (if n < 10877 then (if n < 10876 then (if n = 10870 then some 41 else none) else (if n = 10876 then some 42 else none)) else (if n < 10879 then (if n = 10877 then some 43 else none) else (if n = 10879 then some 44 else none))))) else (if n < 10894 then (if n < 10887 then (if n < 10882 then (if n = 10881 then some 45 else none) else (if n < 10886 then (if n = 10882 then some 46 else none) else (if n = 10886 then some 47 else none))) else (if n < 10890 then (if n < 10889 then (if n = 10887 then some 48 else none) else (if n = 10889 then some 49 else none)) else (if n < 10893 then (if n = 10890 then some 50 else none) else (if n = 10893 then some 51 else none)))) else (if n < 10903 then (if n < 10897 then (if n < 10896 then (if n = 10894 then some 52 else none) else (if n = 10896 then some 53 else none)) else (if n < 10902 then (if n = 10897 then some 54 else none) else (if n = 10902 then some 55 else none))) else (if n < 10906 then (if n < 10905 then (if n = 10903 then some 56 else none) else (if n = 10905 then some 57 else none)) else (if n < 10909 then (if n = 10906 then some 58 else none) else (if n = 10909 then some 59 else none))))))
def rows : List ℕ := [10782, 10785, 10786, 10788, 10789, 10794, 10795, 10797, 10798, 10801, 10802, 10804, 10805, 10809, 10811, 10812, 10815, 10816, 10818, 10819, 10822, 10824, 10828, 10836, 10838, 10839, 10842, 10843, 10845, 10847, 10848, 10852, 10853, 10855, 10856, 10860, 10861, 10863, 10864, 10867, 10868, 10870, 10876, 10877, 10879, 10881, 10882, 10886, 10887, 10889, 10890, 10893, 10894, 10896, 10897, 10902, 10903, 10905, 10906, 10909]
theorem route_ok : packetArchiveCheck select boxes Archive.branch1 = true := by decide +kernel
theorem every_row_routed : rows.all (fun n => (select n).isSome) = true := by decide +kernel
theorem box_ok : ∀ k, GainClaim 40 (boxes k) := by
  intro k; fin_cases k
  · exact g10782
  · exact g10785
  · exact g10786
  · exact g10788
  · exact g10789
  · exact g10794
  · exact g10795
  · exact g10797
  · exact g10798
  · exact g10801
  · exact g10802
  · exact g10804
  · exact g10805
  · exact g10809
  · exact g10811
  · exact g10812
  · exact g10815
  · exact g10816
  · exact g10818
  · exact g10819
  · exact g10822
  · exact g10824
  · exact g10828
  · exact g10836
  · exact g10838
  · exact g10839
  · exact g10842
  · exact g10843
  · exact g10845
  · exact g10847
  · exact g10848
  · exact g10852
  · exact g10853
  · exact g10855
  · exact g10856
  · exact g10860
  · exact g10861
  · exact g10863
  · exact g10864
  · exact g10867
  · exact g10868
  · exact g10870
  · exact g10876
  · exact g10877
  · exact g10879
  · exact g10881
  · exact g10882
  · exact g10886
  · exact g10887
  · exact g10889
  · exact g10890
  · exact g10893
  · exact g10894
  · exact g10896
  · exact g10897
  · exact g10902
  · exact g10903
  · exact g10905
  · exact g10906
  · exact g10909
def lines : CheckedArchiveLinesG 40 :=
  ⟨packetRegionG route_ok box_ok, rows, fun n hn => List.all_eq_true.mp every_row_routed n hn⟩
end BoxTrial.GChunk73
