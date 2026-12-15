import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9694
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9695
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9697
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9699
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9700
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9704
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9706
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9707
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9709
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9711
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9712
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9716
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9717
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9719
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9720
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9723
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9724
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9726
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9727
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9733
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9734
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9736
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9737
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9741
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9744
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9748
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9751
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9752
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9754
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9755
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9758
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9759
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9762
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9763
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9765
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9766
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9770
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9771
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9774
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9775
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9777
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9778
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9782
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9783
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9785
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9786
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9789
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9791
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9792
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9794
namespace BoxTrial.VAt_c070
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox9694.whole_ok BoxTrial.VBox9694.node_checks BoxTrial.VBox9694.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9694
/-- archive line 9694: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9694 : BoxMarginAt BoxTrial.VBox9694.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9694.whole_ok BoxTrial.VBox9694.node_checks (by decide +kernel)
theorem marginK_9694 : BoxMarginAt BoxTrial.VBox9694.target (floorOfK 4000 9694 BoxTrial.VBox9694.target) :=
  boxMarginAt_mono marginAt_9694 (by decide +kernel)
open private BoxTrial.VBox9695.whole_ok BoxTrial.VBox9695.node_checks BoxTrial.VBox9695.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9695
/-- archive line 9695: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9695 : BoxMarginAt BoxTrial.VBox9695.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9695.whole_ok BoxTrial.VBox9695.node_checks (by decide +kernel)
theorem marginK_9695 : BoxMarginAt BoxTrial.VBox9695.target (floorOfK 4000 9695 BoxTrial.VBox9695.target) :=
  boxMarginAt_mono marginAt_9695 (by decide +kernel)
open private BoxTrial.VBox9697.whole_ok BoxTrial.VBox9697.node_checks BoxTrial.VBox9697.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9697
/-- archive line 9697: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9697 : BoxMarginAt BoxTrial.VBox9697.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9697.whole_ok BoxTrial.VBox9697.node_checks (by decide +kernel)
theorem marginK_9697 : BoxMarginAt BoxTrial.VBox9697.target (floorOfK 4000 9697 BoxTrial.VBox9697.target) :=
  boxMarginAt_mono marginAt_9697 (by decide +kernel)
open private BoxTrial.VBox9699.whole_ok BoxTrial.VBox9699.node_checks BoxTrial.VBox9699.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9699
/-- archive line 9699: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9699 : BoxMarginAt BoxTrial.VBox9699.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9699.whole_ok BoxTrial.VBox9699.node_checks (by decide +kernel)
theorem marginK_9699 : BoxMarginAt BoxTrial.VBox9699.target (floorOfK 4000 9699 BoxTrial.VBox9699.target) :=
  boxMarginAt_mono marginAt_9699 (by decide +kernel)
open private BoxTrial.VBox9700.whole_ok BoxTrial.VBox9700.node_checks BoxTrial.VBox9700.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9700
/-- archive line 9700: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9700 : BoxMarginAt BoxTrial.VBox9700.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9700.whole_ok BoxTrial.VBox9700.node_checks (by decide +kernel)
theorem marginK_9700 : BoxMarginAt BoxTrial.VBox9700.target (floorOfK 4000 9700 BoxTrial.VBox9700.target) :=
  boxMarginAt_mono marginAt_9700 (by decide +kernel)
open private BoxTrial.VBox9704.whole_ok BoxTrial.VBox9704.node_checks BoxTrial.VBox9704.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9704
/-- archive line 9704: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9704 : BoxMarginAt BoxTrial.VBox9704.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9704.whole_ok BoxTrial.VBox9704.node_checks (by decide +kernel)
theorem marginK_9704 : BoxMarginAt BoxTrial.VBox9704.target (floorOfK 4000 9704 BoxTrial.VBox9704.target) :=
  boxMarginAt_mono marginAt_9704 (by decide +kernel)
open private BoxTrial.VBox9706.whole_ok BoxTrial.VBox9706.node_checks BoxTrial.VBox9706.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9706
/-- archive line 9706: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9706 : BoxMarginAt BoxTrial.VBox9706.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9706.whole_ok BoxTrial.VBox9706.node_checks (by decide +kernel)
theorem marginK_9706 : BoxMarginAt BoxTrial.VBox9706.target (floorOfK 4000 9706 BoxTrial.VBox9706.target) :=
  boxMarginAt_mono marginAt_9706 (by decide +kernel)
open private BoxTrial.VBox9707.whole_ok BoxTrial.VBox9707.node_checks BoxTrial.VBox9707.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9707
/-- archive line 9707: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9707 : BoxMarginAt BoxTrial.VBox9707.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9707.whole_ok BoxTrial.VBox9707.node_checks (by decide +kernel)
theorem marginK_9707 : BoxMarginAt BoxTrial.VBox9707.target (floorOfK 4000 9707 BoxTrial.VBox9707.target) :=
  boxMarginAt_mono marginAt_9707 (by decide +kernel)
open private BoxTrial.VBox9709.whole_ok BoxTrial.VBox9709.node_checks BoxTrial.VBox9709.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9709
/-- archive line 9709: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9709 : BoxMarginAt BoxTrial.VBox9709.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9709.whole_ok BoxTrial.VBox9709.node_checks (by decide +kernel)
theorem marginK_9709 : BoxMarginAt BoxTrial.VBox9709.target (floorOfK 4000 9709 BoxTrial.VBox9709.target) :=
  boxMarginAt_mono marginAt_9709 (by decide +kernel)
open private BoxTrial.VBox9711.whole_ok BoxTrial.VBox9711.node_checks BoxTrial.VBox9711.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9711
/-- archive line 9711: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9711 : BoxMarginAt BoxTrial.VBox9711.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9711.whole_ok BoxTrial.VBox9711.node_checks (by decide +kernel)
theorem marginK_9711 : BoxMarginAt BoxTrial.VBox9711.target (floorOfK 4000 9711 BoxTrial.VBox9711.target) :=
  boxMarginAt_mono marginAt_9711 (by decide +kernel)
open private BoxTrial.VBox9712.whole_ok BoxTrial.VBox9712.node_checks BoxTrial.VBox9712.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9712
/-- archive line 9712: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9712 : BoxMarginAt BoxTrial.VBox9712.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9712.whole_ok BoxTrial.VBox9712.node_checks (by decide +kernel)
theorem marginK_9712 : BoxMarginAt BoxTrial.VBox9712.target (floorOfK 4000 9712 BoxTrial.VBox9712.target) :=
  boxMarginAt_mono marginAt_9712 (by decide +kernel)
open private BoxTrial.VBox9716.whole_ok BoxTrial.VBox9716.node_checks BoxTrial.VBox9716.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9716
/-- archive line 9716: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9716 : BoxMarginAt BoxTrial.VBox9716.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9716.whole_ok BoxTrial.VBox9716.node_checks (by decide +kernel)
theorem marginK_9716 : BoxMarginAt BoxTrial.VBox9716.target (floorOfK 4000 9716 BoxTrial.VBox9716.target) :=
  boxMarginAt_mono marginAt_9716 (by decide +kernel)
open private BoxTrial.VBox9717.whole_ok BoxTrial.VBox9717.node_checks BoxTrial.VBox9717.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9717
/-- archive line 9717: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9717 : BoxMarginAt BoxTrial.VBox9717.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9717.whole_ok BoxTrial.VBox9717.node_checks (by decide +kernel)
theorem marginK_9717 : BoxMarginAt BoxTrial.VBox9717.target (floorOfK 4000 9717 BoxTrial.VBox9717.target) :=
  boxMarginAt_mono marginAt_9717 (by decide +kernel)
open private BoxTrial.VBox9719.whole_ok BoxTrial.VBox9719.node_checks BoxTrial.VBox9719.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9719
/-- archive line 9719: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9719 : BoxMarginAt BoxTrial.VBox9719.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9719.whole_ok BoxTrial.VBox9719.node_checks (by decide +kernel)
theorem marginK_9719 : BoxMarginAt BoxTrial.VBox9719.target (floorOfK 4000 9719 BoxTrial.VBox9719.target) :=
  boxMarginAt_mono marginAt_9719 (by decide +kernel)
open private BoxTrial.VBox9720.whole_ok BoxTrial.VBox9720.node_checks BoxTrial.VBox9720.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9720
/-- archive line 9720: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9720 : BoxMarginAt BoxTrial.VBox9720.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9720.whole_ok BoxTrial.VBox9720.node_checks (by decide +kernel)
theorem marginK_9720 : BoxMarginAt BoxTrial.VBox9720.target (floorOfK 4000 9720 BoxTrial.VBox9720.target) :=
  boxMarginAt_mono marginAt_9720 (by decide +kernel)
open private BoxTrial.VBox9723.whole_ok BoxTrial.VBox9723.node_checks BoxTrial.VBox9723.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9723
/-- archive line 9723: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9723 : BoxMarginAt BoxTrial.VBox9723.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9723.whole_ok BoxTrial.VBox9723.node_checks (by decide +kernel)
theorem marginK_9723 : BoxMarginAt BoxTrial.VBox9723.target (floorOfK 4000 9723 BoxTrial.VBox9723.target) :=
  boxMarginAt_mono marginAt_9723 (by decide +kernel)
open private BoxTrial.VBox9724.whole_ok BoxTrial.VBox9724.node_checks BoxTrial.VBox9724.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9724
/-- archive line 9724: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9724 : BoxMarginAt BoxTrial.VBox9724.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9724.whole_ok BoxTrial.VBox9724.node_checks (by decide +kernel)
theorem marginK_9724 : BoxMarginAt BoxTrial.VBox9724.target (floorOfK 4000 9724 BoxTrial.VBox9724.target) :=
  boxMarginAt_mono marginAt_9724 (by decide +kernel)
open private BoxTrial.VBox9726.whole_ok BoxTrial.VBox9726.node_checks BoxTrial.VBox9726.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9726
/-- archive line 9726: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9726 : BoxMarginAt BoxTrial.VBox9726.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9726.whole_ok BoxTrial.VBox9726.node_checks (by decide +kernel)
theorem marginK_9726 : BoxMarginAt BoxTrial.VBox9726.target (floorOfK 4000 9726 BoxTrial.VBox9726.target) :=
  boxMarginAt_mono marginAt_9726 (by decide +kernel)
open private BoxTrial.VBox9727.whole_ok BoxTrial.VBox9727.node_checks BoxTrial.VBox9727.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9727
/-- archive line 9727: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9727 : BoxMarginAt BoxTrial.VBox9727.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9727.whole_ok BoxTrial.VBox9727.node_checks (by decide +kernel)
theorem marginK_9727 : BoxMarginAt BoxTrial.VBox9727.target (floorOfK 4000 9727 BoxTrial.VBox9727.target) :=
  boxMarginAt_mono marginAt_9727 (by decide +kernel)
open private BoxTrial.VBox9733.whole_ok BoxTrial.VBox9733.node_checks BoxTrial.VBox9733.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9733
/-- archive line 9733: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9733 : BoxMarginAt BoxTrial.VBox9733.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9733.whole_ok BoxTrial.VBox9733.node_checks (by decide +kernel)
theorem marginK_9733 : BoxMarginAt BoxTrial.VBox9733.target (floorOfK 4000 9733 BoxTrial.VBox9733.target) :=
  boxMarginAt_mono marginAt_9733 (by decide +kernel)
open private BoxTrial.VBox9734.whole_ok BoxTrial.VBox9734.node_checks BoxTrial.VBox9734.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9734
/-- archive line 9734: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9734 : BoxMarginAt BoxTrial.VBox9734.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9734.whole_ok BoxTrial.VBox9734.node_checks (by decide +kernel)
theorem marginK_9734 : BoxMarginAt BoxTrial.VBox9734.target (floorOfK 4000 9734 BoxTrial.VBox9734.target) :=
  boxMarginAt_mono marginAt_9734 (by decide +kernel)
open private BoxTrial.VBox9736.whole_ok BoxTrial.VBox9736.node_checks BoxTrial.VBox9736.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9736
/-- archive line 9736: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9736 : BoxMarginAt BoxTrial.VBox9736.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9736.whole_ok BoxTrial.VBox9736.node_checks (by decide +kernel)
theorem marginK_9736 : BoxMarginAt BoxTrial.VBox9736.target (floorOfK 4000 9736 BoxTrial.VBox9736.target) :=
  boxMarginAt_mono marginAt_9736 (by decide +kernel)
open private BoxTrial.VBox9737.whole_ok BoxTrial.VBox9737.node_checks BoxTrial.VBox9737.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9737
/-- archive line 9737: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9737 : BoxMarginAt BoxTrial.VBox9737.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9737.whole_ok BoxTrial.VBox9737.node_checks (by decide +kernel)
theorem marginK_9737 : BoxMarginAt BoxTrial.VBox9737.target (floorOfK 4000 9737 BoxTrial.VBox9737.target) :=
  boxMarginAt_mono marginAt_9737 (by decide +kernel)
open private BoxTrial.VBox9741.whole_ok BoxTrial.VBox9741.node_checks BoxTrial.VBox9741.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9741
/-- archive line 9741: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9741 : BoxMarginAt BoxTrial.VBox9741.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9741.whole_ok BoxTrial.VBox9741.node_checks (by decide +kernel)
theorem marginK_9741 : BoxMarginAt BoxTrial.VBox9741.target (floorOfK 4000 9741 BoxTrial.VBox9741.target) :=
  boxMarginAt_mono marginAt_9741 (by decide +kernel)
open private BoxTrial.VBox9744.whole_ok BoxTrial.VBox9744.node_checks BoxTrial.VBox9744.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9744
/-- archive line 9744: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9744 : BoxMarginAt BoxTrial.VBox9744.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9744.whole_ok BoxTrial.VBox9744.node_checks (by decide +kernel)
theorem marginK_9744 : BoxMarginAt BoxTrial.VBox9744.target (floorOfK 4000 9744 BoxTrial.VBox9744.target) :=
  boxMarginAt_mono marginAt_9744 (by decide +kernel)
open private BoxTrial.VBox9748.whole_ok BoxTrial.VBox9748.node_checks BoxTrial.VBox9748.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9748
/-- archive line 9748: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9748 : BoxMarginAt BoxTrial.VBox9748.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9748.whole_ok BoxTrial.VBox9748.node_checks (by decide +kernel)
theorem marginK_9748 : BoxMarginAt BoxTrial.VBox9748.target (floorOfK 4000 9748 BoxTrial.VBox9748.target) :=
  boxMarginAt_mono marginAt_9748 (by decide +kernel)
open private BoxTrial.VBox9751.whole_ok BoxTrial.VBox9751.node_checks BoxTrial.VBox9751.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9751
/-- archive line 9751: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9751 : BoxMarginAt BoxTrial.VBox9751.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9751.whole_ok BoxTrial.VBox9751.node_checks (by decide +kernel)
theorem marginK_9751 : BoxMarginAt BoxTrial.VBox9751.target (floorOfK 4000 9751 BoxTrial.VBox9751.target) :=
  boxMarginAt_mono marginAt_9751 (by decide +kernel)
open private BoxTrial.VBox9752.whole_ok BoxTrial.VBox9752.node_checks BoxTrial.VBox9752.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9752
/-- archive line 9752: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9752 : BoxMarginAt BoxTrial.VBox9752.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9752.whole_ok BoxTrial.VBox9752.node_checks (by decide +kernel)
theorem marginK_9752 : BoxMarginAt BoxTrial.VBox9752.target (floorOfK 4000 9752 BoxTrial.VBox9752.target) :=
  boxMarginAt_mono marginAt_9752 (by decide +kernel)
open private BoxTrial.VBox9754.whole_ok BoxTrial.VBox9754.node_checks BoxTrial.VBox9754.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9754
/-- archive line 9754: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9754 : BoxMarginAt BoxTrial.VBox9754.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9754.whole_ok BoxTrial.VBox9754.node_checks (by decide +kernel)
theorem marginK_9754 : BoxMarginAt BoxTrial.VBox9754.target (floorOfK 4000 9754 BoxTrial.VBox9754.target) :=
  boxMarginAt_mono marginAt_9754 (by decide +kernel)
open private BoxTrial.VBox9755.whole_ok BoxTrial.VBox9755.node_checks BoxTrial.VBox9755.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9755
/-- archive line 9755: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9755 : BoxMarginAt BoxTrial.VBox9755.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9755.whole_ok BoxTrial.VBox9755.node_checks (by decide +kernel)
theorem marginK_9755 : BoxMarginAt BoxTrial.VBox9755.target (floorOfK 4000 9755 BoxTrial.VBox9755.target) :=
  boxMarginAt_mono marginAt_9755 (by decide +kernel)
open private BoxTrial.VBox9758.whole_ok BoxTrial.VBox9758.node_checks BoxTrial.VBox9758.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9758
/-- archive line 9758: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9758 : BoxMarginAt BoxTrial.VBox9758.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9758.whole_ok BoxTrial.VBox9758.node_checks (by decide +kernel)
theorem marginK_9758 : BoxMarginAt BoxTrial.VBox9758.target (floorOfK 4000 9758 BoxTrial.VBox9758.target) :=
  boxMarginAt_mono marginAt_9758 (by decide +kernel)
open private BoxTrial.VBox9759.whole_ok BoxTrial.VBox9759.node_checks BoxTrial.VBox9759.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9759
/-- archive line 9759: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9759 : BoxMarginAt BoxTrial.VBox9759.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9759.whole_ok BoxTrial.VBox9759.node_checks (by decide +kernel)
theorem marginK_9759 : BoxMarginAt BoxTrial.VBox9759.target (floorOfK 4000 9759 BoxTrial.VBox9759.target) :=
  boxMarginAt_mono marginAt_9759 (by decide +kernel)
open private BoxTrial.VBox9762.whole_ok BoxTrial.VBox9762.node_checks BoxTrial.VBox9762.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9762
/-- archive line 9762: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9762 : BoxMarginAt BoxTrial.VBox9762.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9762.whole_ok BoxTrial.VBox9762.node_checks (by decide +kernel)
theorem marginK_9762 : BoxMarginAt BoxTrial.VBox9762.target (floorOfK 4000 9762 BoxTrial.VBox9762.target) :=
  boxMarginAt_mono marginAt_9762 (by decide +kernel)
open private BoxTrial.VBox9763.whole_ok BoxTrial.VBox9763.node_checks BoxTrial.VBox9763.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9763
/-- archive line 9763: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9763 : BoxMarginAt BoxTrial.VBox9763.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9763.whole_ok BoxTrial.VBox9763.node_checks (by decide +kernel)
theorem marginK_9763 : BoxMarginAt BoxTrial.VBox9763.target (floorOfK 4000 9763 BoxTrial.VBox9763.target) :=
  boxMarginAt_mono marginAt_9763 (by decide +kernel)
open private BoxTrial.VBox9765.whole_ok BoxTrial.VBox9765.node_checks BoxTrial.VBox9765.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9765
/-- archive line 9765: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9765 : BoxMarginAt BoxTrial.VBox9765.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9765.whole_ok BoxTrial.VBox9765.node_checks (by decide +kernel)
theorem marginK_9765 : BoxMarginAt BoxTrial.VBox9765.target (floorOfK 4000 9765 BoxTrial.VBox9765.target) :=
  boxMarginAt_mono marginAt_9765 (by decide +kernel)
open private BoxTrial.VBox9766.whole_ok BoxTrial.VBox9766.node_checks BoxTrial.VBox9766.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9766
/-- archive line 9766: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9766 : BoxMarginAt BoxTrial.VBox9766.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9766.whole_ok BoxTrial.VBox9766.node_checks (by decide +kernel)
theorem marginK_9766 : BoxMarginAt BoxTrial.VBox9766.target (floorOfK 4000 9766 BoxTrial.VBox9766.target) :=
  boxMarginAt_mono marginAt_9766 (by decide +kernel)
open private BoxTrial.VBox9770.whole_ok BoxTrial.VBox9770.node_checks BoxTrial.VBox9770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9770
/-- archive line 9770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9770 : BoxMarginAt BoxTrial.VBox9770.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9770.whole_ok BoxTrial.VBox9770.node_checks (by decide +kernel)
theorem marginK_9770 : BoxMarginAt BoxTrial.VBox9770.target (floorOfK 4000 9770 BoxTrial.VBox9770.target) :=
  boxMarginAt_mono marginAt_9770 (by decide +kernel)
open private BoxTrial.VBox9771.whole_ok BoxTrial.VBox9771.node_checks BoxTrial.VBox9771.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9771
/-- archive line 9771: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9771 : BoxMarginAt BoxTrial.VBox9771.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9771.whole_ok BoxTrial.VBox9771.node_checks (by decide +kernel)
theorem marginK_9771 : BoxMarginAt BoxTrial.VBox9771.target (floorOfK 4000 9771 BoxTrial.VBox9771.target) :=
  boxMarginAt_mono marginAt_9771 (by decide +kernel)
open private BoxTrial.VBox9774.whole_ok BoxTrial.VBox9774.node_checks BoxTrial.VBox9774.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9774
/-- archive line 9774: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9774 : BoxMarginAt BoxTrial.VBox9774.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9774.whole_ok BoxTrial.VBox9774.node_checks (by decide +kernel)
theorem marginK_9774 : BoxMarginAt BoxTrial.VBox9774.target (floorOfK 4000 9774 BoxTrial.VBox9774.target) :=
  boxMarginAt_mono marginAt_9774 (by decide +kernel)
open private BoxTrial.VBox9775.whole_ok BoxTrial.VBox9775.node_checks BoxTrial.VBox9775.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9775
/-- archive line 9775: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9775 : BoxMarginAt BoxTrial.VBox9775.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9775.whole_ok BoxTrial.VBox9775.node_checks (by decide +kernel)
theorem marginK_9775 : BoxMarginAt BoxTrial.VBox9775.target (floorOfK 4000 9775 BoxTrial.VBox9775.target) :=
  boxMarginAt_mono marginAt_9775 (by decide +kernel)
open private BoxTrial.VBox9777.whole_ok BoxTrial.VBox9777.node_checks BoxTrial.VBox9777.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9777
/-- archive line 9777: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9777 : BoxMarginAt BoxTrial.VBox9777.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9777.whole_ok BoxTrial.VBox9777.node_checks (by decide +kernel)
theorem marginK_9777 : BoxMarginAt BoxTrial.VBox9777.target (floorOfK 4000 9777 BoxTrial.VBox9777.target) :=
  boxMarginAt_mono marginAt_9777 (by decide +kernel)
open private BoxTrial.VBox9778.whole_ok BoxTrial.VBox9778.node_checks BoxTrial.VBox9778.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9778
/-- archive line 9778: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9778 : BoxMarginAt BoxTrial.VBox9778.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9778.whole_ok BoxTrial.VBox9778.node_checks (by decide +kernel)
theorem marginK_9778 : BoxMarginAt BoxTrial.VBox9778.target (floorOfK 4000 9778 BoxTrial.VBox9778.target) :=
  boxMarginAt_mono marginAt_9778 (by decide +kernel)
open private BoxTrial.VBox9782.whole_ok BoxTrial.VBox9782.node_checks BoxTrial.VBox9782.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9782
/-- archive line 9782: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9782 : BoxMarginAt BoxTrial.VBox9782.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9782.whole_ok BoxTrial.VBox9782.node_checks (by decide +kernel)
theorem marginK_9782 : BoxMarginAt BoxTrial.VBox9782.target (floorOfK 4000 9782 BoxTrial.VBox9782.target) :=
  boxMarginAt_mono marginAt_9782 (by decide +kernel)
open private BoxTrial.VBox9783.whole_ok BoxTrial.VBox9783.node_checks BoxTrial.VBox9783.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9783
/-- archive line 9783: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9783 : BoxMarginAt BoxTrial.VBox9783.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9783.whole_ok BoxTrial.VBox9783.node_checks (by decide +kernel)
theorem marginK_9783 : BoxMarginAt BoxTrial.VBox9783.target (floorOfK 4000 9783 BoxTrial.VBox9783.target) :=
  boxMarginAt_mono marginAt_9783 (by decide +kernel)
open private BoxTrial.VBox9785.whole_ok BoxTrial.VBox9785.node_checks BoxTrial.VBox9785.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9785
/-- archive line 9785: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9785 : BoxMarginAt BoxTrial.VBox9785.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9785.whole_ok BoxTrial.VBox9785.node_checks (by decide +kernel)
theorem marginK_9785 : BoxMarginAt BoxTrial.VBox9785.target (floorOfK 4000 9785 BoxTrial.VBox9785.target) :=
  boxMarginAt_mono marginAt_9785 (by decide +kernel)
open private BoxTrial.VBox9786.whole_ok BoxTrial.VBox9786.node_checks BoxTrial.VBox9786.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9786
/-- archive line 9786: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9786 : BoxMarginAt BoxTrial.VBox9786.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9786.whole_ok BoxTrial.VBox9786.node_checks (by decide +kernel)
theorem marginK_9786 : BoxMarginAt BoxTrial.VBox9786.target (floorOfK 4000 9786 BoxTrial.VBox9786.target) :=
  boxMarginAt_mono marginAt_9786 (by decide +kernel)
open private BoxTrial.VBox9789.whole_ok BoxTrial.VBox9789.node_checks BoxTrial.VBox9789.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9789
/-- archive line 9789: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9789 : BoxMarginAt BoxTrial.VBox9789.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9789.whole_ok BoxTrial.VBox9789.node_checks (by decide +kernel)
theorem marginK_9789 : BoxMarginAt BoxTrial.VBox9789.target (floorOfK 4000 9789 BoxTrial.VBox9789.target) :=
  boxMarginAt_mono marginAt_9789 (by decide +kernel)
open private BoxTrial.VBox9791.whole_ok BoxTrial.VBox9791.node_checks BoxTrial.VBox9791.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9791
/-- archive line 9791: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9791 : BoxMarginAt BoxTrial.VBox9791.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9791.whole_ok BoxTrial.VBox9791.node_checks (by decide +kernel)
theorem marginK_9791 : BoxMarginAt BoxTrial.VBox9791.target (floorOfK 4000 9791 BoxTrial.VBox9791.target) :=
  boxMarginAt_mono marginAt_9791 (by decide +kernel)
open private BoxTrial.VBox9792.whole_ok BoxTrial.VBox9792.node_checks BoxTrial.VBox9792.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9792
/-- archive line 9792: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9792 : BoxMarginAt BoxTrial.VBox9792.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9792.whole_ok BoxTrial.VBox9792.node_checks (by decide +kernel)
theorem marginK_9792 : BoxMarginAt BoxTrial.VBox9792.target (floorOfK 4000 9792 BoxTrial.VBox9792.target) :=
  boxMarginAt_mono marginAt_9792 (by decide +kernel)
open private BoxTrial.VBox9794.whole_ok BoxTrial.VBox9794.node_checks BoxTrial.VBox9794.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9794
/-- archive line 9794: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9794 : BoxMarginAt BoxTrial.VBox9794.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9794.whole_ok BoxTrial.VBox9794.node_checks (by decide +kernel)
theorem marginK_9794 : BoxMarginAt BoxTrial.VBox9794.target (floorOfK 4000 9794 BoxTrial.VBox9794.target) :=
  boxMarginAt_mono marginAt_9794 (by decide +kernel)
end BoxTrial.VAt_c070
