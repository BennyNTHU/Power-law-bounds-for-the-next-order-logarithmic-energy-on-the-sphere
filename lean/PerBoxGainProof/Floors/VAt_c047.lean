import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6588
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6589
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6593
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6594
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6597
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6598
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6600
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6602
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6603
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6606
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6607
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6610
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6612
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6613
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6616
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6617
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6619
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6620
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6626
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6627
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6629
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6630
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6634
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6637
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6641
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6642
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6644
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6645
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6648
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6649
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6651
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6652
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6657
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6658
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6661
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6665
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6666
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6668
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6669
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6674
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6675
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6682
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6683
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6685
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6686
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6691
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6692
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6694
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6695
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6699
namespace BoxTrial.VAt_c047
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox6588.whole_ok BoxTrial.VBox6588.node_checks BoxTrial.VBox6588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6588
/-- archive line 6588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6588 : BoxMarginAt BoxTrial.VBox6588.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6588.whole_ok BoxTrial.VBox6588.node_checks (by decide +kernel)
theorem marginK_6588 : BoxMarginAt BoxTrial.VBox6588.target (floorOfK 4000 6588 BoxTrial.VBox6588.target) :=
  boxMarginAt_mono marginAt_6588 (by decide +kernel)
open private BoxTrial.VBox6589.whole_ok BoxTrial.VBox6589.node_checks BoxTrial.VBox6589.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6589
/-- archive line 6589: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6589 : BoxMarginAt BoxTrial.VBox6589.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6589.whole_ok BoxTrial.VBox6589.node_checks (by decide +kernel)
theorem marginK_6589 : BoxMarginAt BoxTrial.VBox6589.target (floorOfK 4000 6589 BoxTrial.VBox6589.target) :=
  boxMarginAt_mono marginAt_6589 (by decide +kernel)
open private BoxTrial.VBox6593.whole_ok BoxTrial.VBox6593.node_checks BoxTrial.VBox6593.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6593
/-- archive line 6593: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6593 : BoxMarginAt BoxTrial.VBox6593.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6593.whole_ok BoxTrial.VBox6593.node_checks (by decide +kernel)
theorem marginK_6593 : BoxMarginAt BoxTrial.VBox6593.target (floorOfK 4000 6593 BoxTrial.VBox6593.target) :=
  boxMarginAt_mono marginAt_6593 (by decide +kernel)
open private BoxTrial.VBox6594.whole_ok BoxTrial.VBox6594.node_checks BoxTrial.VBox6594.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6594
/-- archive line 6594: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6594 : BoxMarginAt BoxTrial.VBox6594.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6594.whole_ok BoxTrial.VBox6594.node_checks (by decide +kernel)
theorem marginK_6594 : BoxMarginAt BoxTrial.VBox6594.target (floorOfK 4000 6594 BoxTrial.VBox6594.target) :=
  boxMarginAt_mono marginAt_6594 (by decide +kernel)
open private BoxTrial.VBox6597.whole_ok BoxTrial.VBox6597.node_checks BoxTrial.VBox6597.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6597
/-- archive line 6597: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6597 : BoxMarginAt BoxTrial.VBox6597.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6597.whole_ok BoxTrial.VBox6597.node_checks (by decide +kernel)
theorem marginK_6597 : BoxMarginAt BoxTrial.VBox6597.target (floorOfK 4000 6597 BoxTrial.VBox6597.target) :=
  boxMarginAt_mono marginAt_6597 (by decide +kernel)
open private BoxTrial.VBox6598.whole_ok BoxTrial.VBox6598.node_checks BoxTrial.VBox6598.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6598
/-- archive line 6598: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6598 : BoxMarginAt BoxTrial.VBox6598.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6598.whole_ok BoxTrial.VBox6598.node_checks (by decide +kernel)
theorem marginK_6598 : BoxMarginAt BoxTrial.VBox6598.target (floorOfK 4000 6598 BoxTrial.VBox6598.target) :=
  boxMarginAt_mono marginAt_6598 (by decide +kernel)
open private BoxTrial.VBox6600.whole_ok BoxTrial.VBox6600.node_checks BoxTrial.VBox6600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6600
/-- archive line 6600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6600 : BoxMarginAt BoxTrial.VBox6600.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6600.whole_ok BoxTrial.VBox6600.node_checks (by decide +kernel)
theorem marginK_6600 : BoxMarginAt BoxTrial.VBox6600.target (floorOfK 4000 6600 BoxTrial.VBox6600.target) :=
  boxMarginAt_mono marginAt_6600 (by decide +kernel)
open private BoxTrial.VBox6602.whole_ok BoxTrial.VBox6602.node_checks BoxTrial.VBox6602.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6602
/-- archive line 6602: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6602 : BoxMarginAt BoxTrial.VBox6602.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6602.whole_ok BoxTrial.VBox6602.node_checks (by decide +kernel)
theorem marginK_6602 : BoxMarginAt BoxTrial.VBox6602.target (floorOfK 4000 6602 BoxTrial.VBox6602.target) :=
  boxMarginAt_mono marginAt_6602 (by decide +kernel)
open private BoxTrial.VBox6603.whole_ok BoxTrial.VBox6603.node_checks BoxTrial.VBox6603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6603
/-- archive line 6603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6603 : BoxMarginAt BoxTrial.VBox6603.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6603.whole_ok BoxTrial.VBox6603.node_checks (by decide +kernel)
theorem marginK_6603 : BoxMarginAt BoxTrial.VBox6603.target (floorOfK 4000 6603 BoxTrial.VBox6603.target) :=
  boxMarginAt_mono marginAt_6603 (by decide +kernel)
open private BoxTrial.VBox6606.whole_ok BoxTrial.VBox6606.node_checks BoxTrial.VBox6606.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6606
/-- archive line 6606: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6606 : BoxMarginAt BoxTrial.VBox6606.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6606.whole_ok BoxTrial.VBox6606.node_checks (by decide +kernel)
theorem marginK_6606 : BoxMarginAt BoxTrial.VBox6606.target (floorOfK 4000 6606 BoxTrial.VBox6606.target) :=
  boxMarginAt_mono marginAt_6606 (by decide +kernel)
open private BoxTrial.VBox6607.whole_ok BoxTrial.VBox6607.node_checks BoxTrial.VBox6607.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6607
/-- archive line 6607: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6607 : BoxMarginAt BoxTrial.VBox6607.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6607.whole_ok BoxTrial.VBox6607.node_checks (by decide +kernel)
theorem marginK_6607 : BoxMarginAt BoxTrial.VBox6607.target (floorOfK 4000 6607 BoxTrial.VBox6607.target) :=
  boxMarginAt_mono marginAt_6607 (by decide +kernel)
open private BoxTrial.VBox6610.whole_ok BoxTrial.VBox6610.node_checks BoxTrial.VBox6610.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6610
/-- archive line 6610: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6610 : BoxMarginAt BoxTrial.VBox6610.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6610.whole_ok BoxTrial.VBox6610.node_checks (by decide +kernel)
theorem marginK_6610 : BoxMarginAt BoxTrial.VBox6610.target (floorOfK 4000 6610 BoxTrial.VBox6610.target) :=
  boxMarginAt_mono marginAt_6610 (by decide +kernel)
open private BoxTrial.VBox6612.whole_ok BoxTrial.VBox6612.node_checks BoxTrial.VBox6612.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6612
/-- archive line 6612: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6612 : BoxMarginAt BoxTrial.VBox6612.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6612.whole_ok BoxTrial.VBox6612.node_checks (by decide +kernel)
theorem marginK_6612 : BoxMarginAt BoxTrial.VBox6612.target (floorOfK 4000 6612 BoxTrial.VBox6612.target) :=
  boxMarginAt_mono marginAt_6612 (by decide +kernel)
open private BoxTrial.VBox6613.whole_ok BoxTrial.VBox6613.node_checks BoxTrial.VBox6613.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6613
/-- archive line 6613: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6613 : BoxMarginAt BoxTrial.VBox6613.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6613.whole_ok BoxTrial.VBox6613.node_checks (by decide +kernel)
theorem marginK_6613 : BoxMarginAt BoxTrial.VBox6613.target (floorOfK 4000 6613 BoxTrial.VBox6613.target) :=
  boxMarginAt_mono marginAt_6613 (by decide +kernel)
open private BoxTrial.VBox6616.whole_ok BoxTrial.VBox6616.node_checks BoxTrial.VBox6616.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6616
/-- archive line 6616: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6616 : BoxMarginAt BoxTrial.VBox6616.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6616.whole_ok BoxTrial.VBox6616.node_checks (by decide +kernel)
theorem marginK_6616 : BoxMarginAt BoxTrial.VBox6616.target (floorOfK 4000 6616 BoxTrial.VBox6616.target) :=
  boxMarginAt_mono marginAt_6616 (by decide +kernel)
open private BoxTrial.VBox6617.whole_ok BoxTrial.VBox6617.node_checks BoxTrial.VBox6617.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6617
/-- archive line 6617: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6617 : BoxMarginAt BoxTrial.VBox6617.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6617.whole_ok BoxTrial.VBox6617.node_checks (by decide +kernel)
theorem marginK_6617 : BoxMarginAt BoxTrial.VBox6617.target (floorOfK 4000 6617 BoxTrial.VBox6617.target) :=
  boxMarginAt_mono marginAt_6617 (by decide +kernel)
open private BoxTrial.VBox6619.whole_ok BoxTrial.VBox6619.node_checks BoxTrial.VBox6619.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6619
/-- archive line 6619: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6619 : BoxMarginAt BoxTrial.VBox6619.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6619.whole_ok BoxTrial.VBox6619.node_checks (by decide +kernel)
theorem marginK_6619 : BoxMarginAt BoxTrial.VBox6619.target (floorOfK 4000 6619 BoxTrial.VBox6619.target) :=
  boxMarginAt_mono marginAt_6619 (by decide +kernel)
open private BoxTrial.VBox6620.whole_ok BoxTrial.VBox6620.node_checks BoxTrial.VBox6620.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6620
/-- archive line 6620: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6620 : BoxMarginAt BoxTrial.VBox6620.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6620.whole_ok BoxTrial.VBox6620.node_checks (by decide +kernel)
theorem marginK_6620 : BoxMarginAt BoxTrial.VBox6620.target (floorOfK 4000 6620 BoxTrial.VBox6620.target) :=
  boxMarginAt_mono marginAt_6620 (by decide +kernel)
open private BoxTrial.VBox6626.whole_ok BoxTrial.VBox6626.node_checks BoxTrial.VBox6626.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6626
/-- archive line 6626: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6626 : BoxMarginAt BoxTrial.VBox6626.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6626.whole_ok BoxTrial.VBox6626.node_checks (by decide +kernel)
theorem marginK_6626 : BoxMarginAt BoxTrial.VBox6626.target (floorOfK 4000 6626 BoxTrial.VBox6626.target) :=
  boxMarginAt_mono marginAt_6626 (by decide +kernel)
open private BoxTrial.VBox6627.whole_ok BoxTrial.VBox6627.node_checks BoxTrial.VBox6627.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6627
/-- archive line 6627: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6627 : BoxMarginAt BoxTrial.VBox6627.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6627.whole_ok BoxTrial.VBox6627.node_checks (by decide +kernel)
theorem marginK_6627 : BoxMarginAt BoxTrial.VBox6627.target (floorOfK 4000 6627 BoxTrial.VBox6627.target) :=
  boxMarginAt_mono marginAt_6627 (by decide +kernel)
open private BoxTrial.VBox6629.whole_ok BoxTrial.VBox6629.node_checks BoxTrial.VBox6629.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6629
/-- archive line 6629: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6629 : BoxMarginAt BoxTrial.VBox6629.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6629.whole_ok BoxTrial.VBox6629.node_checks (by decide +kernel)
theorem marginK_6629 : BoxMarginAt BoxTrial.VBox6629.target (floorOfK 4000 6629 BoxTrial.VBox6629.target) :=
  boxMarginAt_mono marginAt_6629 (by decide +kernel)
open private BoxTrial.VBox6630.whole_ok BoxTrial.VBox6630.node_checks BoxTrial.VBox6630.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6630
/-- archive line 6630: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6630 : BoxMarginAt BoxTrial.VBox6630.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6630.whole_ok BoxTrial.VBox6630.node_checks (by decide +kernel)
theorem marginK_6630 : BoxMarginAt BoxTrial.VBox6630.target (floorOfK 4000 6630 BoxTrial.VBox6630.target) :=
  boxMarginAt_mono marginAt_6630 (by decide +kernel)
open private BoxTrial.VBox6634.whole_ok BoxTrial.VBox6634.node_checks BoxTrial.VBox6634.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6634
/-- archive line 6634: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6634 : BoxMarginAt BoxTrial.VBox6634.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6634.whole_ok BoxTrial.VBox6634.node_checks (by decide +kernel)
theorem marginK_6634 : BoxMarginAt BoxTrial.VBox6634.target (floorOfK 4000 6634 BoxTrial.VBox6634.target) :=
  boxMarginAt_mono marginAt_6634 (by decide +kernel)
open private BoxTrial.VBox6637.whole_ok BoxTrial.VBox6637.node_checks BoxTrial.VBox6637.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6637
/-- archive line 6637: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6637 : BoxMarginAt BoxTrial.VBox6637.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6637.whole_ok BoxTrial.VBox6637.node_checks (by decide +kernel)
theorem marginK_6637 : BoxMarginAt BoxTrial.VBox6637.target (floorOfK 4000 6637 BoxTrial.VBox6637.target) :=
  boxMarginAt_mono marginAt_6637 (by decide +kernel)
open private BoxTrial.VBox6641.whole_ok BoxTrial.VBox6641.node_checks BoxTrial.VBox6641.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6641
/-- archive line 6641: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6641 : BoxMarginAt BoxTrial.VBox6641.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6641.whole_ok BoxTrial.VBox6641.node_checks (by decide +kernel)
theorem marginK_6641 : BoxMarginAt BoxTrial.VBox6641.target (floorOfK 4000 6641 BoxTrial.VBox6641.target) :=
  boxMarginAt_mono marginAt_6641 (by decide +kernel)
open private BoxTrial.VBox6642.whole_ok BoxTrial.VBox6642.node_checks BoxTrial.VBox6642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6642
/-- archive line 6642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6642 : BoxMarginAt BoxTrial.VBox6642.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6642.whole_ok BoxTrial.VBox6642.node_checks (by decide +kernel)
theorem marginK_6642 : BoxMarginAt BoxTrial.VBox6642.target (floorOfK 4000 6642 BoxTrial.VBox6642.target) :=
  boxMarginAt_mono marginAt_6642 (by decide +kernel)
open private BoxTrial.VBox6644.whole_ok BoxTrial.VBox6644.node_checks BoxTrial.VBox6644.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6644
/-- archive line 6644: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6644 : BoxMarginAt BoxTrial.VBox6644.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6644.whole_ok BoxTrial.VBox6644.node_checks (by decide +kernel)
theorem marginK_6644 : BoxMarginAt BoxTrial.VBox6644.target (floorOfK 4000 6644 BoxTrial.VBox6644.target) :=
  boxMarginAt_mono marginAt_6644 (by decide +kernel)
open private BoxTrial.VBox6645.whole_ok BoxTrial.VBox6645.node_checks BoxTrial.VBox6645.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6645
/-- archive line 6645: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6645 : BoxMarginAt BoxTrial.VBox6645.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6645.whole_ok BoxTrial.VBox6645.node_checks (by decide +kernel)
theorem marginK_6645 : BoxMarginAt BoxTrial.VBox6645.target (floorOfK 4000 6645 BoxTrial.VBox6645.target) :=
  boxMarginAt_mono marginAt_6645 (by decide +kernel)
open private BoxTrial.VBox6648.whole_ok BoxTrial.VBox6648.node_checks BoxTrial.VBox6648.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6648
/-- archive line 6648: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6648 : BoxMarginAt BoxTrial.VBox6648.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6648.whole_ok BoxTrial.VBox6648.node_checks (by decide +kernel)
theorem marginK_6648 : BoxMarginAt BoxTrial.VBox6648.target (floorOfK 4000 6648 BoxTrial.VBox6648.target) :=
  boxMarginAt_mono marginAt_6648 (by decide +kernel)
open private BoxTrial.VBox6649.whole_ok BoxTrial.VBox6649.node_checks BoxTrial.VBox6649.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6649
/-- archive line 6649: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6649 : BoxMarginAt BoxTrial.VBox6649.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6649.whole_ok BoxTrial.VBox6649.node_checks (by decide +kernel)
theorem marginK_6649 : BoxMarginAt BoxTrial.VBox6649.target (floorOfK 4000 6649 BoxTrial.VBox6649.target) :=
  boxMarginAt_mono marginAt_6649 (by decide +kernel)
open private BoxTrial.VBox6651.whole_ok BoxTrial.VBox6651.node_checks BoxTrial.VBox6651.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6651
/-- archive line 6651: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6651 : BoxMarginAt BoxTrial.VBox6651.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6651.whole_ok BoxTrial.VBox6651.node_checks (by decide +kernel)
theorem marginK_6651 : BoxMarginAt BoxTrial.VBox6651.target (floorOfK 4000 6651 BoxTrial.VBox6651.target) :=
  boxMarginAt_mono marginAt_6651 (by decide +kernel)
open private BoxTrial.VBox6652.whole_ok BoxTrial.VBox6652.node_checks BoxTrial.VBox6652.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6652
/-- archive line 6652: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6652 : BoxMarginAt BoxTrial.VBox6652.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6652.whole_ok BoxTrial.VBox6652.node_checks (by decide +kernel)
theorem marginK_6652 : BoxMarginAt BoxTrial.VBox6652.target (floorOfK 4000 6652 BoxTrial.VBox6652.target) :=
  boxMarginAt_mono marginAt_6652 (by decide +kernel)
open private BoxTrial.VBox6657.whole_ok BoxTrial.VBox6657.node_checks BoxTrial.VBox6657.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6657
/-- archive line 6657: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6657 : BoxMarginAt BoxTrial.VBox6657.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6657.whole_ok BoxTrial.VBox6657.node_checks (by decide +kernel)
theorem marginK_6657 : BoxMarginAt BoxTrial.VBox6657.target (floorOfK 4000 6657 BoxTrial.VBox6657.target) :=
  boxMarginAt_mono marginAt_6657 (by decide +kernel)
open private BoxTrial.VBox6658.whole_ok BoxTrial.VBox6658.node_checks BoxTrial.VBox6658.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6658
/-- archive line 6658: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6658 : BoxMarginAt BoxTrial.VBox6658.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6658.whole_ok BoxTrial.VBox6658.node_checks (by decide +kernel)
theorem marginK_6658 : BoxMarginAt BoxTrial.VBox6658.target (floorOfK 4000 6658 BoxTrial.VBox6658.target) :=
  boxMarginAt_mono marginAt_6658 (by decide +kernel)
open private BoxTrial.VBox6661.whole_ok BoxTrial.VBox6661.node_checks BoxTrial.VBox6661.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6661
/-- archive line 6661: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6661 : BoxMarginAt BoxTrial.VBox6661.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6661.whole_ok BoxTrial.VBox6661.node_checks (by decide +kernel)
theorem marginK_6661 : BoxMarginAt BoxTrial.VBox6661.target (floorOfK 4000 6661 BoxTrial.VBox6661.target) :=
  boxMarginAt_mono marginAt_6661 (by decide +kernel)
open private BoxTrial.VBox6665.whole_ok BoxTrial.VBox6665.node_checks BoxTrial.VBox6665.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6665
/-- archive line 6665: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6665 : BoxMarginAt BoxTrial.VBox6665.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6665.whole_ok BoxTrial.VBox6665.node_checks (by decide +kernel)
theorem marginK_6665 : BoxMarginAt BoxTrial.VBox6665.target (floorOfK 4000 6665 BoxTrial.VBox6665.target) :=
  boxMarginAt_mono marginAt_6665 (by decide +kernel)
open private BoxTrial.VBox6666.whole_ok BoxTrial.VBox6666.node_checks BoxTrial.VBox6666.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6666
/-- archive line 6666: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6666 : BoxMarginAt BoxTrial.VBox6666.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6666.whole_ok BoxTrial.VBox6666.node_checks (by decide +kernel)
theorem marginK_6666 : BoxMarginAt BoxTrial.VBox6666.target (floorOfK 4000 6666 BoxTrial.VBox6666.target) :=
  boxMarginAt_mono marginAt_6666 (by decide +kernel)
open private BoxTrial.VBox6668.whole_ok BoxTrial.VBox6668.node_checks BoxTrial.VBox6668.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6668
/-- archive line 6668: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6668 : BoxMarginAt BoxTrial.VBox6668.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6668.whole_ok BoxTrial.VBox6668.node_checks (by decide +kernel)
theorem marginK_6668 : BoxMarginAt BoxTrial.VBox6668.target (floorOfK 4000 6668 BoxTrial.VBox6668.target) :=
  boxMarginAt_mono marginAt_6668 (by decide +kernel)
open private BoxTrial.VBox6669.whole_ok BoxTrial.VBox6669.node_checks BoxTrial.VBox6669.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6669
/-- archive line 6669: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6669 : BoxMarginAt BoxTrial.VBox6669.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6669.whole_ok BoxTrial.VBox6669.node_checks (by decide +kernel)
theorem marginK_6669 : BoxMarginAt BoxTrial.VBox6669.target (floorOfK 4000 6669 BoxTrial.VBox6669.target) :=
  boxMarginAt_mono marginAt_6669 (by decide +kernel)
open private BoxTrial.VBox6674.whole_ok BoxTrial.VBox6674.node_checks BoxTrial.VBox6674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6674
/-- archive line 6674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6674 : BoxMarginAt BoxTrial.VBox6674.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6674.whole_ok BoxTrial.VBox6674.node_checks (by decide +kernel)
theorem marginK_6674 : BoxMarginAt BoxTrial.VBox6674.target (floorOfK 4000 6674 BoxTrial.VBox6674.target) :=
  boxMarginAt_mono marginAt_6674 (by decide +kernel)
open private BoxTrial.VBox6675.whole_ok BoxTrial.VBox6675.node_checks BoxTrial.VBox6675.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6675
/-- archive line 6675: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6675 : BoxMarginAt BoxTrial.VBox6675.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6675.whole_ok BoxTrial.VBox6675.node_checks (by decide +kernel)
theorem marginK_6675 : BoxMarginAt BoxTrial.VBox6675.target (floorOfK 4000 6675 BoxTrial.VBox6675.target) :=
  boxMarginAt_mono marginAt_6675 (by decide +kernel)
open private BoxTrial.VBox6682.whole_ok BoxTrial.VBox6682.node_checks BoxTrial.VBox6682.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6682
/-- archive line 6682: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6682 : BoxMarginAt BoxTrial.VBox6682.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6682.whole_ok BoxTrial.VBox6682.node_checks (by decide +kernel)
theorem marginK_6682 : BoxMarginAt BoxTrial.VBox6682.target (floorOfK 4000 6682 BoxTrial.VBox6682.target) :=
  boxMarginAt_mono marginAt_6682 (by decide +kernel)
open private BoxTrial.VBox6683.whole_ok BoxTrial.VBox6683.node_checks BoxTrial.VBox6683.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6683
/-- archive line 6683: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6683 : BoxMarginAt BoxTrial.VBox6683.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6683.whole_ok BoxTrial.VBox6683.node_checks (by decide +kernel)
theorem marginK_6683 : BoxMarginAt BoxTrial.VBox6683.target (floorOfK 4000 6683 BoxTrial.VBox6683.target) :=
  boxMarginAt_mono marginAt_6683 (by decide +kernel)
open private BoxTrial.VBox6685.whole_ok BoxTrial.VBox6685.node_checks BoxTrial.VBox6685.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6685
/-- archive line 6685: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6685 : BoxMarginAt BoxTrial.VBox6685.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6685.whole_ok BoxTrial.VBox6685.node_checks (by decide +kernel)
theorem marginK_6685 : BoxMarginAt BoxTrial.VBox6685.target (floorOfK 4000 6685 BoxTrial.VBox6685.target) :=
  boxMarginAt_mono marginAt_6685 (by decide +kernel)
open private BoxTrial.VBox6686.whole_ok BoxTrial.VBox6686.node_checks BoxTrial.VBox6686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6686
/-- archive line 6686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6686 : BoxMarginAt BoxTrial.VBox6686.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6686.whole_ok BoxTrial.VBox6686.node_checks (by decide +kernel)
theorem marginK_6686 : BoxMarginAt BoxTrial.VBox6686.target (floorOfK 4000 6686 BoxTrial.VBox6686.target) :=
  boxMarginAt_mono marginAt_6686 (by decide +kernel)
open private BoxTrial.VBox6691.whole_ok BoxTrial.VBox6691.node_checks BoxTrial.VBox6691.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6691
/-- archive line 6691: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6691 : BoxMarginAt BoxTrial.VBox6691.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6691.whole_ok BoxTrial.VBox6691.node_checks (by decide +kernel)
theorem marginK_6691 : BoxMarginAt BoxTrial.VBox6691.target (floorOfK 4000 6691 BoxTrial.VBox6691.target) :=
  boxMarginAt_mono marginAt_6691 (by decide +kernel)
open private BoxTrial.VBox6692.whole_ok BoxTrial.VBox6692.node_checks BoxTrial.VBox6692.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6692
/-- archive line 6692: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6692 : BoxMarginAt BoxTrial.VBox6692.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6692.whole_ok BoxTrial.VBox6692.node_checks (by decide +kernel)
theorem marginK_6692 : BoxMarginAt BoxTrial.VBox6692.target (floorOfK 4000 6692 BoxTrial.VBox6692.target) :=
  boxMarginAt_mono marginAt_6692 (by decide +kernel)
open private BoxTrial.VBox6694.whole_ok BoxTrial.VBox6694.node_checks BoxTrial.VBox6694.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6694
/-- archive line 6694: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6694 : BoxMarginAt BoxTrial.VBox6694.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6694.whole_ok BoxTrial.VBox6694.node_checks (by decide +kernel)
theorem marginK_6694 : BoxMarginAt BoxTrial.VBox6694.target (floorOfK 4000 6694 BoxTrial.VBox6694.target) :=
  boxMarginAt_mono marginAt_6694 (by decide +kernel)
open private BoxTrial.VBox6695.whole_ok BoxTrial.VBox6695.node_checks BoxTrial.VBox6695.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6695
/-- archive line 6695: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6695 : BoxMarginAt BoxTrial.VBox6695.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6695.whole_ok BoxTrial.VBox6695.node_checks (by decide +kernel)
theorem marginK_6695 : BoxMarginAt BoxTrial.VBox6695.target (floorOfK 4000 6695 BoxTrial.VBox6695.target) :=
  boxMarginAt_mono marginAt_6695 (by decide +kernel)
open private BoxTrial.VBox6699.whole_ok BoxTrial.VBox6699.node_checks BoxTrial.VBox6699.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6699
/-- archive line 6699: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6699 : BoxMarginAt BoxTrial.VBox6699.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6699.whole_ok BoxTrial.VBox6699.node_checks (by decide +kernel)
theorem marginK_6699 : BoxMarginAt BoxTrial.VBox6699.target (floorOfK 4000 6699 BoxTrial.VBox6699.target) :=
  boxMarginAt_mono marginAt_6699 (by decide +kernel)
end BoxTrial.VAt_c047
