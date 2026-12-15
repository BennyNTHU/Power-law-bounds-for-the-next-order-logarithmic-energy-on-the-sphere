import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12543
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12544
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12546
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12547
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12554
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12555
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12557
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12558
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12561
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12562
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12564
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12565
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12569
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12570
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12573
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12574
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12577
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12578
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12580
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12581
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12584
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12585
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12588
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12589
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12592
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12593
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12595
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12601
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12603
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12604
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12607
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12608
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12611
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12612
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12614
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12615
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12618
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12620
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12621
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12624
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12625
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12628
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12629
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12631
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12638
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12639
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12641
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12642
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12645
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12651
namespace BoxTrial.VAt_c086
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox12543.whole_ok BoxTrial.VBox12543.node_checks BoxTrial.VBox12543.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12543
/-- archive line 12543: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12543 : BoxMarginAt BoxTrial.VBox12543.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12543.whole_ok BoxTrial.VBox12543.node_checks (by decide +kernel)
theorem marginK_12543 : BoxMarginAt BoxTrial.VBox12543.target (floorOfK 4000 12543 BoxTrial.VBox12543.target) :=
  boxMarginAt_mono marginAt_12543 (by decide +kernel)
open private BoxTrial.VBox12544.whole_ok BoxTrial.VBox12544.node_checks BoxTrial.VBox12544.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12544
/-- archive line 12544: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12544 : BoxMarginAt BoxTrial.VBox12544.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12544.whole_ok BoxTrial.VBox12544.node_checks (by decide +kernel)
theorem marginK_12544 : BoxMarginAt BoxTrial.VBox12544.target (floorOfK 4000 12544 BoxTrial.VBox12544.target) :=
  boxMarginAt_mono marginAt_12544 (by decide +kernel)
open private BoxTrial.VBox12546.whole_ok BoxTrial.VBox12546.node_checks BoxTrial.VBox12546.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12546
/-- archive line 12546: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12546 : BoxMarginAt BoxTrial.VBox12546.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12546.whole_ok BoxTrial.VBox12546.node_checks (by decide +kernel)
theorem marginK_12546 : BoxMarginAt BoxTrial.VBox12546.target (floorOfK 4000 12546 BoxTrial.VBox12546.target) :=
  boxMarginAt_mono marginAt_12546 (by decide +kernel)
open private BoxTrial.VBox12547.whole_ok BoxTrial.VBox12547.node_checks BoxTrial.VBox12547.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12547
/-- archive line 12547: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12547 : BoxMarginAt BoxTrial.VBox12547.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12547.whole_ok BoxTrial.VBox12547.node_checks (by decide +kernel)
theorem marginK_12547 : BoxMarginAt BoxTrial.VBox12547.target (floorOfK 4000 12547 BoxTrial.VBox12547.target) :=
  boxMarginAt_mono marginAt_12547 (by decide +kernel)
open private BoxTrial.VBox12554.whole_ok BoxTrial.VBox12554.node_checks BoxTrial.VBox12554.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12554
/-- archive line 12554: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12554 : BoxMarginAt BoxTrial.VBox12554.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12554.whole_ok BoxTrial.VBox12554.node_checks (by decide +kernel)
theorem marginK_12554 : BoxMarginAt BoxTrial.VBox12554.target (floorOfK 4000 12554 BoxTrial.VBox12554.target) :=
  boxMarginAt_mono marginAt_12554 (by decide +kernel)
open private BoxTrial.VBox12555.whole_ok BoxTrial.VBox12555.node_checks BoxTrial.VBox12555.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12555
/-- archive line 12555: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12555 : BoxMarginAt BoxTrial.VBox12555.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12555.whole_ok BoxTrial.VBox12555.node_checks (by decide +kernel)
theorem marginK_12555 : BoxMarginAt BoxTrial.VBox12555.target (floorOfK 4000 12555 BoxTrial.VBox12555.target) :=
  boxMarginAt_mono marginAt_12555 (by decide +kernel)
open private BoxTrial.VBox12557.whole_ok BoxTrial.VBox12557.node_checks BoxTrial.VBox12557.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12557
/-- archive line 12557: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12557 : BoxMarginAt BoxTrial.VBox12557.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12557.whole_ok BoxTrial.VBox12557.node_checks (by decide +kernel)
theorem marginK_12557 : BoxMarginAt BoxTrial.VBox12557.target (floorOfK 4000 12557 BoxTrial.VBox12557.target) :=
  boxMarginAt_mono marginAt_12557 (by decide +kernel)
open private BoxTrial.VBox12558.whole_ok BoxTrial.VBox12558.node_checks BoxTrial.VBox12558.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12558
/-- archive line 12558: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12558 : BoxMarginAt BoxTrial.VBox12558.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12558.whole_ok BoxTrial.VBox12558.node_checks (by decide +kernel)
theorem marginK_12558 : BoxMarginAt BoxTrial.VBox12558.target (floorOfK 4000 12558 BoxTrial.VBox12558.target) :=
  boxMarginAt_mono marginAt_12558 (by decide +kernel)
open private BoxTrial.VBox12561.whole_ok BoxTrial.VBox12561.node_checks BoxTrial.VBox12561.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12561
/-- archive line 12561: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12561 : BoxMarginAt BoxTrial.VBox12561.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12561.whole_ok BoxTrial.VBox12561.node_checks (by decide +kernel)
theorem marginK_12561 : BoxMarginAt BoxTrial.VBox12561.target (floorOfK 4000 12561 BoxTrial.VBox12561.target) :=
  boxMarginAt_mono marginAt_12561 (by decide +kernel)
open private BoxTrial.VBox12562.whole_ok BoxTrial.VBox12562.node_checks BoxTrial.VBox12562.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12562
/-- archive line 12562: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12562 : BoxMarginAt BoxTrial.VBox12562.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12562.whole_ok BoxTrial.VBox12562.node_checks (by decide +kernel)
theorem marginK_12562 : BoxMarginAt BoxTrial.VBox12562.target (floorOfK 4000 12562 BoxTrial.VBox12562.target) :=
  boxMarginAt_mono marginAt_12562 (by decide +kernel)
open private BoxTrial.VBox12564.whole_ok BoxTrial.VBox12564.node_checks BoxTrial.VBox12564.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12564
/-- archive line 12564: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12564 : BoxMarginAt BoxTrial.VBox12564.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12564.whole_ok BoxTrial.VBox12564.node_checks (by decide +kernel)
theorem marginK_12564 : BoxMarginAt BoxTrial.VBox12564.target (floorOfK 4000 12564 BoxTrial.VBox12564.target) :=
  boxMarginAt_mono marginAt_12564 (by decide +kernel)
open private BoxTrial.VBox12565.whole_ok BoxTrial.VBox12565.node_checks BoxTrial.VBox12565.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12565
/-- archive line 12565: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12565 : BoxMarginAt BoxTrial.VBox12565.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12565.whole_ok BoxTrial.VBox12565.node_checks (by decide +kernel)
theorem marginK_12565 : BoxMarginAt BoxTrial.VBox12565.target (floorOfK 4000 12565 BoxTrial.VBox12565.target) :=
  boxMarginAt_mono marginAt_12565 (by decide +kernel)
open private BoxTrial.VBox12569.whole_ok BoxTrial.VBox12569.node_checks BoxTrial.VBox12569.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12569
/-- archive line 12569: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12569 : BoxMarginAt BoxTrial.VBox12569.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12569.whole_ok BoxTrial.VBox12569.node_checks (by decide +kernel)
theorem marginK_12569 : BoxMarginAt BoxTrial.VBox12569.target (floorOfK 4000 12569 BoxTrial.VBox12569.target) :=
  boxMarginAt_mono marginAt_12569 (by decide +kernel)
open private BoxTrial.VBox12570.whole_ok BoxTrial.VBox12570.node_checks BoxTrial.VBox12570.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12570
/-- archive line 12570: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12570 : BoxMarginAt BoxTrial.VBox12570.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12570.whole_ok BoxTrial.VBox12570.node_checks (by decide +kernel)
theorem marginK_12570 : BoxMarginAt BoxTrial.VBox12570.target (floorOfK 4000 12570 BoxTrial.VBox12570.target) :=
  boxMarginAt_mono marginAt_12570 (by decide +kernel)
open private BoxTrial.VBox12573.whole_ok BoxTrial.VBox12573.node_checks BoxTrial.VBox12573.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12573
/-- archive line 12573: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12573 : BoxMarginAt BoxTrial.VBox12573.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12573.whole_ok BoxTrial.VBox12573.node_checks (by decide +kernel)
theorem marginK_12573 : BoxMarginAt BoxTrial.VBox12573.target (floorOfK 4000 12573 BoxTrial.VBox12573.target) :=
  boxMarginAt_mono marginAt_12573 (by decide +kernel)
open private BoxTrial.VBox12574.whole_ok BoxTrial.VBox12574.node_checks BoxTrial.VBox12574.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12574
/-- archive line 12574: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12574 : BoxMarginAt BoxTrial.VBox12574.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12574.whole_ok BoxTrial.VBox12574.node_checks (by decide +kernel)
theorem marginK_12574 : BoxMarginAt BoxTrial.VBox12574.target (floorOfK 4000 12574 BoxTrial.VBox12574.target) :=
  boxMarginAt_mono marginAt_12574 (by decide +kernel)
open private BoxTrial.VBox12577.whole_ok BoxTrial.VBox12577.node_checks BoxTrial.VBox12577.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12577
/-- archive line 12577: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12577 : BoxMarginAt BoxTrial.VBox12577.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12577.whole_ok BoxTrial.VBox12577.node_checks (by decide +kernel)
theorem marginK_12577 : BoxMarginAt BoxTrial.VBox12577.target (floorOfK 4000 12577 BoxTrial.VBox12577.target) :=
  boxMarginAt_mono marginAt_12577 (by decide +kernel)
open private BoxTrial.VBox12578.whole_ok BoxTrial.VBox12578.node_checks BoxTrial.VBox12578.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12578
/-- archive line 12578: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12578 : BoxMarginAt BoxTrial.VBox12578.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12578.whole_ok BoxTrial.VBox12578.node_checks (by decide +kernel)
theorem marginK_12578 : BoxMarginAt BoxTrial.VBox12578.target (floorOfK 4000 12578 BoxTrial.VBox12578.target) :=
  boxMarginAt_mono marginAt_12578 (by decide +kernel)
open private BoxTrial.VBox12580.whole_ok BoxTrial.VBox12580.node_checks BoxTrial.VBox12580.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12580
/-- archive line 12580: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12580 : BoxMarginAt BoxTrial.VBox12580.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12580.whole_ok BoxTrial.VBox12580.node_checks (by decide +kernel)
theorem marginK_12580 : BoxMarginAt BoxTrial.VBox12580.target (floorOfK 4000 12580 BoxTrial.VBox12580.target) :=
  boxMarginAt_mono marginAt_12580 (by decide +kernel)
open private BoxTrial.VBox12581.whole_ok BoxTrial.VBox12581.node_checks BoxTrial.VBox12581.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12581
/-- archive line 12581: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12581 : BoxMarginAt BoxTrial.VBox12581.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12581.whole_ok BoxTrial.VBox12581.node_checks (by decide +kernel)
theorem marginK_12581 : BoxMarginAt BoxTrial.VBox12581.target (floorOfK 4000 12581 BoxTrial.VBox12581.target) :=
  boxMarginAt_mono marginAt_12581 (by decide +kernel)
open private BoxTrial.VBox12584.whole_ok BoxTrial.VBox12584.node_checks BoxTrial.VBox12584.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12584
/-- archive line 12584: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12584 : BoxMarginAt BoxTrial.VBox12584.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12584.whole_ok BoxTrial.VBox12584.node_checks (by decide +kernel)
theorem marginK_12584 : BoxMarginAt BoxTrial.VBox12584.target (floorOfK 4000 12584 BoxTrial.VBox12584.target) :=
  boxMarginAt_mono marginAt_12584 (by decide +kernel)
open private BoxTrial.VBox12585.whole_ok BoxTrial.VBox12585.node_checks BoxTrial.VBox12585.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12585
/-- archive line 12585: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12585 : BoxMarginAt BoxTrial.VBox12585.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12585.whole_ok BoxTrial.VBox12585.node_checks (by decide +kernel)
theorem marginK_12585 : BoxMarginAt BoxTrial.VBox12585.target (floorOfK 4000 12585 BoxTrial.VBox12585.target) :=
  boxMarginAt_mono marginAt_12585 (by decide +kernel)
open private BoxTrial.VBox12588.whole_ok BoxTrial.VBox12588.node_checks BoxTrial.VBox12588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12588
/-- archive line 12588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12588 : BoxMarginAt BoxTrial.VBox12588.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12588.whole_ok BoxTrial.VBox12588.node_checks (by decide +kernel)
theorem marginK_12588 : BoxMarginAt BoxTrial.VBox12588.target (floorOfK 4000 12588 BoxTrial.VBox12588.target) :=
  boxMarginAt_mono marginAt_12588 (by decide +kernel)
open private BoxTrial.VBox12589.whole_ok BoxTrial.VBox12589.node_checks BoxTrial.VBox12589.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12589
/-- archive line 12589: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12589 : BoxMarginAt BoxTrial.VBox12589.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12589.whole_ok BoxTrial.VBox12589.node_checks (by decide +kernel)
theorem marginK_12589 : BoxMarginAt BoxTrial.VBox12589.target (floorOfK 4000 12589 BoxTrial.VBox12589.target) :=
  boxMarginAt_mono marginAt_12589 (by decide +kernel)
open private BoxTrial.VBox12592.whole_ok BoxTrial.VBox12592.node_checks BoxTrial.VBox12592.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12592
/-- archive line 12592: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12592 : BoxMarginAt BoxTrial.VBox12592.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12592.whole_ok BoxTrial.VBox12592.node_checks (by decide +kernel)
theorem marginK_12592 : BoxMarginAt BoxTrial.VBox12592.target (floorOfK 4000 12592 BoxTrial.VBox12592.target) :=
  boxMarginAt_mono marginAt_12592 (by decide +kernel)
open private BoxTrial.VBox12593.whole_ok BoxTrial.VBox12593.node_checks BoxTrial.VBox12593.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12593
/-- archive line 12593: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12593 : BoxMarginAt BoxTrial.VBox12593.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12593.whole_ok BoxTrial.VBox12593.node_checks (by decide +kernel)
theorem marginK_12593 : BoxMarginAt BoxTrial.VBox12593.target (floorOfK 4000 12593 BoxTrial.VBox12593.target) :=
  boxMarginAt_mono marginAt_12593 (by decide +kernel)
open private BoxTrial.VBox12595.whole_ok BoxTrial.VBox12595.node_checks BoxTrial.VBox12595.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12595
/-- archive line 12595: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12595 : BoxMarginAt BoxTrial.VBox12595.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12595.whole_ok BoxTrial.VBox12595.node_checks (by decide +kernel)
theorem marginK_12595 : BoxMarginAt BoxTrial.VBox12595.target (floorOfK 4000 12595 BoxTrial.VBox12595.target) :=
  boxMarginAt_mono marginAt_12595 (by decide +kernel)
open private BoxTrial.VBox12601.whole_ok BoxTrial.VBox12601.node_checks BoxTrial.VBox12601.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12601
/-- archive line 12601: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12601 : BoxMarginAt BoxTrial.VBox12601.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12601.whole_ok BoxTrial.VBox12601.node_checks (by decide +kernel)
theorem marginK_12601 : BoxMarginAt BoxTrial.VBox12601.target (floorOfK 4000 12601 BoxTrial.VBox12601.target) :=
  boxMarginAt_mono marginAt_12601 (by decide +kernel)
open private BoxTrial.VBox12603.whole_ok BoxTrial.VBox12603.node_checks BoxTrial.VBox12603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12603
/-- archive line 12603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12603 : BoxMarginAt BoxTrial.VBox12603.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12603.whole_ok BoxTrial.VBox12603.node_checks (by decide +kernel)
theorem marginK_12603 : BoxMarginAt BoxTrial.VBox12603.target (floorOfK 4000 12603 BoxTrial.VBox12603.target) :=
  boxMarginAt_mono marginAt_12603 (by decide +kernel)
open private BoxTrial.VBox12604.whole_ok BoxTrial.VBox12604.node_checks BoxTrial.VBox12604.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12604
/-- archive line 12604: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12604 : BoxMarginAt BoxTrial.VBox12604.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12604.whole_ok BoxTrial.VBox12604.node_checks (by decide +kernel)
theorem marginK_12604 : BoxMarginAt BoxTrial.VBox12604.target (floorOfK 4000 12604 BoxTrial.VBox12604.target) :=
  boxMarginAt_mono marginAt_12604 (by decide +kernel)
open private BoxTrial.VBox12607.whole_ok BoxTrial.VBox12607.node_checks BoxTrial.VBox12607.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12607
/-- archive line 12607: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12607 : BoxMarginAt BoxTrial.VBox12607.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12607.whole_ok BoxTrial.VBox12607.node_checks (by decide +kernel)
theorem marginK_12607 : BoxMarginAt BoxTrial.VBox12607.target (floorOfK 4000 12607 BoxTrial.VBox12607.target) :=
  boxMarginAt_mono marginAt_12607 (by decide +kernel)
open private BoxTrial.VBox12608.whole_ok BoxTrial.VBox12608.node_checks BoxTrial.VBox12608.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12608
/-- archive line 12608: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12608 : BoxMarginAt BoxTrial.VBox12608.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12608.whole_ok BoxTrial.VBox12608.node_checks (by decide +kernel)
theorem marginK_12608 : BoxMarginAt BoxTrial.VBox12608.target (floorOfK 4000 12608 BoxTrial.VBox12608.target) :=
  boxMarginAt_mono marginAt_12608 (by decide +kernel)
open private BoxTrial.VBox12611.whole_ok BoxTrial.VBox12611.node_checks BoxTrial.VBox12611.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12611
/-- archive line 12611: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12611 : BoxMarginAt BoxTrial.VBox12611.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12611.whole_ok BoxTrial.VBox12611.node_checks (by decide +kernel)
theorem marginK_12611 : BoxMarginAt BoxTrial.VBox12611.target (floorOfK 4000 12611 BoxTrial.VBox12611.target) :=
  boxMarginAt_mono marginAt_12611 (by decide +kernel)
open private BoxTrial.VBox12612.whole_ok BoxTrial.VBox12612.node_checks BoxTrial.VBox12612.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12612
/-- archive line 12612: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12612 : BoxMarginAt BoxTrial.VBox12612.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12612.whole_ok BoxTrial.VBox12612.node_checks (by decide +kernel)
theorem marginK_12612 : BoxMarginAt BoxTrial.VBox12612.target (floorOfK 4000 12612 BoxTrial.VBox12612.target) :=
  boxMarginAt_mono marginAt_12612 (by decide +kernel)
open private BoxTrial.VBox12614.whole_ok BoxTrial.VBox12614.node_checks BoxTrial.VBox12614.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12614
/-- archive line 12614: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12614 : BoxMarginAt BoxTrial.VBox12614.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12614.whole_ok BoxTrial.VBox12614.node_checks (by decide +kernel)
theorem marginK_12614 : BoxMarginAt BoxTrial.VBox12614.target (floorOfK 4000 12614 BoxTrial.VBox12614.target) :=
  boxMarginAt_mono marginAt_12614 (by decide +kernel)
open private BoxTrial.VBox12615.whole_ok BoxTrial.VBox12615.node_checks BoxTrial.VBox12615.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12615
/-- archive line 12615: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12615 : BoxMarginAt BoxTrial.VBox12615.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12615.whole_ok BoxTrial.VBox12615.node_checks (by decide +kernel)
theorem marginK_12615 : BoxMarginAt BoxTrial.VBox12615.target (floorOfK 4000 12615 BoxTrial.VBox12615.target) :=
  boxMarginAt_mono marginAt_12615 (by decide +kernel)
open private BoxTrial.VBox12618.whole_ok BoxTrial.VBox12618.node_checks BoxTrial.VBox12618.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12618
/-- archive line 12618: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12618 : BoxMarginAt BoxTrial.VBox12618.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12618.whole_ok BoxTrial.VBox12618.node_checks (by decide +kernel)
theorem marginK_12618 : BoxMarginAt BoxTrial.VBox12618.target (floorOfK 4000 12618 BoxTrial.VBox12618.target) :=
  boxMarginAt_mono marginAt_12618 (by decide +kernel)
open private BoxTrial.VBox12620.whole_ok BoxTrial.VBox12620.node_checks BoxTrial.VBox12620.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12620
/-- archive line 12620: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12620 : BoxMarginAt BoxTrial.VBox12620.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12620.whole_ok BoxTrial.VBox12620.node_checks (by decide +kernel)
theorem marginK_12620 : BoxMarginAt BoxTrial.VBox12620.target (floorOfK 4000 12620 BoxTrial.VBox12620.target) :=
  boxMarginAt_mono marginAt_12620 (by decide +kernel)
open private BoxTrial.VBox12621.whole_ok BoxTrial.VBox12621.node_checks BoxTrial.VBox12621.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12621
/-- archive line 12621: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12621 : BoxMarginAt BoxTrial.VBox12621.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12621.whole_ok BoxTrial.VBox12621.node_checks (by decide +kernel)
theorem marginK_12621 : BoxMarginAt BoxTrial.VBox12621.target (floorOfK 4000 12621 BoxTrial.VBox12621.target) :=
  boxMarginAt_mono marginAt_12621 (by decide +kernel)
open private BoxTrial.VBox12624.whole_ok BoxTrial.VBox12624.node_checks BoxTrial.VBox12624.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12624
/-- archive line 12624: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12624 : BoxMarginAt BoxTrial.VBox12624.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12624.whole_ok BoxTrial.VBox12624.node_checks (by decide +kernel)
theorem marginK_12624 : BoxMarginAt BoxTrial.VBox12624.target (floorOfK 4000 12624 BoxTrial.VBox12624.target) :=
  boxMarginAt_mono marginAt_12624 (by decide +kernel)
open private BoxTrial.VBox12625.whole_ok BoxTrial.VBox12625.node_checks BoxTrial.VBox12625.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12625
/-- archive line 12625: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12625 : BoxMarginAt BoxTrial.VBox12625.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12625.whole_ok BoxTrial.VBox12625.node_checks (by decide +kernel)
theorem marginK_12625 : BoxMarginAt BoxTrial.VBox12625.target (floorOfK 4000 12625 BoxTrial.VBox12625.target) :=
  boxMarginAt_mono marginAt_12625 (by decide +kernel)
open private BoxTrial.VBox12628.whole_ok BoxTrial.VBox12628.node_checks BoxTrial.VBox12628.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12628
/-- archive line 12628: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12628 : BoxMarginAt BoxTrial.VBox12628.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12628.whole_ok BoxTrial.VBox12628.node_checks (by decide +kernel)
theorem marginK_12628 : BoxMarginAt BoxTrial.VBox12628.target (floorOfK 4000 12628 BoxTrial.VBox12628.target) :=
  boxMarginAt_mono marginAt_12628 (by decide +kernel)
open private BoxTrial.VBox12629.whole_ok BoxTrial.VBox12629.node_checks BoxTrial.VBox12629.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12629
/-- archive line 12629: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12629 : BoxMarginAt BoxTrial.VBox12629.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12629.whole_ok BoxTrial.VBox12629.node_checks (by decide +kernel)
theorem marginK_12629 : BoxMarginAt BoxTrial.VBox12629.target (floorOfK 4000 12629 BoxTrial.VBox12629.target) :=
  boxMarginAt_mono marginAt_12629 (by decide +kernel)
open private BoxTrial.VBox12631.whole_ok BoxTrial.VBox12631.node_checks BoxTrial.VBox12631.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12631
/-- archive line 12631: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12631 : BoxMarginAt BoxTrial.VBox12631.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12631.whole_ok BoxTrial.VBox12631.node_checks (by decide +kernel)
theorem marginK_12631 : BoxMarginAt BoxTrial.VBox12631.target (floorOfK 4000 12631 BoxTrial.VBox12631.target) :=
  boxMarginAt_mono marginAt_12631 (by decide +kernel)
open private BoxTrial.VBox12638.whole_ok BoxTrial.VBox12638.node_checks BoxTrial.VBox12638.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12638
/-- archive line 12638: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12638 : BoxMarginAt BoxTrial.VBox12638.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12638.whole_ok BoxTrial.VBox12638.node_checks (by decide +kernel)
theorem marginK_12638 : BoxMarginAt BoxTrial.VBox12638.target (floorOfK 4000 12638 BoxTrial.VBox12638.target) :=
  boxMarginAt_mono marginAt_12638 (by decide +kernel)
open private BoxTrial.VBox12639.whole_ok BoxTrial.VBox12639.node_checks BoxTrial.VBox12639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12639
/-- archive line 12639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12639 : BoxMarginAt BoxTrial.VBox12639.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12639.whole_ok BoxTrial.VBox12639.node_checks (by decide +kernel)
theorem marginK_12639 : BoxMarginAt BoxTrial.VBox12639.target (floorOfK 4000 12639 BoxTrial.VBox12639.target) :=
  boxMarginAt_mono marginAt_12639 (by decide +kernel)
open private BoxTrial.VBox12641.whole_ok BoxTrial.VBox12641.node_checks BoxTrial.VBox12641.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12641
/-- archive line 12641: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12641 : BoxMarginAt BoxTrial.VBox12641.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12641.whole_ok BoxTrial.VBox12641.node_checks (by decide +kernel)
theorem marginK_12641 : BoxMarginAt BoxTrial.VBox12641.target (floorOfK 4000 12641 BoxTrial.VBox12641.target) :=
  boxMarginAt_mono marginAt_12641 (by decide +kernel)
open private BoxTrial.VBox12642.whole_ok BoxTrial.VBox12642.node_checks BoxTrial.VBox12642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12642
/-- archive line 12642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12642 : BoxMarginAt BoxTrial.VBox12642.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12642.whole_ok BoxTrial.VBox12642.node_checks (by decide +kernel)
theorem marginK_12642 : BoxMarginAt BoxTrial.VBox12642.target (floorOfK 4000 12642 BoxTrial.VBox12642.target) :=
  boxMarginAt_mono marginAt_12642 (by decide +kernel)
open private BoxTrial.VBox12645.whole_ok BoxTrial.VBox12645.node_checks BoxTrial.VBox12645.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12645
/-- archive line 12645: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12645 : BoxMarginAt BoxTrial.VBox12645.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12645.whole_ok BoxTrial.VBox12645.node_checks (by decide +kernel)
theorem marginK_12645 : BoxMarginAt BoxTrial.VBox12645.target (floorOfK 4000 12645 BoxTrial.VBox12645.target) :=
  boxMarginAt_mono marginAt_12645 (by decide +kernel)
open private BoxTrial.VBox12651.whole_ok BoxTrial.VBox12651.node_checks BoxTrial.VBox12651.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12651
/-- archive line 12651: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12651 : BoxMarginAt BoxTrial.VBox12651.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12651.whole_ok BoxTrial.VBox12651.node_checks (by decide +kernel)
theorem marginK_12651 : BoxMarginAt BoxTrial.VBox12651.target (floorOfK 4000 12651 BoxTrial.VBox12651.target) :=
  boxMarginAt_mono marginAt_12651 (by decide +kernel)
end BoxTrial.VAt_c086
