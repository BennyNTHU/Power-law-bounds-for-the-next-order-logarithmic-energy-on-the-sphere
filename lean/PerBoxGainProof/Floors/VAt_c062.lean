import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8557
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8559
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8561
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8562
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8567
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8568
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8570
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8571
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8574
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8575
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8577
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8578
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8583
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8584
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8587
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8588
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8590
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8591
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8595
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8596
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8597
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8600
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8601
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8603
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8604
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8608
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8609
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8612
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8613
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8615
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8616
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8619
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8620
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8623
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8624
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8626
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8627
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8635
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8636
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8639
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8640
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8642
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8643
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8647
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8648
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8650
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8651
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8662
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8663
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8666
namespace BoxTrial.VAt_c062
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox8557.whole_ok BoxTrial.VBox8557.node_checks BoxTrial.VBox8557.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8557
/-- archive line 8557: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8557 : BoxMarginAt BoxTrial.VBox8557.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8557.whole_ok BoxTrial.VBox8557.node_checks (by decide +kernel)
theorem marginK_8557 : BoxMarginAt BoxTrial.VBox8557.target (floorOfK 4000 8557 BoxTrial.VBox8557.target) :=
  boxMarginAt_mono marginAt_8557 (by decide +kernel)
open private BoxTrial.VBox8559.whole_ok BoxTrial.VBox8559.node_checks BoxTrial.VBox8559.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8559
/-- archive line 8559: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8559 : BoxMarginAt BoxTrial.VBox8559.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8559.whole_ok BoxTrial.VBox8559.node_checks (by decide +kernel)
theorem marginK_8559 : BoxMarginAt BoxTrial.VBox8559.target (floorOfK 4000 8559 BoxTrial.VBox8559.target) :=
  boxMarginAt_mono marginAt_8559 (by decide +kernel)
open private BoxTrial.VBox8561.whole_ok BoxTrial.VBox8561.node_checks BoxTrial.VBox8561.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8561
/-- archive line 8561: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8561 : BoxMarginAt BoxTrial.VBox8561.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8561.whole_ok BoxTrial.VBox8561.node_checks (by decide +kernel)
theorem marginK_8561 : BoxMarginAt BoxTrial.VBox8561.target (floorOfK 4000 8561 BoxTrial.VBox8561.target) :=
  boxMarginAt_mono marginAt_8561 (by decide +kernel)
open private BoxTrial.VBox8562.whole_ok BoxTrial.VBox8562.node_checks BoxTrial.VBox8562.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8562
/-- archive line 8562: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8562 : BoxMarginAt BoxTrial.VBox8562.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8562.whole_ok BoxTrial.VBox8562.node_checks (by decide +kernel)
theorem marginK_8562 : BoxMarginAt BoxTrial.VBox8562.target (floorOfK 4000 8562 BoxTrial.VBox8562.target) :=
  boxMarginAt_mono marginAt_8562 (by decide +kernel)
open private BoxTrial.VBox8567.whole_ok BoxTrial.VBox8567.node_checks BoxTrial.VBox8567.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8567
/-- archive line 8567: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8567 : BoxMarginAt BoxTrial.VBox8567.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8567.whole_ok BoxTrial.VBox8567.node_checks (by decide +kernel)
theorem marginK_8567 : BoxMarginAt BoxTrial.VBox8567.target (floorOfK 4000 8567 BoxTrial.VBox8567.target) :=
  boxMarginAt_mono marginAt_8567 (by decide +kernel)
open private BoxTrial.VBox8568.whole_ok BoxTrial.VBox8568.node_checks BoxTrial.VBox8568.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8568
/-- archive line 8568: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8568 : BoxMarginAt BoxTrial.VBox8568.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8568.whole_ok BoxTrial.VBox8568.node_checks (by decide +kernel)
theorem marginK_8568 : BoxMarginAt BoxTrial.VBox8568.target (floorOfK 4000 8568 BoxTrial.VBox8568.target) :=
  boxMarginAt_mono marginAt_8568 (by decide +kernel)
open private BoxTrial.VBox8570.whole_ok BoxTrial.VBox8570.node_checks BoxTrial.VBox8570.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8570
/-- archive line 8570: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8570 : BoxMarginAt BoxTrial.VBox8570.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8570.whole_ok BoxTrial.VBox8570.node_checks (by decide +kernel)
theorem marginK_8570 : BoxMarginAt BoxTrial.VBox8570.target (floorOfK 4000 8570 BoxTrial.VBox8570.target) :=
  boxMarginAt_mono marginAt_8570 (by decide +kernel)
open private BoxTrial.VBox8571.whole_ok BoxTrial.VBox8571.node_checks BoxTrial.VBox8571.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8571
/-- archive line 8571: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8571 : BoxMarginAt BoxTrial.VBox8571.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8571.whole_ok BoxTrial.VBox8571.node_checks (by decide +kernel)
theorem marginK_8571 : BoxMarginAt BoxTrial.VBox8571.target (floorOfK 4000 8571 BoxTrial.VBox8571.target) :=
  boxMarginAt_mono marginAt_8571 (by decide +kernel)
open private BoxTrial.VBox8574.whole_ok BoxTrial.VBox8574.node_checks BoxTrial.VBox8574.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8574
/-- archive line 8574: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8574 : BoxMarginAt BoxTrial.VBox8574.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8574.whole_ok BoxTrial.VBox8574.node_checks (by decide +kernel)
theorem marginK_8574 : BoxMarginAt BoxTrial.VBox8574.target (floorOfK 4000 8574 BoxTrial.VBox8574.target) :=
  boxMarginAt_mono marginAt_8574 (by decide +kernel)
open private BoxTrial.VBox8575.whole_ok BoxTrial.VBox8575.node_checks BoxTrial.VBox8575.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8575
/-- archive line 8575: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8575 : BoxMarginAt BoxTrial.VBox8575.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8575.whole_ok BoxTrial.VBox8575.node_checks (by decide +kernel)
theorem marginK_8575 : BoxMarginAt BoxTrial.VBox8575.target (floorOfK 4000 8575 BoxTrial.VBox8575.target) :=
  boxMarginAt_mono marginAt_8575 (by decide +kernel)
open private BoxTrial.VBox8577.whole_ok BoxTrial.VBox8577.node_checks BoxTrial.VBox8577.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8577
/-- archive line 8577: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8577 : BoxMarginAt BoxTrial.VBox8577.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8577.whole_ok BoxTrial.VBox8577.node_checks (by decide +kernel)
theorem marginK_8577 : BoxMarginAt BoxTrial.VBox8577.target (floorOfK 4000 8577 BoxTrial.VBox8577.target) :=
  boxMarginAt_mono marginAt_8577 (by decide +kernel)
open private BoxTrial.VBox8578.whole_ok BoxTrial.VBox8578.node_checks BoxTrial.VBox8578.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8578
/-- archive line 8578: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8578 : BoxMarginAt BoxTrial.VBox8578.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8578.whole_ok BoxTrial.VBox8578.node_checks (by decide +kernel)
theorem marginK_8578 : BoxMarginAt BoxTrial.VBox8578.target (floorOfK 4000 8578 BoxTrial.VBox8578.target) :=
  boxMarginAt_mono marginAt_8578 (by decide +kernel)
open private BoxTrial.VBox8583.whole_ok BoxTrial.VBox8583.node_checks BoxTrial.VBox8583.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8583
/-- archive line 8583: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8583 : BoxMarginAt BoxTrial.VBox8583.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8583.whole_ok BoxTrial.VBox8583.node_checks (by decide +kernel)
theorem marginK_8583 : BoxMarginAt BoxTrial.VBox8583.target (floorOfK 4000 8583 BoxTrial.VBox8583.target) :=
  boxMarginAt_mono marginAt_8583 (by decide +kernel)
open private BoxTrial.VBox8584.whole_ok BoxTrial.VBox8584.node_checks BoxTrial.VBox8584.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8584
/-- archive line 8584: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8584 : BoxMarginAt BoxTrial.VBox8584.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8584.whole_ok BoxTrial.VBox8584.node_checks (by decide +kernel)
theorem marginK_8584 : BoxMarginAt BoxTrial.VBox8584.target (floorOfK 4000 8584 BoxTrial.VBox8584.target) :=
  boxMarginAt_mono marginAt_8584 (by decide +kernel)
open private BoxTrial.VBox8587.whole_ok BoxTrial.VBox8587.node_checks BoxTrial.VBox8587.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8587
/-- archive line 8587: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8587 : BoxMarginAt BoxTrial.VBox8587.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8587.whole_ok BoxTrial.VBox8587.node_checks (by decide +kernel)
theorem marginK_8587 : BoxMarginAt BoxTrial.VBox8587.target (floorOfK 4000 8587 BoxTrial.VBox8587.target) :=
  boxMarginAt_mono marginAt_8587 (by decide +kernel)
open private BoxTrial.VBox8588.whole_ok BoxTrial.VBox8588.node_checks BoxTrial.VBox8588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8588
/-- archive line 8588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8588 : BoxMarginAt BoxTrial.VBox8588.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8588.whole_ok BoxTrial.VBox8588.node_checks (by decide +kernel)
theorem marginK_8588 : BoxMarginAt BoxTrial.VBox8588.target (floorOfK 4000 8588 BoxTrial.VBox8588.target) :=
  boxMarginAt_mono marginAt_8588 (by decide +kernel)
open private BoxTrial.VBox8590.whole_ok BoxTrial.VBox8590.node_checks BoxTrial.VBox8590.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8590
/-- archive line 8590: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8590 : BoxMarginAt BoxTrial.VBox8590.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8590.whole_ok BoxTrial.VBox8590.node_checks (by decide +kernel)
theorem marginK_8590 : BoxMarginAt BoxTrial.VBox8590.target (floorOfK 4000 8590 BoxTrial.VBox8590.target) :=
  boxMarginAt_mono marginAt_8590 (by decide +kernel)
open private BoxTrial.VBox8591.whole_ok BoxTrial.VBox8591.node_checks BoxTrial.VBox8591.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8591
/-- archive line 8591: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8591 : BoxMarginAt BoxTrial.VBox8591.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8591.whole_ok BoxTrial.VBox8591.node_checks (by decide +kernel)
theorem marginK_8591 : BoxMarginAt BoxTrial.VBox8591.target (floorOfK 4000 8591 BoxTrial.VBox8591.target) :=
  boxMarginAt_mono marginAt_8591 (by decide +kernel)
open private BoxTrial.VBox8595.whole_ok BoxTrial.VBox8595.node_checks BoxTrial.VBox8595.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8595
/-- archive line 8595: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8595 : BoxMarginAt BoxTrial.VBox8595.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8595.whole_ok BoxTrial.VBox8595.node_checks (by decide +kernel)
theorem marginK_8595 : BoxMarginAt BoxTrial.VBox8595.target (floorOfK 4000 8595 BoxTrial.VBox8595.target) :=
  boxMarginAt_mono marginAt_8595 (by decide +kernel)
open private BoxTrial.VBox8596.whole_ok BoxTrial.VBox8596.node_checks BoxTrial.VBox8596.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8596
/-- archive line 8596: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8596 : BoxMarginAt BoxTrial.VBox8596.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8596.whole_ok BoxTrial.VBox8596.node_checks (by decide +kernel)
theorem marginK_8596 : BoxMarginAt BoxTrial.VBox8596.target (floorOfK 4000 8596 BoxTrial.VBox8596.target) :=
  boxMarginAt_mono marginAt_8596 (by decide +kernel)
open private BoxTrial.VBox8597.whole_ok BoxTrial.VBox8597.node_checks BoxTrial.VBox8597.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8597
/-- archive line 8597: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8597 : BoxMarginAt BoxTrial.VBox8597.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8597.whole_ok BoxTrial.VBox8597.node_checks (by decide +kernel)
theorem marginK_8597 : BoxMarginAt BoxTrial.VBox8597.target (floorOfK 4000 8597 BoxTrial.VBox8597.target) :=
  boxMarginAt_mono marginAt_8597 (by decide +kernel)
open private BoxTrial.VBox8600.whole_ok BoxTrial.VBox8600.node_checks BoxTrial.VBox8600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8600
/-- archive line 8600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8600 : BoxMarginAt BoxTrial.VBox8600.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8600.whole_ok BoxTrial.VBox8600.node_checks (by decide +kernel)
theorem marginK_8600 : BoxMarginAt BoxTrial.VBox8600.target (floorOfK 4000 8600 BoxTrial.VBox8600.target) :=
  boxMarginAt_mono marginAt_8600 (by decide +kernel)
open private BoxTrial.VBox8601.whole_ok BoxTrial.VBox8601.node_checks BoxTrial.VBox8601.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8601
/-- archive line 8601: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8601 : BoxMarginAt BoxTrial.VBox8601.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8601.whole_ok BoxTrial.VBox8601.node_checks (by decide +kernel)
theorem marginK_8601 : BoxMarginAt BoxTrial.VBox8601.target (floorOfK 4000 8601 BoxTrial.VBox8601.target) :=
  boxMarginAt_mono marginAt_8601 (by decide +kernel)
open private BoxTrial.VBox8603.whole_ok BoxTrial.VBox8603.node_checks BoxTrial.VBox8603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8603
/-- archive line 8603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8603 : BoxMarginAt BoxTrial.VBox8603.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox8603.whole_ok BoxTrial.VBox8603.node_checks (by decide +kernel)
theorem marginK_8603 : BoxMarginAt BoxTrial.VBox8603.target (floorOfK 4000 8603 BoxTrial.VBox8603.target) :=
  boxMarginAt_mono marginAt_8603 (by decide +kernel)
open private BoxTrial.VBox8604.whole_ok BoxTrial.VBox8604.node_checks BoxTrial.VBox8604.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8604
/-- archive line 8604: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8604 : BoxMarginAt BoxTrial.VBox8604.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8604.whole_ok BoxTrial.VBox8604.node_checks (by decide +kernel)
theorem marginK_8604 : BoxMarginAt BoxTrial.VBox8604.target (floorOfK 4000 8604 BoxTrial.VBox8604.target) :=
  boxMarginAt_mono marginAt_8604 (by decide +kernel)
open private BoxTrial.VBox8608.whole_ok BoxTrial.VBox8608.node_checks BoxTrial.VBox8608.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8608
/-- archive line 8608: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8608 : BoxMarginAt BoxTrial.VBox8608.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8608.whole_ok BoxTrial.VBox8608.node_checks (by decide +kernel)
theorem marginK_8608 : BoxMarginAt BoxTrial.VBox8608.target (floorOfK 4000 8608 BoxTrial.VBox8608.target) :=
  boxMarginAt_mono marginAt_8608 (by decide +kernel)
open private BoxTrial.VBox8609.whole_ok BoxTrial.VBox8609.node_checks BoxTrial.VBox8609.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8609
/-- archive line 8609: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8609 : BoxMarginAt BoxTrial.VBox8609.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8609.whole_ok BoxTrial.VBox8609.node_checks (by decide +kernel)
theorem marginK_8609 : BoxMarginAt BoxTrial.VBox8609.target (floorOfK 4000 8609 BoxTrial.VBox8609.target) :=
  boxMarginAt_mono marginAt_8609 (by decide +kernel)
open private BoxTrial.VBox8612.whole_ok BoxTrial.VBox8612.node_checks BoxTrial.VBox8612.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8612
/-- archive line 8612: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8612 : BoxMarginAt BoxTrial.VBox8612.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8612.whole_ok BoxTrial.VBox8612.node_checks (by decide +kernel)
theorem marginK_8612 : BoxMarginAt BoxTrial.VBox8612.target (floorOfK 4000 8612 BoxTrial.VBox8612.target) :=
  boxMarginAt_mono marginAt_8612 (by decide +kernel)
open private BoxTrial.VBox8613.whole_ok BoxTrial.VBox8613.node_checks BoxTrial.VBox8613.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8613
/-- archive line 8613: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8613 : BoxMarginAt BoxTrial.VBox8613.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8613.whole_ok BoxTrial.VBox8613.node_checks (by decide +kernel)
theorem marginK_8613 : BoxMarginAt BoxTrial.VBox8613.target (floorOfK 4000 8613 BoxTrial.VBox8613.target) :=
  boxMarginAt_mono marginAt_8613 (by decide +kernel)
open private BoxTrial.VBox8615.whole_ok BoxTrial.VBox8615.node_checks BoxTrial.VBox8615.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8615
/-- archive line 8615: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8615 : BoxMarginAt BoxTrial.VBox8615.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8615.whole_ok BoxTrial.VBox8615.node_checks (by decide +kernel)
theorem marginK_8615 : BoxMarginAt BoxTrial.VBox8615.target (floorOfK 4000 8615 BoxTrial.VBox8615.target) :=
  boxMarginAt_mono marginAt_8615 (by decide +kernel)
open private BoxTrial.VBox8616.whole_ok BoxTrial.VBox8616.node_checks BoxTrial.VBox8616.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8616
/-- archive line 8616: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8616 : BoxMarginAt BoxTrial.VBox8616.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8616.whole_ok BoxTrial.VBox8616.node_checks (by decide +kernel)
theorem marginK_8616 : BoxMarginAt BoxTrial.VBox8616.target (floorOfK 4000 8616 BoxTrial.VBox8616.target) :=
  boxMarginAt_mono marginAt_8616 (by decide +kernel)
open private BoxTrial.VBox8619.whole_ok BoxTrial.VBox8619.node_checks BoxTrial.VBox8619.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8619
/-- archive line 8619: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8619 : BoxMarginAt BoxTrial.VBox8619.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8619.whole_ok BoxTrial.VBox8619.node_checks (by decide +kernel)
theorem marginK_8619 : BoxMarginAt BoxTrial.VBox8619.target (floorOfK 4000 8619 BoxTrial.VBox8619.target) :=
  boxMarginAt_mono marginAt_8619 (by decide +kernel)
open private BoxTrial.VBox8620.whole_ok BoxTrial.VBox8620.node_checks BoxTrial.VBox8620.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8620
/-- archive line 8620: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8620 : BoxMarginAt BoxTrial.VBox8620.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8620.whole_ok BoxTrial.VBox8620.node_checks (by decide +kernel)
theorem marginK_8620 : BoxMarginAt BoxTrial.VBox8620.target (floorOfK 4000 8620 BoxTrial.VBox8620.target) :=
  boxMarginAt_mono marginAt_8620 (by decide +kernel)
open private BoxTrial.VBox8623.whole_ok BoxTrial.VBox8623.node_checks BoxTrial.VBox8623.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8623
/-- archive line 8623: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8623 : BoxMarginAt BoxTrial.VBox8623.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8623.whole_ok BoxTrial.VBox8623.node_checks (by decide +kernel)
theorem marginK_8623 : BoxMarginAt BoxTrial.VBox8623.target (floorOfK 4000 8623 BoxTrial.VBox8623.target) :=
  boxMarginAt_mono marginAt_8623 (by decide +kernel)
open private BoxTrial.VBox8624.whole_ok BoxTrial.VBox8624.node_checks BoxTrial.VBox8624.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8624
/-- archive line 8624: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8624 : BoxMarginAt BoxTrial.VBox8624.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8624.whole_ok BoxTrial.VBox8624.node_checks (by decide +kernel)
theorem marginK_8624 : BoxMarginAt BoxTrial.VBox8624.target (floorOfK 4000 8624 BoxTrial.VBox8624.target) :=
  boxMarginAt_mono marginAt_8624 (by decide +kernel)
open private BoxTrial.VBox8626.whole_ok BoxTrial.VBox8626.node_checks BoxTrial.VBox8626.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8626
/-- archive line 8626: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8626 : BoxMarginAt BoxTrial.VBox8626.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8626.whole_ok BoxTrial.VBox8626.node_checks (by decide +kernel)
theorem marginK_8626 : BoxMarginAt BoxTrial.VBox8626.target (floorOfK 4000 8626 BoxTrial.VBox8626.target) :=
  boxMarginAt_mono marginAt_8626 (by decide +kernel)
open private BoxTrial.VBox8627.whole_ok BoxTrial.VBox8627.node_checks BoxTrial.VBox8627.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8627
/-- archive line 8627: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8627 : BoxMarginAt BoxTrial.VBox8627.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8627.whole_ok BoxTrial.VBox8627.node_checks (by decide +kernel)
theorem marginK_8627 : BoxMarginAt BoxTrial.VBox8627.target (floorOfK 4000 8627 BoxTrial.VBox8627.target) :=
  boxMarginAt_mono marginAt_8627 (by decide +kernel)
open private BoxTrial.VBox8635.whole_ok BoxTrial.VBox8635.node_checks BoxTrial.VBox8635.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8635
/-- archive line 8635: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8635 : BoxMarginAt BoxTrial.VBox8635.target (43/10000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8635.whole_ok BoxTrial.VBox8635.node_checks (by decide +kernel)
theorem marginK_8635 : BoxMarginAt BoxTrial.VBox8635.target (floorOfK 4000 8635 BoxTrial.VBox8635.target) :=
  boxMarginAt_mono marginAt_8635 (by decide +kernel)
open private BoxTrial.VBox8636.whole_ok BoxTrial.VBox8636.node_checks BoxTrial.VBox8636.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8636
/-- archive line 8636: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8636 : BoxMarginAt BoxTrial.VBox8636.target (19/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8636.whole_ok BoxTrial.VBox8636.node_checks (by decide +kernel)
theorem marginK_8636 : BoxMarginAt BoxTrial.VBox8636.target (floorOfK 4000 8636 BoxTrial.VBox8636.target) :=
  boxMarginAt_mono marginAt_8636 (by decide +kernel)
open private BoxTrial.VBox8639.whole_ok BoxTrial.VBox8639.node_checks BoxTrial.VBox8639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8639
/-- archive line 8639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8639 : BoxMarginAt BoxTrial.VBox8639.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8639.whole_ok BoxTrial.VBox8639.node_checks (by decide +kernel)
theorem marginK_8639 : BoxMarginAt BoxTrial.VBox8639.target (floorOfK 4000 8639 BoxTrial.VBox8639.target) :=
  boxMarginAt_mono marginAt_8639 (by decide +kernel)
open private BoxTrial.VBox8640.whole_ok BoxTrial.VBox8640.node_checks BoxTrial.VBox8640.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8640
/-- archive line 8640: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8640 : BoxMarginAt BoxTrial.VBox8640.target (13/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8640.whole_ok BoxTrial.VBox8640.node_checks (by decide +kernel)
theorem marginK_8640 : BoxMarginAt BoxTrial.VBox8640.target (floorOfK 4000 8640 BoxTrial.VBox8640.target) :=
  boxMarginAt_mono marginAt_8640 (by decide +kernel)
open private BoxTrial.VBox8642.whole_ok BoxTrial.VBox8642.node_checks BoxTrial.VBox8642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8642
/-- archive line 8642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8642 : BoxMarginAt BoxTrial.VBox8642.target (11/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8642.whole_ok BoxTrial.VBox8642.node_checks (by decide +kernel)
theorem marginK_8642 : BoxMarginAt BoxTrial.VBox8642.target (floorOfK 4000 8642 BoxTrial.VBox8642.target) :=
  boxMarginAt_mono marginAt_8642 (by decide +kernel)
open private BoxTrial.VBox8643.whole_ok BoxTrial.VBox8643.node_checks BoxTrial.VBox8643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8643
/-- archive line 8643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8643 : BoxMarginAt BoxTrial.VBox8643.target (3/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8643.whole_ok BoxTrial.VBox8643.node_checks (by decide +kernel)
theorem marginK_8643 : BoxMarginAt BoxTrial.VBox8643.target (floorOfK 4000 8643 BoxTrial.VBox8643.target) :=
  boxMarginAt_mono marginAt_8643 (by decide +kernel)
open private BoxTrial.VBox8647.whole_ok BoxTrial.VBox8647.node_checks BoxTrial.VBox8647.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8647
/-- archive line 8647: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8647 : BoxMarginAt BoxTrial.VBox8647.target (49/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8647.whole_ok BoxTrial.VBox8647.node_checks (by decide +kernel)
theorem marginK_8647 : BoxMarginAt BoxTrial.VBox8647.target (floorOfK 4000 8647 BoxTrial.VBox8647.target) :=
  boxMarginAt_mono marginAt_8647 (by decide +kernel)
open private BoxTrial.VBox8648.whole_ok BoxTrial.VBox8648.node_checks BoxTrial.VBox8648.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8648
/-- archive line 8648: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8648 : BoxMarginAt BoxTrial.VBox8648.target (9/1250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8648.whole_ok BoxTrial.VBox8648.node_checks (by decide +kernel)
theorem marginK_8648 : BoxMarginAt BoxTrial.VBox8648.target (floorOfK 4000 8648 BoxTrial.VBox8648.target) :=
  boxMarginAt_mono marginAt_8648 (by decide +kernel)
open private BoxTrial.VBox8650.whole_ok BoxTrial.VBox8650.node_checks BoxTrial.VBox8650.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8650
/-- archive line 8650: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8650 : BoxMarginAt BoxTrial.VBox8650.target (33/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8650.whole_ok BoxTrial.VBox8650.node_checks (by decide +kernel)
theorem marginK_8650 : BoxMarginAt BoxTrial.VBox8650.target (floorOfK 4000 8650 BoxTrial.VBox8650.target) :=
  boxMarginAt_mono marginAt_8650 (by decide +kernel)
open private BoxTrial.VBox8651.whole_ok BoxTrial.VBox8651.node_checks BoxTrial.VBox8651.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8651
/-- archive line 8651: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8651 : BoxMarginAt BoxTrial.VBox8651.target (1/40000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8651.whole_ok BoxTrial.VBox8651.node_checks (by decide +kernel)
theorem marginK_8651 : BoxMarginAt BoxTrial.VBox8651.target (floorOfK 4000 8651 BoxTrial.VBox8651.target) :=
  boxMarginAt_mono marginAt_8651 (by decide +kernel)
open private BoxTrial.VBox8662.whole_ok BoxTrial.VBox8662.node_checks BoxTrial.VBox8662.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8662
/-- archive line 8662: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8662 : BoxMarginAt BoxTrial.VBox8662.target (1/31250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8662.whole_ok BoxTrial.VBox8662.node_checks (by decide +kernel)
theorem marginK_8662 : BoxMarginAt BoxTrial.VBox8662.target (floorOfK 4000 8662 BoxTrial.VBox8662.target) :=
  boxMarginAt_mono marginAt_8662 (by decide +kernel)
open private BoxTrial.VBox8663.whole_ok BoxTrial.VBox8663.node_checks BoxTrial.VBox8663.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8663
/-- archive line 8663: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8663 : BoxMarginAt BoxTrial.VBox8663.target (41/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8663.whole_ok BoxTrial.VBox8663.node_checks (by decide +kernel)
theorem marginK_8663 : BoxMarginAt BoxTrial.VBox8663.target (floorOfK 4000 8663 BoxTrial.VBox8663.target) :=
  boxMarginAt_mono marginAt_8663 (by decide +kernel)
open private BoxTrial.VBox8666.whole_ok BoxTrial.VBox8666.node_checks BoxTrial.VBox8666.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8666
/-- archive line 8666: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8666 : BoxMarginAt BoxTrial.VBox8666.target (17/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8666.whole_ok BoxTrial.VBox8666.node_checks (by decide +kernel)
theorem marginK_8666 : BoxMarginAt BoxTrial.VBox8666.target (floorOfK 4000 8666 BoxTrial.VBox8666.target) :=
  boxMarginAt_mono marginAt_8666 (by decide +kernel)
end BoxTrial.VAt_c062
