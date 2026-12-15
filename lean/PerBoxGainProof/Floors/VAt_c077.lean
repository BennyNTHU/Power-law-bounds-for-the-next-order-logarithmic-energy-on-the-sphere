import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10581
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10583
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10584
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10587
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10588
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10635
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10636
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10638
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10639
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10642
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10643
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10651
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10662
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10666
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10667
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10690
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10768
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10771
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10773
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10774
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10785
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10801
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10802
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11522
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11523
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11525
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11526
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11529
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11530
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11532
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11533
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11537
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11539
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11540
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11542
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11544
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11546
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11547
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11551
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11552
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11554
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11556
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11557
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11560
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11561
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11564
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11565
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11567
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11573
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11574
namespace BoxTrial.VAt_c077
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox10581.whole_ok BoxTrial.VBox10581.node_checks BoxTrial.VBox10581.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10581
/-- archive line 10581: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10581 : BoxMarginAt BoxTrial.VBox10581.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10581.whole_ok BoxTrial.VBox10581.node_checks (by decide +kernel)
theorem marginK_10581 : BoxMarginAt BoxTrial.VBox10581.target (floorOfK 4000 10581 BoxTrial.VBox10581.target) :=
  boxMarginAt_mono marginAt_10581 (by decide +kernel)
open private BoxTrial.VBox10583.whole_ok BoxTrial.VBox10583.node_checks BoxTrial.VBox10583.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10583
/-- archive line 10583: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10583 : BoxMarginAt BoxTrial.VBox10583.target (93/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10583.whole_ok BoxTrial.VBox10583.node_checks (by decide +kernel)
theorem marginK_10583 : BoxMarginAt BoxTrial.VBox10583.target (floorOfK 4000 10583 BoxTrial.VBox10583.target) :=
  boxMarginAt_mono marginAt_10583 (by decide +kernel)
open private BoxTrial.VBox10584.whole_ok BoxTrial.VBox10584.node_checks BoxTrial.VBox10584.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10584
/-- archive line 10584: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10584 : BoxMarginAt BoxTrial.VBox10584.target (47/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10584.whole_ok BoxTrial.VBox10584.node_checks (by decide +kernel)
theorem marginK_10584 : BoxMarginAt BoxTrial.VBox10584.target (floorOfK 4000 10584 BoxTrial.VBox10584.target) :=
  boxMarginAt_mono marginAt_10584 (by decide +kernel)
open private BoxTrial.VBox10587.whole_ok BoxTrial.VBox10587.node_checks BoxTrial.VBox10587.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10587
/-- archive line 10587: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10587 : BoxMarginAt BoxTrial.VBox10587.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10587.whole_ok BoxTrial.VBox10587.node_checks (by decide +kernel)
theorem marginK_10587 : BoxMarginAt BoxTrial.VBox10587.target (floorOfK 4000 10587 BoxTrial.VBox10587.target) :=
  boxMarginAt_mono marginAt_10587 (by decide +kernel)
open private BoxTrial.VBox10588.whole_ok BoxTrial.VBox10588.node_checks BoxTrial.VBox10588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10588
/-- archive line 10588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10588 : BoxMarginAt BoxTrial.VBox10588.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10588.whole_ok BoxTrial.VBox10588.node_checks (by decide +kernel)
theorem marginK_10588 : BoxMarginAt BoxTrial.VBox10588.target (floorOfK 4000 10588 BoxTrial.VBox10588.target) :=
  boxMarginAt_mono marginAt_10588 (by decide +kernel)
open private BoxTrial.VBox10635.whole_ok BoxTrial.VBox10635.node_checks BoxTrial.VBox10635.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10635
/-- archive line 10635: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10635 : BoxMarginAt BoxTrial.VBox10635.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10635.whole_ok BoxTrial.VBox10635.node_checks (by decide +kernel)
theorem marginK_10635 : BoxMarginAt BoxTrial.VBox10635.target (floorOfK 4000 10635 BoxTrial.VBox10635.target) :=
  boxMarginAt_mono marginAt_10635 (by decide +kernel)
open private BoxTrial.VBox10636.whole_ok BoxTrial.VBox10636.node_checks BoxTrial.VBox10636.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10636
/-- archive line 10636: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10636 : BoxMarginAt BoxTrial.VBox10636.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10636.whole_ok BoxTrial.VBox10636.node_checks (by decide +kernel)
theorem marginK_10636 : BoxMarginAt BoxTrial.VBox10636.target (floorOfK 4000 10636 BoxTrial.VBox10636.target) :=
  boxMarginAt_mono marginAt_10636 (by decide +kernel)
open private BoxTrial.VBox10638.whole_ok BoxTrial.VBox10638.node_checks BoxTrial.VBox10638.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10638
/-- archive line 10638: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10638 : BoxMarginAt BoxTrial.VBox10638.target (91/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10638.whole_ok BoxTrial.VBox10638.node_checks (by decide +kernel)
theorem marginK_10638 : BoxMarginAt BoxTrial.VBox10638.target (floorOfK 4000 10638 BoxTrial.VBox10638.target) :=
  boxMarginAt_mono marginAt_10638 (by decide +kernel)
open private BoxTrial.VBox10639.whole_ok BoxTrial.VBox10639.node_checks BoxTrial.VBox10639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10639
/-- archive line 10639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10639 : BoxMarginAt BoxTrial.VBox10639.target (79/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10639.whole_ok BoxTrial.VBox10639.node_checks (by decide +kernel)
theorem marginK_10639 : BoxMarginAt BoxTrial.VBox10639.target (floorOfK 4000 10639 BoxTrial.VBox10639.target) :=
  boxMarginAt_mono marginAt_10639 (by decide +kernel)
open private BoxTrial.VBox10642.whole_ok BoxTrial.VBox10642.node_checks BoxTrial.VBox10642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10642
/-- archive line 10642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10642 : BoxMarginAt BoxTrial.VBox10642.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10642.whole_ok BoxTrial.VBox10642.node_checks (by decide +kernel)
theorem marginK_10642 : BoxMarginAt BoxTrial.VBox10642.target (floorOfK 4000 10642 BoxTrial.VBox10642.target) :=
  boxMarginAt_mono marginAt_10642 (by decide +kernel)
open private BoxTrial.VBox10643.whole_ok BoxTrial.VBox10643.node_checks BoxTrial.VBox10643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10643
/-- archive line 10643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10643 : BoxMarginAt BoxTrial.VBox10643.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10643.whole_ok BoxTrial.VBox10643.node_checks (by decide +kernel)
theorem marginK_10643 : BoxMarginAt BoxTrial.VBox10643.target (floorOfK 4000 10643 BoxTrial.VBox10643.target) :=
  boxMarginAt_mono marginAt_10643 (by decide +kernel)
open private BoxTrial.VBox10651.whole_ok BoxTrial.VBox10651.node_checks BoxTrial.VBox10651.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10651
/-- archive line 10651: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10651 : BoxMarginAt BoxTrial.VBox10651.target (41/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10651.whole_ok BoxTrial.VBox10651.node_checks (by decide +kernel)
theorem marginK_10651 : BoxMarginAt BoxTrial.VBox10651.target (floorOfK 4000 10651 BoxTrial.VBox10651.target) :=
  boxMarginAt_mono marginAt_10651 (by decide +kernel)
open private BoxTrial.VBox10662.whole_ok BoxTrial.VBox10662.node_checks BoxTrial.VBox10662.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10662
/-- archive line 10662: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10662 : BoxMarginAt BoxTrial.VBox10662.target (47/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10662.whole_ok BoxTrial.VBox10662.node_checks (by decide +kernel)
theorem marginK_10662 : BoxMarginAt BoxTrial.VBox10662.target (floorOfK 4000 10662 BoxTrial.VBox10662.target) :=
  boxMarginAt_mono marginAt_10662 (by decide +kernel)
open private BoxTrial.VBox10666.whole_ok BoxTrial.VBox10666.node_checks BoxTrial.VBox10666.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10666
/-- archive line 10666: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10666 : BoxMarginAt BoxTrial.VBox10666.target (1/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10666.whole_ok BoxTrial.VBox10666.node_checks (by decide +kernel)
theorem marginK_10666 : BoxMarginAt BoxTrial.VBox10666.target (floorOfK 4000 10666 BoxTrial.VBox10666.target) :=
  boxMarginAt_mono marginAt_10666 (by decide +kernel)
open private BoxTrial.VBox10667.whole_ok BoxTrial.VBox10667.node_checks BoxTrial.VBox10667.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10667
/-- archive line 10667: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10667 : BoxMarginAt BoxTrial.VBox10667.target (13/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10667.whole_ok BoxTrial.VBox10667.node_checks (by decide +kernel)
theorem marginK_10667 : BoxMarginAt BoxTrial.VBox10667.target (floorOfK 4000 10667 BoxTrial.VBox10667.target) :=
  boxMarginAt_mono marginAt_10667 (by decide +kernel)
open private BoxTrial.VBox10690.whole_ok BoxTrial.VBox10690.node_checks BoxTrial.VBox10690.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10690
/-- archive line 10690: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10690 : BoxMarginAt BoxTrial.VBox10690.target (1/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10690.whole_ok BoxTrial.VBox10690.node_checks (by decide +kernel)
theorem marginK_10690 : BoxMarginAt BoxTrial.VBox10690.target (floorOfK 4000 10690 BoxTrial.VBox10690.target) :=
  boxMarginAt_mono marginAt_10690 (by decide +kernel)
open private BoxTrial.VBox10768.whole_ok BoxTrial.VBox10768.node_checks BoxTrial.VBox10768.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10768
/-- archive line 10768: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10768 : BoxMarginAt BoxTrial.VBox10768.target (13/2500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10768.whole_ok BoxTrial.VBox10768.node_checks (by decide +kernel)
theorem marginK_10768 : BoxMarginAt BoxTrial.VBox10768.target (floorOfK 4000 10768 BoxTrial.VBox10768.target) :=
  boxMarginAt_mono marginAt_10768 (by decide +kernel)
open private BoxTrial.VBox10771.whole_ok BoxTrial.VBox10771.node_checks BoxTrial.VBox10771.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10771
/-- archive line 10771: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10771 : BoxMarginAt BoxTrial.VBox10771.target (7/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10771.whole_ok BoxTrial.VBox10771.node_checks (by decide +kernel)
theorem marginK_10771 : BoxMarginAt BoxTrial.VBox10771.target (floorOfK 4000 10771 BoxTrial.VBox10771.target) :=
  boxMarginAt_mono marginAt_10771 (by decide +kernel)
open private BoxTrial.VBox10773.whole_ok BoxTrial.VBox10773.node_checks BoxTrial.VBox10773.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10773
/-- archive line 10773: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10773 : BoxMarginAt BoxTrial.VBox10773.target (83/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10773.whole_ok BoxTrial.VBox10773.node_checks (by decide +kernel)
theorem marginK_10773 : BoxMarginAt BoxTrial.VBox10773.target (floorOfK 4000 10773 BoxTrial.VBox10773.target) :=
  boxMarginAt_mono marginAt_10773 (by decide +kernel)
open private BoxTrial.VBox10774.whole_ok BoxTrial.VBox10774.node_checks BoxTrial.VBox10774.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10774
/-- archive line 10774: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10774 : BoxMarginAt BoxTrial.VBox10774.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10774.whole_ok BoxTrial.VBox10774.node_checks (by decide +kernel)
theorem marginK_10774 : BoxMarginAt BoxTrial.VBox10774.target (floorOfK 4000 10774 BoxTrial.VBox10774.target) :=
  boxMarginAt_mono marginAt_10774 (by decide +kernel)
open private BoxTrial.VBox10785.whole_ok BoxTrial.VBox10785.node_checks BoxTrial.VBox10785.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10785
/-- archive line 10785: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10785 : BoxMarginAt BoxTrial.VBox10785.target (41/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10785.whole_ok BoxTrial.VBox10785.node_checks (by decide +kernel)
theorem marginK_10785 : BoxMarginAt BoxTrial.VBox10785.target (floorOfK 4000 10785 BoxTrial.VBox10785.target) :=
  boxMarginAt_mono marginAt_10785 (by decide +kernel)
open private BoxTrial.VBox10801.whole_ok BoxTrial.VBox10801.node_checks BoxTrial.VBox10801.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10801
/-- archive line 10801: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10801 : BoxMarginAt BoxTrial.VBox10801.target (49/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10801.whole_ok BoxTrial.VBox10801.node_checks (by decide +kernel)
theorem marginK_10801 : BoxMarginAt BoxTrial.VBox10801.target (floorOfK 4000 10801 BoxTrial.VBox10801.target) :=
  boxMarginAt_mono marginAt_10801 (by decide +kernel)
open private BoxTrial.VBox10802.whole_ok BoxTrial.VBox10802.node_checks BoxTrial.VBox10802.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10802
/-- archive line 10802: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10802 : BoxMarginAt BoxTrial.VBox10802.target (31/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10802.whole_ok BoxTrial.VBox10802.node_checks (by decide +kernel)
theorem marginK_10802 : BoxMarginAt BoxTrial.VBox10802.target (floorOfK 4000 10802 BoxTrial.VBox10802.target) :=
  boxMarginAt_mono marginAt_10802 (by decide +kernel)
open private BoxTrial.VBox11522.whole_ok BoxTrial.VBox11522.node_checks BoxTrial.VBox11522.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11522
/-- archive line 11522: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11522 : BoxMarginAt BoxTrial.VBox11522.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11522.whole_ok BoxTrial.VBox11522.node_checks (by decide +kernel)
theorem marginK_11522 : BoxMarginAt BoxTrial.VBox11522.target (floorOfK 4000 11522 BoxTrial.VBox11522.target) :=
  boxMarginAt_mono marginAt_11522 (by decide +kernel)
open private BoxTrial.VBox11523.whole_ok BoxTrial.VBox11523.node_checks BoxTrial.VBox11523.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11523
/-- archive line 11523: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11523 : BoxMarginAt BoxTrial.VBox11523.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11523.whole_ok BoxTrial.VBox11523.node_checks (by decide +kernel)
theorem marginK_11523 : BoxMarginAt BoxTrial.VBox11523.target (floorOfK 4000 11523 BoxTrial.VBox11523.target) :=
  boxMarginAt_mono marginAt_11523 (by decide +kernel)
open private BoxTrial.VBox11525.whole_ok BoxTrial.VBox11525.node_checks BoxTrial.VBox11525.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11525
/-- archive line 11525: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11525 : BoxMarginAt BoxTrial.VBox11525.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11525.whole_ok BoxTrial.VBox11525.node_checks (by decide +kernel)
theorem marginK_11525 : BoxMarginAt BoxTrial.VBox11525.target (floorOfK 4000 11525 BoxTrial.VBox11525.target) :=
  boxMarginAt_mono marginAt_11525 (by decide +kernel)
open private BoxTrial.VBox11526.whole_ok BoxTrial.VBox11526.node_checks BoxTrial.VBox11526.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11526
/-- archive line 11526: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11526 : BoxMarginAt BoxTrial.VBox11526.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11526.whole_ok BoxTrial.VBox11526.node_checks (by decide +kernel)
theorem marginK_11526 : BoxMarginAt BoxTrial.VBox11526.target (floorOfK 4000 11526 BoxTrial.VBox11526.target) :=
  boxMarginAt_mono marginAt_11526 (by decide +kernel)
open private BoxTrial.VBox11529.whole_ok BoxTrial.VBox11529.node_checks BoxTrial.VBox11529.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11529
/-- archive line 11529: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11529 : BoxMarginAt BoxTrial.VBox11529.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11529.whole_ok BoxTrial.VBox11529.node_checks (by decide +kernel)
theorem marginK_11529 : BoxMarginAt BoxTrial.VBox11529.target (floorOfK 4000 11529 BoxTrial.VBox11529.target) :=
  boxMarginAt_mono marginAt_11529 (by decide +kernel)
open private BoxTrial.VBox11530.whole_ok BoxTrial.VBox11530.node_checks BoxTrial.VBox11530.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11530
/-- archive line 11530: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11530 : BoxMarginAt BoxTrial.VBox11530.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11530.whole_ok BoxTrial.VBox11530.node_checks (by decide +kernel)
theorem marginK_11530 : BoxMarginAt BoxTrial.VBox11530.target (floorOfK 4000 11530 BoxTrial.VBox11530.target) :=
  boxMarginAt_mono marginAt_11530 (by decide +kernel)
open private BoxTrial.VBox11532.whole_ok BoxTrial.VBox11532.node_checks BoxTrial.VBox11532.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11532
/-- archive line 11532: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11532 : BoxMarginAt BoxTrial.VBox11532.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox11532.whole_ok BoxTrial.VBox11532.node_checks (by decide +kernel)
theorem marginK_11532 : BoxMarginAt BoxTrial.VBox11532.target (floorOfK 4000 11532 BoxTrial.VBox11532.target) :=
  boxMarginAt_mono marginAt_11532 (by decide +kernel)
open private BoxTrial.VBox11533.whole_ok BoxTrial.VBox11533.node_checks BoxTrial.VBox11533.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11533
/-- archive line 11533: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11533 : BoxMarginAt BoxTrial.VBox11533.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11533.whole_ok BoxTrial.VBox11533.node_checks (by decide +kernel)
theorem marginK_11533 : BoxMarginAt BoxTrial.VBox11533.target (floorOfK 4000 11533 BoxTrial.VBox11533.target) :=
  boxMarginAt_mono marginAt_11533 (by decide +kernel)
open private BoxTrial.VBox11537.whole_ok BoxTrial.VBox11537.node_checks BoxTrial.VBox11537.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11537
/-- archive line 11537: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11537 : BoxMarginAt BoxTrial.VBox11537.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox11537.whole_ok BoxTrial.VBox11537.node_checks (by decide +kernel)
theorem marginK_11537 : BoxMarginAt BoxTrial.VBox11537.target (floorOfK 4000 11537 BoxTrial.VBox11537.target) :=
  boxMarginAt_mono marginAt_11537 (by decide +kernel)
open private BoxTrial.VBox11539.whole_ok BoxTrial.VBox11539.node_checks BoxTrial.VBox11539.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11539
/-- archive line 11539: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11539 : BoxMarginAt BoxTrial.VBox11539.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11539.whole_ok BoxTrial.VBox11539.node_checks (by decide +kernel)
theorem marginK_11539 : BoxMarginAt BoxTrial.VBox11539.target (floorOfK 4000 11539 BoxTrial.VBox11539.target) :=
  boxMarginAt_mono marginAt_11539 (by decide +kernel)
open private BoxTrial.VBox11540.whole_ok BoxTrial.VBox11540.node_checks BoxTrial.VBox11540.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11540
/-- archive line 11540: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11540 : BoxMarginAt BoxTrial.VBox11540.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11540.whole_ok BoxTrial.VBox11540.node_checks (by decide +kernel)
theorem marginK_11540 : BoxMarginAt BoxTrial.VBox11540.target (floorOfK 4000 11540 BoxTrial.VBox11540.target) :=
  boxMarginAt_mono marginAt_11540 (by decide +kernel)
open private BoxTrial.VBox11542.whole_ok BoxTrial.VBox11542.node_checks BoxTrial.VBox11542.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11542
/-- archive line 11542: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11542 : BoxMarginAt BoxTrial.VBox11542.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11542.whole_ok BoxTrial.VBox11542.node_checks (by decide +kernel)
theorem marginK_11542 : BoxMarginAt BoxTrial.VBox11542.target (floorOfK 4000 11542 BoxTrial.VBox11542.target) :=
  boxMarginAt_mono marginAt_11542 (by decide +kernel)
open private BoxTrial.VBox11544.whole_ok BoxTrial.VBox11544.node_checks BoxTrial.VBox11544.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11544
/-- archive line 11544: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11544 : BoxMarginAt BoxTrial.VBox11544.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11544.whole_ok BoxTrial.VBox11544.node_checks (by decide +kernel)
theorem marginK_11544 : BoxMarginAt BoxTrial.VBox11544.target (floorOfK 4000 11544 BoxTrial.VBox11544.target) :=
  boxMarginAt_mono marginAt_11544 (by decide +kernel)
open private BoxTrial.VBox11546.whole_ok BoxTrial.VBox11546.node_checks BoxTrial.VBox11546.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11546
/-- archive line 11546: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11546 : BoxMarginAt BoxTrial.VBox11546.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11546.whole_ok BoxTrial.VBox11546.node_checks (by decide +kernel)
theorem marginK_11546 : BoxMarginAt BoxTrial.VBox11546.target (floorOfK 4000 11546 BoxTrial.VBox11546.target) :=
  boxMarginAt_mono marginAt_11546 (by decide +kernel)
open private BoxTrial.VBox11547.whole_ok BoxTrial.VBox11547.node_checks BoxTrial.VBox11547.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11547
/-- archive line 11547: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11547 : BoxMarginAt BoxTrial.VBox11547.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11547.whole_ok BoxTrial.VBox11547.node_checks (by decide +kernel)
theorem marginK_11547 : BoxMarginAt BoxTrial.VBox11547.target (floorOfK 4000 11547 BoxTrial.VBox11547.target) :=
  boxMarginAt_mono marginAt_11547 (by decide +kernel)
open private BoxTrial.VBox11551.whole_ok BoxTrial.VBox11551.node_checks BoxTrial.VBox11551.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11551
/-- archive line 11551: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11551 : BoxMarginAt BoxTrial.VBox11551.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11551.whole_ok BoxTrial.VBox11551.node_checks (by decide +kernel)
theorem marginK_11551 : BoxMarginAt BoxTrial.VBox11551.target (floorOfK 4000 11551 BoxTrial.VBox11551.target) :=
  boxMarginAt_mono marginAt_11551 (by decide +kernel)
open private BoxTrial.VBox11552.whole_ok BoxTrial.VBox11552.node_checks BoxTrial.VBox11552.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11552
/-- archive line 11552: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11552 : BoxMarginAt BoxTrial.VBox11552.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11552.whole_ok BoxTrial.VBox11552.node_checks (by decide +kernel)
theorem marginK_11552 : BoxMarginAt BoxTrial.VBox11552.target (floorOfK 4000 11552 BoxTrial.VBox11552.target) :=
  boxMarginAt_mono marginAt_11552 (by decide +kernel)
open private BoxTrial.VBox11554.whole_ok BoxTrial.VBox11554.node_checks BoxTrial.VBox11554.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11554
/-- archive line 11554: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11554 : BoxMarginAt BoxTrial.VBox11554.target (3/62500 : ℚ) :=
  valueMarginAt BoxTrial.VBox11554.whole_ok BoxTrial.VBox11554.node_checks (by decide +kernel)
theorem marginK_11554 : BoxMarginAt BoxTrial.VBox11554.target (floorOfK 4000 11554 BoxTrial.VBox11554.target) :=
  boxMarginAt_mono marginAt_11554 (by decide +kernel)
open private BoxTrial.VBox11556.whole_ok BoxTrial.VBox11556.node_checks BoxTrial.VBox11556.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11556
/-- archive line 11556: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11556 : BoxMarginAt BoxTrial.VBox11556.target (19/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11556.whole_ok BoxTrial.VBox11556.node_checks (by decide +kernel)
theorem marginK_11556 : BoxMarginAt BoxTrial.VBox11556.target (floorOfK 4000 11556 BoxTrial.VBox11556.target) :=
  boxMarginAt_mono marginAt_11556 (by decide +kernel)
open private BoxTrial.VBox11557.whole_ok BoxTrial.VBox11557.node_checks BoxTrial.VBox11557.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11557
/-- archive line 11557: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11557 : BoxMarginAt BoxTrial.VBox11557.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11557.whole_ok BoxTrial.VBox11557.node_checks (by decide +kernel)
theorem marginK_11557 : BoxMarginAt BoxTrial.VBox11557.target (floorOfK 4000 11557 BoxTrial.VBox11557.target) :=
  boxMarginAt_mono marginAt_11557 (by decide +kernel)
open private BoxTrial.VBox11560.whole_ok BoxTrial.VBox11560.node_checks BoxTrial.VBox11560.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11560
/-- archive line 11560: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11560 : BoxMarginAt BoxTrial.VBox11560.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11560.whole_ok BoxTrial.VBox11560.node_checks (by decide +kernel)
theorem marginK_11560 : BoxMarginAt BoxTrial.VBox11560.target (floorOfK 4000 11560 BoxTrial.VBox11560.target) :=
  boxMarginAt_mono marginAt_11560 (by decide +kernel)
open private BoxTrial.VBox11561.whole_ok BoxTrial.VBox11561.node_checks BoxTrial.VBox11561.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11561
/-- archive line 11561: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11561 : BoxMarginAt BoxTrial.VBox11561.target (3/31250 : ℚ) :=
  valueMarginAt BoxTrial.VBox11561.whole_ok BoxTrial.VBox11561.node_checks (by decide +kernel)
theorem marginK_11561 : BoxMarginAt BoxTrial.VBox11561.target (floorOfK 4000 11561 BoxTrial.VBox11561.target) :=
  boxMarginAt_mono marginAt_11561 (by decide +kernel)
open private BoxTrial.VBox11564.whole_ok BoxTrial.VBox11564.node_checks BoxTrial.VBox11564.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11564
/-- archive line 11564: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11564 : BoxMarginAt BoxTrial.VBox11564.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox11564.whole_ok BoxTrial.VBox11564.node_checks (by decide +kernel)
theorem marginK_11564 : BoxMarginAt BoxTrial.VBox11564.target (floorOfK 4000 11564 BoxTrial.VBox11564.target) :=
  boxMarginAt_mono marginAt_11564 (by decide +kernel)
open private BoxTrial.VBox11565.whole_ok BoxTrial.VBox11565.node_checks BoxTrial.VBox11565.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11565
/-- archive line 11565: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11565 : BoxMarginAt BoxTrial.VBox11565.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11565.whole_ok BoxTrial.VBox11565.node_checks (by decide +kernel)
theorem marginK_11565 : BoxMarginAt BoxTrial.VBox11565.target (floorOfK 4000 11565 BoxTrial.VBox11565.target) :=
  boxMarginAt_mono marginAt_11565 (by decide +kernel)
open private BoxTrial.VBox11567.whole_ok BoxTrial.VBox11567.node_checks BoxTrial.VBox11567.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11567
/-- archive line 11567: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11567 : BoxMarginAt BoxTrial.VBox11567.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11567.whole_ok BoxTrial.VBox11567.node_checks (by decide +kernel)
theorem marginK_11567 : BoxMarginAt BoxTrial.VBox11567.target (floorOfK 4000 11567 BoxTrial.VBox11567.target) :=
  boxMarginAt_mono marginAt_11567 (by decide +kernel)
open private BoxTrial.VBox11573.whole_ok BoxTrial.VBox11573.node_checks BoxTrial.VBox11573.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11573
/-- archive line 11573: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11573 : BoxMarginAt BoxTrial.VBox11573.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11573.whole_ok BoxTrial.VBox11573.node_checks (by decide +kernel)
theorem marginK_11573 : BoxMarginAt BoxTrial.VBox11573.target (floorOfK 4000 11573 BoxTrial.VBox11573.target) :=
  boxMarginAt_mono marginAt_11573 (by decide +kernel)
open private BoxTrial.VBox11574.whole_ok BoxTrial.VBox11574.node_checks BoxTrial.VBox11574.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11574
/-- archive line 11574: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11574 : BoxMarginAt BoxTrial.VBox11574.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox11574.whole_ok BoxTrial.VBox11574.node_checks (by decide +kernel)
theorem marginK_11574 : BoxMarginAt BoxTrial.VBox11574.target (floorOfK 4000 11574 BoxTrial.VBox11574.target) :=
  boxMarginAt_mono marginAt_11574 (by decide +kernel)
end BoxTrial.VAt_c077
