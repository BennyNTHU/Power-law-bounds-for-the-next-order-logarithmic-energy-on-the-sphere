import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12659
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12660
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12662
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12671
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12672
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12674
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12675
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12678
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12679
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12681
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12682
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12686
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12687
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12690
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12691
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12694
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12699
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12700
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12703
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12704
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12710
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12712
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12713
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12716
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12717
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12720
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12725
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12727
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12728
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12731
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12732
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12739
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12752
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12753
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12755
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12756
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12759
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12760
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12762
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12763
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12767
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12768
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12770
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12772
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12773
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12776
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12777
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12779
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12781
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12782
namespace BoxTrial.VAt_c087
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox12659.whole_ok BoxTrial.VBox12659.node_checks BoxTrial.VBox12659.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12659
/-- archive line 12659: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12659 : BoxMarginAt BoxTrial.VBox12659.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12659.whole_ok BoxTrial.VBox12659.node_checks (by decide +kernel)
theorem marginK_12659 : BoxMarginAt BoxTrial.VBox12659.target (floorOfK 4000 12659 BoxTrial.VBox12659.target) :=
  boxMarginAt_mono marginAt_12659 (by decide +kernel)
open private BoxTrial.VBox12660.whole_ok BoxTrial.VBox12660.node_checks BoxTrial.VBox12660.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12660
/-- archive line 12660: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12660 : BoxMarginAt BoxTrial.VBox12660.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12660.whole_ok BoxTrial.VBox12660.node_checks (by decide +kernel)
theorem marginK_12660 : BoxMarginAt BoxTrial.VBox12660.target (floorOfK 4000 12660 BoxTrial.VBox12660.target) :=
  boxMarginAt_mono marginAt_12660 (by decide +kernel)
open private BoxTrial.VBox12662.whole_ok BoxTrial.VBox12662.node_checks BoxTrial.VBox12662.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12662
/-- archive line 12662: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12662 : BoxMarginAt BoxTrial.VBox12662.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12662.whole_ok BoxTrial.VBox12662.node_checks (by decide +kernel)
theorem marginK_12662 : BoxMarginAt BoxTrial.VBox12662.target (floorOfK 4000 12662 BoxTrial.VBox12662.target) :=
  boxMarginAt_mono marginAt_12662 (by decide +kernel)
open private BoxTrial.VBox12671.whole_ok BoxTrial.VBox12671.node_checks BoxTrial.VBox12671.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12671
/-- archive line 12671: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12671 : BoxMarginAt BoxTrial.VBox12671.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12671.whole_ok BoxTrial.VBox12671.node_checks (by decide +kernel)
theorem marginK_12671 : BoxMarginAt BoxTrial.VBox12671.target (floorOfK 4000 12671 BoxTrial.VBox12671.target) :=
  boxMarginAt_mono marginAt_12671 (by decide +kernel)
open private BoxTrial.VBox12672.whole_ok BoxTrial.VBox12672.node_checks BoxTrial.VBox12672.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12672
/-- archive line 12672: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12672 : BoxMarginAt BoxTrial.VBox12672.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12672.whole_ok BoxTrial.VBox12672.node_checks (by decide +kernel)
theorem marginK_12672 : BoxMarginAt BoxTrial.VBox12672.target (floorOfK 4000 12672 BoxTrial.VBox12672.target) :=
  boxMarginAt_mono marginAt_12672 (by decide +kernel)
open private BoxTrial.VBox12674.whole_ok BoxTrial.VBox12674.node_checks BoxTrial.VBox12674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12674
/-- archive line 12674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12674 : BoxMarginAt BoxTrial.VBox12674.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12674.whole_ok BoxTrial.VBox12674.node_checks (by decide +kernel)
theorem marginK_12674 : BoxMarginAt BoxTrial.VBox12674.target (floorOfK 4000 12674 BoxTrial.VBox12674.target) :=
  boxMarginAt_mono marginAt_12674 (by decide +kernel)
open private BoxTrial.VBox12675.whole_ok BoxTrial.VBox12675.node_checks BoxTrial.VBox12675.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12675
/-- archive line 12675: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12675 : BoxMarginAt BoxTrial.VBox12675.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12675.whole_ok BoxTrial.VBox12675.node_checks (by decide +kernel)
theorem marginK_12675 : BoxMarginAt BoxTrial.VBox12675.target (floorOfK 4000 12675 BoxTrial.VBox12675.target) :=
  boxMarginAt_mono marginAt_12675 (by decide +kernel)
open private BoxTrial.VBox12678.whole_ok BoxTrial.VBox12678.node_checks BoxTrial.VBox12678.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12678
/-- archive line 12678: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12678 : BoxMarginAt BoxTrial.VBox12678.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12678.whole_ok BoxTrial.VBox12678.node_checks (by decide +kernel)
theorem marginK_12678 : BoxMarginAt BoxTrial.VBox12678.target (floorOfK 4000 12678 BoxTrial.VBox12678.target) :=
  boxMarginAt_mono marginAt_12678 (by decide +kernel)
open private BoxTrial.VBox12679.whole_ok BoxTrial.VBox12679.node_checks BoxTrial.VBox12679.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12679
/-- archive line 12679: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12679 : BoxMarginAt BoxTrial.VBox12679.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12679.whole_ok BoxTrial.VBox12679.node_checks (by decide +kernel)
theorem marginK_12679 : BoxMarginAt BoxTrial.VBox12679.target (floorOfK 4000 12679 BoxTrial.VBox12679.target) :=
  boxMarginAt_mono marginAt_12679 (by decide +kernel)
open private BoxTrial.VBox12681.whole_ok BoxTrial.VBox12681.node_checks BoxTrial.VBox12681.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12681
/-- archive line 12681: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12681 : BoxMarginAt BoxTrial.VBox12681.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12681.whole_ok BoxTrial.VBox12681.node_checks (by decide +kernel)
theorem marginK_12681 : BoxMarginAt BoxTrial.VBox12681.target (floorOfK 4000 12681 BoxTrial.VBox12681.target) :=
  boxMarginAt_mono marginAt_12681 (by decide +kernel)
open private BoxTrial.VBox12682.whole_ok BoxTrial.VBox12682.node_checks BoxTrial.VBox12682.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12682
/-- archive line 12682: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12682 : BoxMarginAt BoxTrial.VBox12682.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12682.whole_ok BoxTrial.VBox12682.node_checks (by decide +kernel)
theorem marginK_12682 : BoxMarginAt BoxTrial.VBox12682.target (floorOfK 4000 12682 BoxTrial.VBox12682.target) :=
  boxMarginAt_mono marginAt_12682 (by decide +kernel)
open private BoxTrial.VBox12686.whole_ok BoxTrial.VBox12686.node_checks BoxTrial.VBox12686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12686
/-- archive line 12686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12686 : BoxMarginAt BoxTrial.VBox12686.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12686.whole_ok BoxTrial.VBox12686.node_checks (by decide +kernel)
theorem marginK_12686 : BoxMarginAt BoxTrial.VBox12686.target (floorOfK 4000 12686 BoxTrial.VBox12686.target) :=
  boxMarginAt_mono marginAt_12686 (by decide +kernel)
open private BoxTrial.VBox12687.whole_ok BoxTrial.VBox12687.node_checks BoxTrial.VBox12687.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12687
/-- archive line 12687: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12687 : BoxMarginAt BoxTrial.VBox12687.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12687.whole_ok BoxTrial.VBox12687.node_checks (by decide +kernel)
theorem marginK_12687 : BoxMarginAt BoxTrial.VBox12687.target (floorOfK 4000 12687 BoxTrial.VBox12687.target) :=
  boxMarginAt_mono marginAt_12687 (by decide +kernel)
open private BoxTrial.VBox12690.whole_ok BoxTrial.VBox12690.node_checks BoxTrial.VBox12690.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12690
/-- archive line 12690: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12690 : BoxMarginAt BoxTrial.VBox12690.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12690.whole_ok BoxTrial.VBox12690.node_checks (by decide +kernel)
theorem marginK_12690 : BoxMarginAt BoxTrial.VBox12690.target (floorOfK 4000 12690 BoxTrial.VBox12690.target) :=
  boxMarginAt_mono marginAt_12690 (by decide +kernel)
open private BoxTrial.VBox12691.whole_ok BoxTrial.VBox12691.node_checks BoxTrial.VBox12691.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12691
/-- archive line 12691: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12691 : BoxMarginAt BoxTrial.VBox12691.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12691.whole_ok BoxTrial.VBox12691.node_checks (by decide +kernel)
theorem marginK_12691 : BoxMarginAt BoxTrial.VBox12691.target (floorOfK 4000 12691 BoxTrial.VBox12691.target) :=
  boxMarginAt_mono marginAt_12691 (by decide +kernel)
open private BoxTrial.VBox12694.whole_ok BoxTrial.VBox12694.node_checks BoxTrial.VBox12694.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12694
/-- archive line 12694: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12694 : BoxMarginAt BoxTrial.VBox12694.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12694.whole_ok BoxTrial.VBox12694.node_checks (by decide +kernel)
theorem marginK_12694 : BoxMarginAt BoxTrial.VBox12694.target (floorOfK 4000 12694 BoxTrial.VBox12694.target) :=
  boxMarginAt_mono marginAt_12694 (by decide +kernel)
open private BoxTrial.VBox12699.whole_ok BoxTrial.VBox12699.node_checks BoxTrial.VBox12699.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12699
/-- archive line 12699: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12699 : BoxMarginAt BoxTrial.VBox12699.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12699.whole_ok BoxTrial.VBox12699.node_checks (by decide +kernel)
theorem marginK_12699 : BoxMarginAt BoxTrial.VBox12699.target (floorOfK 4000 12699 BoxTrial.VBox12699.target) :=
  boxMarginAt_mono marginAt_12699 (by decide +kernel)
open private BoxTrial.VBox12700.whole_ok BoxTrial.VBox12700.node_checks BoxTrial.VBox12700.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12700
/-- archive line 12700: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12700 : BoxMarginAt BoxTrial.VBox12700.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12700.whole_ok BoxTrial.VBox12700.node_checks (by decide +kernel)
theorem marginK_12700 : BoxMarginAt BoxTrial.VBox12700.target (floorOfK 4000 12700 BoxTrial.VBox12700.target) :=
  boxMarginAt_mono marginAt_12700 (by decide +kernel)
open private BoxTrial.VBox12703.whole_ok BoxTrial.VBox12703.node_checks BoxTrial.VBox12703.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12703
/-- archive line 12703: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12703 : BoxMarginAt BoxTrial.VBox12703.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12703.whole_ok BoxTrial.VBox12703.node_checks (by decide +kernel)
theorem marginK_12703 : BoxMarginAt BoxTrial.VBox12703.target (floorOfK 4000 12703 BoxTrial.VBox12703.target) :=
  boxMarginAt_mono marginAt_12703 (by decide +kernel)
open private BoxTrial.VBox12704.whole_ok BoxTrial.VBox12704.node_checks BoxTrial.VBox12704.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12704
/-- archive line 12704: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12704 : BoxMarginAt BoxTrial.VBox12704.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12704.whole_ok BoxTrial.VBox12704.node_checks (by decide +kernel)
theorem marginK_12704 : BoxMarginAt BoxTrial.VBox12704.target (floorOfK 4000 12704 BoxTrial.VBox12704.target) :=
  boxMarginAt_mono marginAt_12704 (by decide +kernel)
open private BoxTrial.VBox12710.whole_ok BoxTrial.VBox12710.node_checks BoxTrial.VBox12710.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12710
/-- archive line 12710: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12710 : BoxMarginAt BoxTrial.VBox12710.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12710.whole_ok BoxTrial.VBox12710.node_checks (by decide +kernel)
theorem marginK_12710 : BoxMarginAt BoxTrial.VBox12710.target (floorOfK 4000 12710 BoxTrial.VBox12710.target) :=
  boxMarginAt_mono marginAt_12710 (by decide +kernel)
open private BoxTrial.VBox12712.whole_ok BoxTrial.VBox12712.node_checks BoxTrial.VBox12712.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12712
/-- archive line 12712: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12712 : BoxMarginAt BoxTrial.VBox12712.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12712.whole_ok BoxTrial.VBox12712.node_checks (by decide +kernel)
theorem marginK_12712 : BoxMarginAt BoxTrial.VBox12712.target (floorOfK 4000 12712 BoxTrial.VBox12712.target) :=
  boxMarginAt_mono marginAt_12712 (by decide +kernel)
open private BoxTrial.VBox12713.whole_ok BoxTrial.VBox12713.node_checks BoxTrial.VBox12713.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12713
/-- archive line 12713: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12713 : BoxMarginAt BoxTrial.VBox12713.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12713.whole_ok BoxTrial.VBox12713.node_checks (by decide +kernel)
theorem marginK_12713 : BoxMarginAt BoxTrial.VBox12713.target (floorOfK 4000 12713 BoxTrial.VBox12713.target) :=
  boxMarginAt_mono marginAt_12713 (by decide +kernel)
open private BoxTrial.VBox12716.whole_ok BoxTrial.VBox12716.node_checks BoxTrial.VBox12716.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12716
/-- archive line 12716: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12716 : BoxMarginAt BoxTrial.VBox12716.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12716.whole_ok BoxTrial.VBox12716.node_checks (by decide +kernel)
theorem marginK_12716 : BoxMarginAt BoxTrial.VBox12716.target (floorOfK 4000 12716 BoxTrial.VBox12716.target) :=
  boxMarginAt_mono marginAt_12716 (by decide +kernel)
open private BoxTrial.VBox12717.whole_ok BoxTrial.VBox12717.node_checks BoxTrial.VBox12717.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12717
/-- archive line 12717: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12717 : BoxMarginAt BoxTrial.VBox12717.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12717.whole_ok BoxTrial.VBox12717.node_checks (by decide +kernel)
theorem marginK_12717 : BoxMarginAt BoxTrial.VBox12717.target (floorOfK 4000 12717 BoxTrial.VBox12717.target) :=
  boxMarginAt_mono marginAt_12717 (by decide +kernel)
open private BoxTrial.VBox12720.whole_ok BoxTrial.VBox12720.node_checks BoxTrial.VBox12720.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12720
/-- archive line 12720: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12720 : BoxMarginAt BoxTrial.VBox12720.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12720.whole_ok BoxTrial.VBox12720.node_checks (by decide +kernel)
theorem marginK_12720 : BoxMarginAt BoxTrial.VBox12720.target (floorOfK 4000 12720 BoxTrial.VBox12720.target) :=
  boxMarginAt_mono marginAt_12720 (by decide +kernel)
open private BoxTrial.VBox12725.whole_ok BoxTrial.VBox12725.node_checks BoxTrial.VBox12725.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12725
/-- archive line 12725: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12725 : BoxMarginAt BoxTrial.VBox12725.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12725.whole_ok BoxTrial.VBox12725.node_checks (by decide +kernel)
theorem marginK_12725 : BoxMarginAt BoxTrial.VBox12725.target (floorOfK 4000 12725 BoxTrial.VBox12725.target) :=
  boxMarginAt_mono marginAt_12725 (by decide +kernel)
open private BoxTrial.VBox12727.whole_ok BoxTrial.VBox12727.node_checks BoxTrial.VBox12727.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12727
/-- archive line 12727: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12727 : BoxMarginAt BoxTrial.VBox12727.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12727.whole_ok BoxTrial.VBox12727.node_checks (by decide +kernel)
theorem marginK_12727 : BoxMarginAt BoxTrial.VBox12727.target (floorOfK 4000 12727 BoxTrial.VBox12727.target) :=
  boxMarginAt_mono marginAt_12727 (by decide +kernel)
open private BoxTrial.VBox12728.whole_ok BoxTrial.VBox12728.node_checks BoxTrial.VBox12728.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12728
/-- archive line 12728: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12728 : BoxMarginAt BoxTrial.VBox12728.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12728.whole_ok BoxTrial.VBox12728.node_checks (by decide +kernel)
theorem marginK_12728 : BoxMarginAt BoxTrial.VBox12728.target (floorOfK 4000 12728 BoxTrial.VBox12728.target) :=
  boxMarginAt_mono marginAt_12728 (by decide +kernel)
open private BoxTrial.VBox12731.whole_ok BoxTrial.VBox12731.node_checks BoxTrial.VBox12731.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12731
/-- archive line 12731: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12731 : BoxMarginAt BoxTrial.VBox12731.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12731.whole_ok BoxTrial.VBox12731.node_checks (by decide +kernel)
theorem marginK_12731 : BoxMarginAt BoxTrial.VBox12731.target (floorOfK 4000 12731 BoxTrial.VBox12731.target) :=
  boxMarginAt_mono marginAt_12731 (by decide +kernel)
open private BoxTrial.VBox12732.whole_ok BoxTrial.VBox12732.node_checks BoxTrial.VBox12732.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12732
/-- archive line 12732: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12732 : BoxMarginAt BoxTrial.VBox12732.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12732.whole_ok BoxTrial.VBox12732.node_checks (by decide +kernel)
theorem marginK_12732 : BoxMarginAt BoxTrial.VBox12732.target (floorOfK 4000 12732 BoxTrial.VBox12732.target) :=
  boxMarginAt_mono marginAt_12732 (by decide +kernel)
open private BoxTrial.VBox12739.whole_ok BoxTrial.VBox12739.node_checks BoxTrial.VBox12739.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12739
/-- archive line 12739: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12739 : BoxMarginAt BoxTrial.VBox12739.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12739.whole_ok BoxTrial.VBox12739.node_checks (by decide +kernel)
theorem marginK_12739 : BoxMarginAt BoxTrial.VBox12739.target (floorOfK 4000 12739 BoxTrial.VBox12739.target) :=
  boxMarginAt_mono marginAt_12739 (by decide +kernel)
open private BoxTrial.VBox12752.whole_ok BoxTrial.VBox12752.node_checks BoxTrial.VBox12752.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12752
/-- archive line 12752: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12752 : BoxMarginAt BoxTrial.VBox12752.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12752.whole_ok BoxTrial.VBox12752.node_checks (by decide +kernel)
theorem marginK_12752 : BoxMarginAt BoxTrial.VBox12752.target (floorOfK 4000 12752 BoxTrial.VBox12752.target) :=
  boxMarginAt_mono marginAt_12752 (by decide +kernel)
open private BoxTrial.VBox12753.whole_ok BoxTrial.VBox12753.node_checks BoxTrial.VBox12753.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12753
/-- archive line 12753: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12753 : BoxMarginAt BoxTrial.VBox12753.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12753.whole_ok BoxTrial.VBox12753.node_checks (by decide +kernel)
theorem marginK_12753 : BoxMarginAt BoxTrial.VBox12753.target (floorOfK 4000 12753 BoxTrial.VBox12753.target) :=
  boxMarginAt_mono marginAt_12753 (by decide +kernel)
open private BoxTrial.VBox12755.whole_ok BoxTrial.VBox12755.node_checks BoxTrial.VBox12755.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12755
/-- archive line 12755: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12755 : BoxMarginAt BoxTrial.VBox12755.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12755.whole_ok BoxTrial.VBox12755.node_checks (by decide +kernel)
theorem marginK_12755 : BoxMarginAt BoxTrial.VBox12755.target (floorOfK 4000 12755 BoxTrial.VBox12755.target) :=
  boxMarginAt_mono marginAt_12755 (by decide +kernel)
open private BoxTrial.VBox12756.whole_ok BoxTrial.VBox12756.node_checks BoxTrial.VBox12756.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12756
/-- archive line 12756: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12756 : BoxMarginAt BoxTrial.VBox12756.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12756.whole_ok BoxTrial.VBox12756.node_checks (by decide +kernel)
theorem marginK_12756 : BoxMarginAt BoxTrial.VBox12756.target (floorOfK 4000 12756 BoxTrial.VBox12756.target) :=
  boxMarginAt_mono marginAt_12756 (by decide +kernel)
open private BoxTrial.VBox12759.whole_ok BoxTrial.VBox12759.node_checks BoxTrial.VBox12759.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12759
/-- archive line 12759: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12759 : BoxMarginAt BoxTrial.VBox12759.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12759.whole_ok BoxTrial.VBox12759.node_checks (by decide +kernel)
theorem marginK_12759 : BoxMarginAt BoxTrial.VBox12759.target (floorOfK 4000 12759 BoxTrial.VBox12759.target) :=
  boxMarginAt_mono marginAt_12759 (by decide +kernel)
open private BoxTrial.VBox12760.whole_ok BoxTrial.VBox12760.node_checks BoxTrial.VBox12760.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12760
/-- archive line 12760: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12760 : BoxMarginAt BoxTrial.VBox12760.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12760.whole_ok BoxTrial.VBox12760.node_checks (by decide +kernel)
theorem marginK_12760 : BoxMarginAt BoxTrial.VBox12760.target (floorOfK 4000 12760 BoxTrial.VBox12760.target) :=
  boxMarginAt_mono marginAt_12760 (by decide +kernel)
open private BoxTrial.VBox12762.whole_ok BoxTrial.VBox12762.node_checks BoxTrial.VBox12762.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12762
/-- archive line 12762: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12762 : BoxMarginAt BoxTrial.VBox12762.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12762.whole_ok BoxTrial.VBox12762.node_checks (by decide +kernel)
theorem marginK_12762 : BoxMarginAt BoxTrial.VBox12762.target (floorOfK 4000 12762 BoxTrial.VBox12762.target) :=
  boxMarginAt_mono marginAt_12762 (by decide +kernel)
open private BoxTrial.VBox12763.whole_ok BoxTrial.VBox12763.node_checks BoxTrial.VBox12763.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12763
/-- archive line 12763: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12763 : BoxMarginAt BoxTrial.VBox12763.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12763.whole_ok BoxTrial.VBox12763.node_checks (by decide +kernel)
theorem marginK_12763 : BoxMarginAt BoxTrial.VBox12763.target (floorOfK 4000 12763 BoxTrial.VBox12763.target) :=
  boxMarginAt_mono marginAt_12763 (by decide +kernel)
open private BoxTrial.VBox12767.whole_ok BoxTrial.VBox12767.node_checks BoxTrial.VBox12767.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12767
/-- archive line 12767: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12767 : BoxMarginAt BoxTrial.VBox12767.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12767.whole_ok BoxTrial.VBox12767.node_checks (by decide +kernel)
theorem marginK_12767 : BoxMarginAt BoxTrial.VBox12767.target (floorOfK 4000 12767 BoxTrial.VBox12767.target) :=
  boxMarginAt_mono marginAt_12767 (by decide +kernel)
open private BoxTrial.VBox12768.whole_ok BoxTrial.VBox12768.node_checks BoxTrial.VBox12768.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12768
/-- archive line 12768: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12768 : BoxMarginAt BoxTrial.VBox12768.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12768.whole_ok BoxTrial.VBox12768.node_checks (by decide +kernel)
theorem marginK_12768 : BoxMarginAt BoxTrial.VBox12768.target (floorOfK 4000 12768 BoxTrial.VBox12768.target) :=
  boxMarginAt_mono marginAt_12768 (by decide +kernel)
open private BoxTrial.VBox12770.whole_ok BoxTrial.VBox12770.node_checks BoxTrial.VBox12770.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12770
/-- archive line 12770: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12770 : BoxMarginAt BoxTrial.VBox12770.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12770.whole_ok BoxTrial.VBox12770.node_checks (by decide +kernel)
theorem marginK_12770 : BoxMarginAt BoxTrial.VBox12770.target (floorOfK 4000 12770 BoxTrial.VBox12770.target) :=
  boxMarginAt_mono marginAt_12770 (by decide +kernel)
open private BoxTrial.VBox12772.whole_ok BoxTrial.VBox12772.node_checks BoxTrial.VBox12772.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12772
/-- archive line 12772: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12772 : BoxMarginAt BoxTrial.VBox12772.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12772.whole_ok BoxTrial.VBox12772.node_checks (by decide +kernel)
theorem marginK_12772 : BoxMarginAt BoxTrial.VBox12772.target (floorOfK 4000 12772 BoxTrial.VBox12772.target) :=
  boxMarginAt_mono marginAt_12772 (by decide +kernel)
open private BoxTrial.VBox12773.whole_ok BoxTrial.VBox12773.node_checks BoxTrial.VBox12773.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12773
/-- archive line 12773: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12773 : BoxMarginAt BoxTrial.VBox12773.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12773.whole_ok BoxTrial.VBox12773.node_checks (by decide +kernel)
theorem marginK_12773 : BoxMarginAt BoxTrial.VBox12773.target (floorOfK 4000 12773 BoxTrial.VBox12773.target) :=
  boxMarginAt_mono marginAt_12773 (by decide +kernel)
open private BoxTrial.VBox12776.whole_ok BoxTrial.VBox12776.node_checks BoxTrial.VBox12776.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12776
/-- archive line 12776: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12776 : BoxMarginAt BoxTrial.VBox12776.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12776.whole_ok BoxTrial.VBox12776.node_checks (by decide +kernel)
theorem marginK_12776 : BoxMarginAt BoxTrial.VBox12776.target (floorOfK 4000 12776 BoxTrial.VBox12776.target) :=
  boxMarginAt_mono marginAt_12776 (by decide +kernel)
open private BoxTrial.VBox12777.whole_ok BoxTrial.VBox12777.node_checks BoxTrial.VBox12777.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12777
/-- archive line 12777: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12777 : BoxMarginAt BoxTrial.VBox12777.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12777.whole_ok BoxTrial.VBox12777.node_checks (by decide +kernel)
theorem marginK_12777 : BoxMarginAt BoxTrial.VBox12777.target (floorOfK 4000 12777 BoxTrial.VBox12777.target) :=
  boxMarginAt_mono marginAt_12777 (by decide +kernel)
open private BoxTrial.VBox12779.whole_ok BoxTrial.VBox12779.node_checks BoxTrial.VBox12779.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12779
/-- archive line 12779: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12779 : BoxMarginAt BoxTrial.VBox12779.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12779.whole_ok BoxTrial.VBox12779.node_checks (by decide +kernel)
theorem marginK_12779 : BoxMarginAt BoxTrial.VBox12779.target (floorOfK 4000 12779 BoxTrial.VBox12779.target) :=
  boxMarginAt_mono marginAt_12779 (by decide +kernel)
open private BoxTrial.VBox12781.whole_ok BoxTrial.VBox12781.node_checks BoxTrial.VBox12781.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12781
/-- archive line 12781: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12781 : BoxMarginAt BoxTrial.VBox12781.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12781.whole_ok BoxTrial.VBox12781.node_checks (by decide +kernel)
theorem marginK_12781 : BoxMarginAt BoxTrial.VBox12781.target (floorOfK 4000 12781 BoxTrial.VBox12781.target) :=
  boxMarginAt_mono marginAt_12781 (by decide +kernel)
open private BoxTrial.VBox12782.whole_ok BoxTrial.VBox12782.node_checks BoxTrial.VBox12782.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12782
/-- archive line 12782: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12782 : BoxMarginAt BoxTrial.VBox12782.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12782.whole_ok BoxTrial.VBox12782.node_checks (by decide +kernel)
theorem marginK_12782 : BoxMarginAt BoxTrial.VBox12782.target (floorOfK 4000 12782 BoxTrial.VBox12782.target) :=
  boxMarginAt_mono marginAt_12782 (by decide +kernel)
end BoxTrial.VAt_c087
