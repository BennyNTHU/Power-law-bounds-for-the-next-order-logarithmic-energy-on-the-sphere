import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox734
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox735
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox738
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox739
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox741
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox742
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox747
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox748
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox750
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox751
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox754
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox755
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox757
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox758
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox762
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox763
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox765
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox766
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox769
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox770
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox772
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox773
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox780
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox781
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox783
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox784
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox787
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox788
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox790
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox791
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox795
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox797
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox798
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox801
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox802
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox806
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox808
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox810
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox814
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox816
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox823
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox825
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox826
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox829
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox830
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox834
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox836
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox838
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox843
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox846
namespace BoxTrial.VAt_c005
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox734.whole_ok BoxTrial.VBox734.node_checks BoxTrial.VBox734.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox734
/-- archive line 734: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_734 : BoxMarginAt BoxTrial.VBox734.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox734.whole_ok BoxTrial.VBox734.node_checks (by decide +kernel)
theorem marginK_734 : BoxMarginAt BoxTrial.VBox734.target (floorOfK 4000 734 BoxTrial.VBox734.target) :=
  boxMarginAt_mono marginAt_734 (by decide +kernel)
open private BoxTrial.VBox735.whole_ok BoxTrial.VBox735.node_checks BoxTrial.VBox735.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox735
/-- archive line 735: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_735 : BoxMarginAt BoxTrial.VBox735.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox735.whole_ok BoxTrial.VBox735.node_checks (by decide +kernel)
theorem marginK_735 : BoxMarginAt BoxTrial.VBox735.target (floorOfK 4000 735 BoxTrial.VBox735.target) :=
  boxMarginAt_mono marginAt_735 (by decide +kernel)
open private BoxTrial.VBox738.whole_ok BoxTrial.VBox738.node_checks BoxTrial.VBox738.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox738
/-- archive line 738: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_738 : BoxMarginAt BoxTrial.VBox738.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox738.whole_ok BoxTrial.VBox738.node_checks (by decide +kernel)
theorem marginK_738 : BoxMarginAt BoxTrial.VBox738.target (floorOfK 4000 738 BoxTrial.VBox738.target) :=
  boxMarginAt_mono marginAt_738 (by decide +kernel)
open private BoxTrial.VBox739.whole_ok BoxTrial.VBox739.node_checks BoxTrial.VBox739.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox739
/-- archive line 739: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_739 : BoxMarginAt BoxTrial.VBox739.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox739.whole_ok BoxTrial.VBox739.node_checks (by decide +kernel)
theorem marginK_739 : BoxMarginAt BoxTrial.VBox739.target (floorOfK 4000 739 BoxTrial.VBox739.target) :=
  boxMarginAt_mono marginAt_739 (by decide +kernel)
open private BoxTrial.VBox741.whole_ok BoxTrial.VBox741.node_checks BoxTrial.VBox741.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox741
/-- archive line 741: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_741 : BoxMarginAt BoxTrial.VBox741.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox741.whole_ok BoxTrial.VBox741.node_checks (by decide +kernel)
theorem marginK_741 : BoxMarginAt BoxTrial.VBox741.target (floorOfK 4000 741 BoxTrial.VBox741.target) :=
  boxMarginAt_mono marginAt_741 (by decide +kernel)
open private BoxTrial.VBox742.whole_ok BoxTrial.VBox742.node_checks BoxTrial.VBox742.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox742
/-- archive line 742: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_742 : BoxMarginAt BoxTrial.VBox742.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox742.whole_ok BoxTrial.VBox742.node_checks (by decide +kernel)
theorem marginK_742 : BoxMarginAt BoxTrial.VBox742.target (floorOfK 4000 742 BoxTrial.VBox742.target) :=
  boxMarginAt_mono marginAt_742 (by decide +kernel)
open private BoxTrial.VBox747.whole_ok BoxTrial.VBox747.node_checks BoxTrial.VBox747.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox747
/-- archive line 747: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_747 : BoxMarginAt BoxTrial.VBox747.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox747.whole_ok BoxTrial.VBox747.node_checks (by decide +kernel)
theorem marginK_747 : BoxMarginAt BoxTrial.VBox747.target (floorOfK 4000 747 BoxTrial.VBox747.target) :=
  boxMarginAt_mono marginAt_747 (by decide +kernel)
open private BoxTrial.VBox748.whole_ok BoxTrial.VBox748.node_checks BoxTrial.VBox748.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox748
/-- archive line 748: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_748 : BoxMarginAt BoxTrial.VBox748.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox748.whole_ok BoxTrial.VBox748.node_checks (by decide +kernel)
theorem marginK_748 : BoxMarginAt BoxTrial.VBox748.target (floorOfK 4000 748 BoxTrial.VBox748.target) :=
  boxMarginAt_mono marginAt_748 (by decide +kernel)
open private BoxTrial.VBox750.whole_ok BoxTrial.VBox750.node_checks BoxTrial.VBox750.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox750
/-- archive line 750: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_750 : BoxMarginAt BoxTrial.VBox750.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox750.whole_ok BoxTrial.VBox750.node_checks (by decide +kernel)
theorem marginK_750 : BoxMarginAt BoxTrial.VBox750.target (floorOfK 4000 750 BoxTrial.VBox750.target) :=
  boxMarginAt_mono marginAt_750 (by decide +kernel)
open private BoxTrial.VBox751.whole_ok BoxTrial.VBox751.node_checks BoxTrial.VBox751.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox751
/-- archive line 751: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_751 : BoxMarginAt BoxTrial.VBox751.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox751.whole_ok BoxTrial.VBox751.node_checks (by decide +kernel)
theorem marginK_751 : BoxMarginAt BoxTrial.VBox751.target (floorOfK 4000 751 BoxTrial.VBox751.target) :=
  boxMarginAt_mono marginAt_751 (by decide +kernel)
open private BoxTrial.VBox754.whole_ok BoxTrial.VBox754.node_checks BoxTrial.VBox754.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox754
/-- archive line 754: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_754 : BoxMarginAt BoxTrial.VBox754.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox754.whole_ok BoxTrial.VBox754.node_checks (by decide +kernel)
theorem marginK_754 : BoxMarginAt BoxTrial.VBox754.target (floorOfK 4000 754 BoxTrial.VBox754.target) :=
  boxMarginAt_mono marginAt_754 (by decide +kernel)
open private BoxTrial.VBox755.whole_ok BoxTrial.VBox755.node_checks BoxTrial.VBox755.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox755
/-- archive line 755: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_755 : BoxMarginAt BoxTrial.VBox755.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox755.whole_ok BoxTrial.VBox755.node_checks (by decide +kernel)
theorem marginK_755 : BoxMarginAt BoxTrial.VBox755.target (floorOfK 4000 755 BoxTrial.VBox755.target) :=
  boxMarginAt_mono marginAt_755 (by decide +kernel)
open private BoxTrial.VBox757.whole_ok BoxTrial.VBox757.node_checks BoxTrial.VBox757.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox757
/-- archive line 757: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_757 : BoxMarginAt BoxTrial.VBox757.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox757.whole_ok BoxTrial.VBox757.node_checks (by decide +kernel)
theorem marginK_757 : BoxMarginAt BoxTrial.VBox757.target (floorOfK 4000 757 BoxTrial.VBox757.target) :=
  boxMarginAt_mono marginAt_757 (by decide +kernel)
open private BoxTrial.VBox758.whole_ok BoxTrial.VBox758.node_checks BoxTrial.VBox758.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox758
/-- archive line 758: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_758 : BoxMarginAt BoxTrial.VBox758.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox758.whole_ok BoxTrial.VBox758.node_checks (by decide +kernel)
theorem marginK_758 : BoxMarginAt BoxTrial.VBox758.target (floorOfK 4000 758 BoxTrial.VBox758.target) :=
  boxMarginAt_mono marginAt_758 (by decide +kernel)
open private BoxTrial.VBox762.whole_ok BoxTrial.VBox762.node_checks BoxTrial.VBox762.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox762
/-- archive line 762: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_762 : BoxMarginAt BoxTrial.VBox762.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox762.whole_ok BoxTrial.VBox762.node_checks (by decide +kernel)
theorem marginK_762 : BoxMarginAt BoxTrial.VBox762.target (floorOfK 4000 762 BoxTrial.VBox762.target) :=
  boxMarginAt_mono marginAt_762 (by decide +kernel)
open private BoxTrial.VBox763.whole_ok BoxTrial.VBox763.node_checks BoxTrial.VBox763.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox763
/-- archive line 763: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_763 : BoxMarginAt BoxTrial.VBox763.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox763.whole_ok BoxTrial.VBox763.node_checks (by decide +kernel)
theorem marginK_763 : BoxMarginAt BoxTrial.VBox763.target (floorOfK 4000 763 BoxTrial.VBox763.target) :=
  boxMarginAt_mono marginAt_763 (by decide +kernel)
open private BoxTrial.VBox765.whole_ok BoxTrial.VBox765.node_checks BoxTrial.VBox765.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox765
/-- archive line 765: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_765 : BoxMarginAt BoxTrial.VBox765.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox765.whole_ok BoxTrial.VBox765.node_checks (by decide +kernel)
theorem marginK_765 : BoxMarginAt BoxTrial.VBox765.target (floorOfK 4000 765 BoxTrial.VBox765.target) :=
  boxMarginAt_mono marginAt_765 (by decide +kernel)
open private BoxTrial.VBox766.whole_ok BoxTrial.VBox766.node_checks BoxTrial.VBox766.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox766
/-- archive line 766: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_766 : BoxMarginAt BoxTrial.VBox766.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox766.whole_ok BoxTrial.VBox766.node_checks (by decide +kernel)
theorem marginK_766 : BoxMarginAt BoxTrial.VBox766.target (floorOfK 4000 766 BoxTrial.VBox766.target) :=
  boxMarginAt_mono marginAt_766 (by decide +kernel)
open private BoxTrial.VBox769.whole_ok BoxTrial.VBox769.node_checks BoxTrial.VBox769.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox769
/-- archive line 769: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_769 : BoxMarginAt BoxTrial.VBox769.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox769.whole_ok BoxTrial.VBox769.node_checks (by decide +kernel)
theorem marginK_769 : BoxMarginAt BoxTrial.VBox769.target (floorOfK 4000 769 BoxTrial.VBox769.target) :=
  boxMarginAt_mono marginAt_769 (by decide +kernel)
open private BoxTrial.VBox770.whole_ok BoxTrial.VBox770.node_checks BoxTrial.VBox770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox770
/-- archive line 770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_770 : BoxMarginAt BoxTrial.VBox770.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox770.whole_ok BoxTrial.VBox770.node_checks (by decide +kernel)
theorem marginK_770 : BoxMarginAt BoxTrial.VBox770.target (floorOfK 4000 770 BoxTrial.VBox770.target) :=
  boxMarginAt_mono marginAt_770 (by decide +kernel)
open private BoxTrial.VBox772.whole_ok BoxTrial.VBox772.node_checks BoxTrial.VBox772.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox772
/-- archive line 772: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_772 : BoxMarginAt BoxTrial.VBox772.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox772.whole_ok BoxTrial.VBox772.node_checks (by decide +kernel)
theorem marginK_772 : BoxMarginAt BoxTrial.VBox772.target (floorOfK 4000 772 BoxTrial.VBox772.target) :=
  boxMarginAt_mono marginAt_772 (by decide +kernel)
open private BoxTrial.VBox773.whole_ok BoxTrial.VBox773.node_checks BoxTrial.VBox773.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox773
/-- archive line 773: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_773 : BoxMarginAt BoxTrial.VBox773.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox773.whole_ok BoxTrial.VBox773.node_checks (by decide +kernel)
theorem marginK_773 : BoxMarginAt BoxTrial.VBox773.target (floorOfK 4000 773 BoxTrial.VBox773.target) :=
  boxMarginAt_mono marginAt_773 (by decide +kernel)
open private BoxTrial.VBox780.whole_ok BoxTrial.VBox780.node_checks BoxTrial.VBox780.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox780
/-- archive line 780: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_780 : BoxMarginAt BoxTrial.VBox780.target (19/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox780.whole_ok BoxTrial.VBox780.node_checks (by decide +kernel)
theorem marginK_780 : BoxMarginAt BoxTrial.VBox780.target (floorOfK 4000 780 BoxTrial.VBox780.target) :=
  boxMarginAt_mono marginAt_780 (by decide +kernel)
open private BoxTrial.VBox781.whole_ok BoxTrial.VBox781.node_checks BoxTrial.VBox781.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox781
/-- archive line 781: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_781 : BoxMarginAt BoxTrial.VBox781.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox781.whole_ok BoxTrial.VBox781.node_checks (by decide +kernel)
theorem marginK_781 : BoxMarginAt BoxTrial.VBox781.target (floorOfK 4000 781 BoxTrial.VBox781.target) :=
  boxMarginAt_mono marginAt_781 (by decide +kernel)
open private BoxTrial.VBox783.whole_ok BoxTrial.VBox783.node_checks BoxTrial.VBox783.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox783
/-- archive line 783: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_783 : BoxMarginAt BoxTrial.VBox783.target (39/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox783.whole_ok BoxTrial.VBox783.node_checks (by decide +kernel)
theorem marginK_783 : BoxMarginAt BoxTrial.VBox783.target (floorOfK 4000 783 BoxTrial.VBox783.target) :=
  boxMarginAt_mono marginAt_783 (by decide +kernel)
open private BoxTrial.VBox784.whole_ok BoxTrial.VBox784.node_checks BoxTrial.VBox784.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox784
/-- archive line 784: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_784 : BoxMarginAt BoxTrial.VBox784.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox784.whole_ok BoxTrial.VBox784.node_checks (by decide +kernel)
theorem marginK_784 : BoxMarginAt BoxTrial.VBox784.target (floorOfK 4000 784 BoxTrial.VBox784.target) :=
  boxMarginAt_mono marginAt_784 (by decide +kernel)
open private BoxTrial.VBox787.whole_ok BoxTrial.VBox787.node_checks BoxTrial.VBox787.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox787
/-- archive line 787: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_787 : BoxMarginAt BoxTrial.VBox787.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox787.whole_ok BoxTrial.VBox787.node_checks (by decide +kernel)
theorem marginK_787 : BoxMarginAt BoxTrial.VBox787.target (floorOfK 4000 787 BoxTrial.VBox787.target) :=
  boxMarginAt_mono marginAt_787 (by decide +kernel)
open private BoxTrial.VBox788.whole_ok BoxTrial.VBox788.node_checks BoxTrial.VBox788.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox788
/-- archive line 788: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_788 : BoxMarginAt BoxTrial.VBox788.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox788.whole_ok BoxTrial.VBox788.node_checks (by decide +kernel)
theorem marginK_788 : BoxMarginAt BoxTrial.VBox788.target (floorOfK 4000 788 BoxTrial.VBox788.target) :=
  boxMarginAt_mono marginAt_788 (by decide +kernel)
open private BoxTrial.VBox790.whole_ok BoxTrial.VBox790.node_checks BoxTrial.VBox790.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox790
/-- archive line 790: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_790 : BoxMarginAt BoxTrial.VBox790.target (19/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox790.whole_ok BoxTrial.VBox790.node_checks (by decide +kernel)
theorem marginK_790 : BoxMarginAt BoxTrial.VBox790.target (floorOfK 4000 790 BoxTrial.VBox790.target) :=
  boxMarginAt_mono marginAt_790 (by decide +kernel)
open private BoxTrial.VBox791.whole_ok BoxTrial.VBox791.node_checks BoxTrial.VBox791.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox791
/-- archive line 791: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_791 : BoxMarginAt BoxTrial.VBox791.target (17/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox791.whole_ok BoxTrial.VBox791.node_checks (by decide +kernel)
theorem marginK_791 : BoxMarginAt BoxTrial.VBox791.target (floorOfK 4000 791 BoxTrial.VBox791.target) :=
  boxMarginAt_mono marginAt_791 (by decide +kernel)
open private BoxTrial.VBox795.whole_ok BoxTrial.VBox795.node_checks BoxTrial.VBox795.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox795
/-- archive line 795: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_795 : BoxMarginAt BoxTrial.VBox795.target (23/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox795.whole_ok BoxTrial.VBox795.node_checks (by decide +kernel)
theorem marginK_795 : BoxMarginAt BoxTrial.VBox795.target (floorOfK 4000 795 BoxTrial.VBox795.target) :=
  boxMarginAt_mono marginAt_795 (by decide +kernel)
open private BoxTrial.VBox797.whole_ok BoxTrial.VBox797.node_checks BoxTrial.VBox797.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox797
/-- archive line 797: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_797 : BoxMarginAt BoxTrial.VBox797.target (47/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox797.whole_ok BoxTrial.VBox797.node_checks (by decide +kernel)
theorem marginK_797 : BoxMarginAt BoxTrial.VBox797.target (floorOfK 4000 797 BoxTrial.VBox797.target) :=
  boxMarginAt_mono marginAt_797 (by decide +kernel)
open private BoxTrial.VBox798.whole_ok BoxTrial.VBox798.node_checks BoxTrial.VBox798.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox798
/-- archive line 798: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_798 : BoxMarginAt BoxTrial.VBox798.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox798.whole_ok BoxTrial.VBox798.node_checks (by decide +kernel)
theorem marginK_798 : BoxMarginAt BoxTrial.VBox798.target (floorOfK 4000 798 BoxTrial.VBox798.target) :=
  boxMarginAt_mono marginAt_798 (by decide +kernel)
open private BoxTrial.VBox801.whole_ok BoxTrial.VBox801.node_checks BoxTrial.VBox801.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox801
/-- archive line 801: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_801 : BoxMarginAt BoxTrial.VBox801.target (11/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox801.whole_ok BoxTrial.VBox801.node_checks (by decide +kernel)
theorem marginK_801 : BoxMarginAt BoxTrial.VBox801.target (floorOfK 4000 801 BoxTrial.VBox801.target) :=
  boxMarginAt_mono marginAt_801 (by decide +kernel)
open private BoxTrial.VBox802.whole_ok BoxTrial.VBox802.node_checks BoxTrial.VBox802.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox802
/-- archive line 802: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_802 : BoxMarginAt BoxTrial.VBox802.target (27/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox802.whole_ok BoxTrial.VBox802.node_checks (by decide +kernel)
theorem marginK_802 : BoxMarginAt BoxTrial.VBox802.target (floorOfK 4000 802 BoxTrial.VBox802.target) :=
  boxMarginAt_mono marginAt_802 (by decide +kernel)
open private BoxTrial.VBox806.whole_ok BoxTrial.VBox806.node_checks BoxTrial.VBox806.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox806
/-- archive line 806: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_806 : BoxMarginAt BoxTrial.VBox806.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox806.whole_ok BoxTrial.VBox806.node_checks (by decide +kernel)
theorem marginK_806 : BoxMarginAt BoxTrial.VBox806.target (floorOfK 4000 806 BoxTrial.VBox806.target) :=
  boxMarginAt_mono marginAt_806 (by decide +kernel)
open private BoxTrial.VBox808.whole_ok BoxTrial.VBox808.node_checks BoxTrial.VBox808.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox808
/-- archive line 808: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_808 : BoxMarginAt BoxTrial.VBox808.target (21/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox808.whole_ok BoxTrial.VBox808.node_checks (by decide +kernel)
theorem marginK_808 : BoxMarginAt BoxTrial.VBox808.target (floorOfK 4000 808 BoxTrial.VBox808.target) :=
  boxMarginAt_mono marginAt_808 (by decide +kernel)
open private BoxTrial.VBox810.whole_ok BoxTrial.VBox810.node_checks BoxTrial.VBox810.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox810
/-- archive line 810: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_810 : BoxMarginAt BoxTrial.VBox810.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox810.whole_ok BoxTrial.VBox810.node_checks (by decide +kernel)
theorem marginK_810 : BoxMarginAt BoxTrial.VBox810.target (floorOfK 4000 810 BoxTrial.VBox810.target) :=
  boxMarginAt_mono marginAt_810 (by decide +kernel)
open private BoxTrial.VBox814.whole_ok BoxTrial.VBox814.node_checks BoxTrial.VBox814.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox814
/-- archive line 814: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_814 : BoxMarginAt BoxTrial.VBox814.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox814.whole_ok BoxTrial.VBox814.node_checks (by decide +kernel)
theorem marginK_814 : BoxMarginAt BoxTrial.VBox814.target (floorOfK 4000 814 BoxTrial.VBox814.target) :=
  boxMarginAt_mono marginAt_814 (by decide +kernel)
open private BoxTrial.VBox816.whole_ok BoxTrial.VBox816.node_checks BoxTrial.VBox816.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox816
/-- archive line 816: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_816 : BoxMarginAt BoxTrial.VBox816.target (7/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox816.whole_ok BoxTrial.VBox816.node_checks (by decide +kernel)
theorem marginK_816 : BoxMarginAt BoxTrial.VBox816.target (floorOfK 4000 816 BoxTrial.VBox816.target) :=
  boxMarginAt_mono marginAt_816 (by decide +kernel)
open private BoxTrial.VBox823.whole_ok BoxTrial.VBox823.node_checks BoxTrial.VBox823.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox823
/-- archive line 823: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_823 : BoxMarginAt BoxTrial.VBox823.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox823.whole_ok BoxTrial.VBox823.node_checks (by decide +kernel)
theorem marginK_823 : BoxMarginAt BoxTrial.VBox823.target (floorOfK 4000 823 BoxTrial.VBox823.target) :=
  boxMarginAt_mono marginAt_823 (by decide +kernel)
open private BoxTrial.VBox825.whole_ok BoxTrial.VBox825.node_checks BoxTrial.VBox825.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox825
/-- archive line 825: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_825 : BoxMarginAt BoxTrial.VBox825.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox825.whole_ok BoxTrial.VBox825.node_checks (by decide +kernel)
theorem marginK_825 : BoxMarginAt BoxTrial.VBox825.target (floorOfK 4000 825 BoxTrial.VBox825.target) :=
  boxMarginAt_mono marginAt_825 (by decide +kernel)
open private BoxTrial.VBox826.whole_ok BoxTrial.VBox826.node_checks BoxTrial.VBox826.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox826
/-- archive line 826: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_826 : BoxMarginAt BoxTrial.VBox826.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox826.whole_ok BoxTrial.VBox826.node_checks (by decide +kernel)
theorem marginK_826 : BoxMarginAt BoxTrial.VBox826.target (floorOfK 4000 826 BoxTrial.VBox826.target) :=
  boxMarginAt_mono marginAt_826 (by decide +kernel)
open private BoxTrial.VBox829.whole_ok BoxTrial.VBox829.node_checks BoxTrial.VBox829.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox829
/-- archive line 829: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_829 : BoxMarginAt BoxTrial.VBox829.target (9/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox829.whole_ok BoxTrial.VBox829.node_checks (by decide +kernel)
theorem marginK_829 : BoxMarginAt BoxTrial.VBox829.target (floorOfK 4000 829 BoxTrial.VBox829.target) :=
  boxMarginAt_mono marginAt_829 (by decide +kernel)
open private BoxTrial.VBox830.whole_ok BoxTrial.VBox830.node_checks BoxTrial.VBox830.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox830
/-- archive line 830: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_830 : BoxMarginAt BoxTrial.VBox830.target (39/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox830.whole_ok BoxTrial.VBox830.node_checks (by decide +kernel)
theorem marginK_830 : BoxMarginAt BoxTrial.VBox830.target (floorOfK 4000 830 BoxTrial.VBox830.target) :=
  boxMarginAt_mono marginAt_830 (by decide +kernel)
open private BoxTrial.VBox834.whole_ok BoxTrial.VBox834.node_checks BoxTrial.VBox834.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox834
/-- archive line 834: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_834 : BoxMarginAt BoxTrial.VBox834.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox834.whole_ok BoxTrial.VBox834.node_checks (by decide +kernel)
theorem marginK_834 : BoxMarginAt BoxTrial.VBox834.target (floorOfK 4000 834 BoxTrial.VBox834.target) :=
  boxMarginAt_mono marginAt_834 (by decide +kernel)
open private BoxTrial.VBox836.whole_ok BoxTrial.VBox836.node_checks BoxTrial.VBox836.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox836
/-- archive line 836: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_836 : BoxMarginAt BoxTrial.VBox836.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox836.whole_ok BoxTrial.VBox836.node_checks (by decide +kernel)
theorem marginK_836 : BoxMarginAt BoxTrial.VBox836.target (floorOfK 4000 836 BoxTrial.VBox836.target) :=
  boxMarginAt_mono marginAt_836 (by decide +kernel)
open private BoxTrial.VBox838.whole_ok BoxTrial.VBox838.node_checks BoxTrial.VBox838.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox838
/-- archive line 838: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_838 : BoxMarginAt BoxTrial.VBox838.target (53/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox838.whole_ok BoxTrial.VBox838.node_checks (by decide +kernel)
theorem marginK_838 : BoxMarginAt BoxTrial.VBox838.target (floorOfK 4000 838 BoxTrial.VBox838.target) :=
  boxMarginAt_mono marginAt_838 (by decide +kernel)
open private BoxTrial.VBox843.whole_ok BoxTrial.VBox843.node_checks BoxTrial.VBox843.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox843
/-- archive line 843: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_843 : BoxMarginAt BoxTrial.VBox843.target (9/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox843.whole_ok BoxTrial.VBox843.node_checks (by decide +kernel)
theorem marginK_843 : BoxMarginAt BoxTrial.VBox843.target (floorOfK 4000 843 BoxTrial.VBox843.target) :=
  boxMarginAt_mono marginAt_843 (by decide +kernel)
open private BoxTrial.VBox846.whole_ok BoxTrial.VBox846.node_checks BoxTrial.VBox846.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox846
/-- archive line 846: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_846 : BoxMarginAt BoxTrial.VBox846.target (47/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox846.whole_ok BoxTrial.VBox846.node_checks (by decide +kernel)
theorem marginK_846 : BoxMarginAt BoxTrial.VBox846.target (floorOfK 4000 846 BoxTrial.VBox846.target) :=
  boxMarginAt_mono marginAt_846 (by decide +kernel)
end BoxTrial.VAt_c005
