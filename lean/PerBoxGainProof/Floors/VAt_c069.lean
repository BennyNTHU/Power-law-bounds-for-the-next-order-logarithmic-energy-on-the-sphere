import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9580
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9583
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9587
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9588
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9590
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9592
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9593
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9596
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9598
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9599
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9602
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9603
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9606
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9607
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9609
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9610
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9617
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9618
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9625
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9626
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9628
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9629
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9634
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9635
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9642
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9643
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9645
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9646
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9651
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9653
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9654
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9657
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9658
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9660
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9661
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9665
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9666
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9668
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9669
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9672
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9674
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9675
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9678
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9679
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9681
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9682
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9687
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9688
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9690
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9691
namespace BoxTrial.VAt_c069
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox9580.whole_ok BoxTrial.VBox9580.node_checks BoxTrial.VBox9580.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9580
/-- archive line 9580: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9580 : BoxMarginAt BoxTrial.VBox9580.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9580.whole_ok BoxTrial.VBox9580.node_checks (by decide +kernel)
theorem marginK_9580 : BoxMarginAt BoxTrial.VBox9580.target (floorOfK 4000 9580 BoxTrial.VBox9580.target) :=
  boxMarginAt_mono marginAt_9580 (by decide +kernel)
open private BoxTrial.VBox9583.whole_ok BoxTrial.VBox9583.node_checks BoxTrial.VBox9583.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9583
/-- archive line 9583: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9583 : BoxMarginAt BoxTrial.VBox9583.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9583.whole_ok BoxTrial.VBox9583.node_checks (by decide +kernel)
theorem marginK_9583 : BoxMarginAt BoxTrial.VBox9583.target (floorOfK 4000 9583 BoxTrial.VBox9583.target) :=
  boxMarginAt_mono marginAt_9583 (by decide +kernel)
open private BoxTrial.VBox9587.whole_ok BoxTrial.VBox9587.node_checks BoxTrial.VBox9587.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9587
/-- archive line 9587: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9587 : BoxMarginAt BoxTrial.VBox9587.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9587.whole_ok BoxTrial.VBox9587.node_checks (by decide +kernel)
theorem marginK_9587 : BoxMarginAt BoxTrial.VBox9587.target (floorOfK 4000 9587 BoxTrial.VBox9587.target) :=
  boxMarginAt_mono marginAt_9587 (by decide +kernel)
open private BoxTrial.VBox9588.whole_ok BoxTrial.VBox9588.node_checks BoxTrial.VBox9588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9588
/-- archive line 9588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9588 : BoxMarginAt BoxTrial.VBox9588.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9588.whole_ok BoxTrial.VBox9588.node_checks (by decide +kernel)
theorem marginK_9588 : BoxMarginAt BoxTrial.VBox9588.target (floorOfK 4000 9588 BoxTrial.VBox9588.target) :=
  boxMarginAt_mono marginAt_9588 (by decide +kernel)
open private BoxTrial.VBox9590.whole_ok BoxTrial.VBox9590.node_checks BoxTrial.VBox9590.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9590
/-- archive line 9590: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9590 : BoxMarginAt BoxTrial.VBox9590.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9590.whole_ok BoxTrial.VBox9590.node_checks (by decide +kernel)
theorem marginK_9590 : BoxMarginAt BoxTrial.VBox9590.target (floorOfK 4000 9590 BoxTrial.VBox9590.target) :=
  boxMarginAt_mono marginAt_9590 (by decide +kernel)
open private BoxTrial.VBox9592.whole_ok BoxTrial.VBox9592.node_checks BoxTrial.VBox9592.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9592
/-- archive line 9592: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9592 : BoxMarginAt BoxTrial.VBox9592.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9592.whole_ok BoxTrial.VBox9592.node_checks (by decide +kernel)
theorem marginK_9592 : BoxMarginAt BoxTrial.VBox9592.target (floorOfK 4000 9592 BoxTrial.VBox9592.target) :=
  boxMarginAt_mono marginAt_9592 (by decide +kernel)
open private BoxTrial.VBox9593.whole_ok BoxTrial.VBox9593.node_checks BoxTrial.VBox9593.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9593
/-- archive line 9593: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9593 : BoxMarginAt BoxTrial.VBox9593.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9593.whole_ok BoxTrial.VBox9593.node_checks (by decide +kernel)
theorem marginK_9593 : BoxMarginAt BoxTrial.VBox9593.target (floorOfK 4000 9593 BoxTrial.VBox9593.target) :=
  boxMarginAt_mono marginAt_9593 (by decide +kernel)
open private BoxTrial.VBox9596.whole_ok BoxTrial.VBox9596.node_checks BoxTrial.VBox9596.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9596
/-- archive line 9596: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9596 : BoxMarginAt BoxTrial.VBox9596.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9596.whole_ok BoxTrial.VBox9596.node_checks (by decide +kernel)
theorem marginK_9596 : BoxMarginAt BoxTrial.VBox9596.target (floorOfK 4000 9596 BoxTrial.VBox9596.target) :=
  boxMarginAt_mono marginAt_9596 (by decide +kernel)
open private BoxTrial.VBox9598.whole_ok BoxTrial.VBox9598.node_checks BoxTrial.VBox9598.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9598
/-- archive line 9598: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9598 : BoxMarginAt BoxTrial.VBox9598.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9598.whole_ok BoxTrial.VBox9598.node_checks (by decide +kernel)
theorem marginK_9598 : BoxMarginAt BoxTrial.VBox9598.target (floorOfK 4000 9598 BoxTrial.VBox9598.target) :=
  boxMarginAt_mono marginAt_9598 (by decide +kernel)
open private BoxTrial.VBox9599.whole_ok BoxTrial.VBox9599.node_checks BoxTrial.VBox9599.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9599
/-- archive line 9599: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9599 : BoxMarginAt BoxTrial.VBox9599.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9599.whole_ok BoxTrial.VBox9599.node_checks (by decide +kernel)
theorem marginK_9599 : BoxMarginAt BoxTrial.VBox9599.target (floorOfK 4000 9599 BoxTrial.VBox9599.target) :=
  boxMarginAt_mono marginAt_9599 (by decide +kernel)
open private BoxTrial.VBox9602.whole_ok BoxTrial.VBox9602.node_checks BoxTrial.VBox9602.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9602
/-- archive line 9602: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9602 : BoxMarginAt BoxTrial.VBox9602.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9602.whole_ok BoxTrial.VBox9602.node_checks (by decide +kernel)
theorem marginK_9602 : BoxMarginAt BoxTrial.VBox9602.target (floorOfK 4000 9602 BoxTrial.VBox9602.target) :=
  boxMarginAt_mono marginAt_9602 (by decide +kernel)
open private BoxTrial.VBox9603.whole_ok BoxTrial.VBox9603.node_checks BoxTrial.VBox9603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9603
/-- archive line 9603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9603 : BoxMarginAt BoxTrial.VBox9603.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9603.whole_ok BoxTrial.VBox9603.node_checks (by decide +kernel)
theorem marginK_9603 : BoxMarginAt BoxTrial.VBox9603.target (floorOfK 4000 9603 BoxTrial.VBox9603.target) :=
  boxMarginAt_mono marginAt_9603 (by decide +kernel)
open private BoxTrial.VBox9606.whole_ok BoxTrial.VBox9606.node_checks BoxTrial.VBox9606.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9606
/-- archive line 9606: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9606 : BoxMarginAt BoxTrial.VBox9606.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9606.whole_ok BoxTrial.VBox9606.node_checks (by decide +kernel)
theorem marginK_9606 : BoxMarginAt BoxTrial.VBox9606.target (floorOfK 4000 9606 BoxTrial.VBox9606.target) :=
  boxMarginAt_mono marginAt_9606 (by decide +kernel)
open private BoxTrial.VBox9607.whole_ok BoxTrial.VBox9607.node_checks BoxTrial.VBox9607.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9607
/-- archive line 9607: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9607 : BoxMarginAt BoxTrial.VBox9607.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9607.whole_ok BoxTrial.VBox9607.node_checks (by decide +kernel)
theorem marginK_9607 : BoxMarginAt BoxTrial.VBox9607.target (floorOfK 4000 9607 BoxTrial.VBox9607.target) :=
  boxMarginAt_mono marginAt_9607 (by decide +kernel)
open private BoxTrial.VBox9609.whole_ok BoxTrial.VBox9609.node_checks BoxTrial.VBox9609.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9609
/-- archive line 9609: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9609 : BoxMarginAt BoxTrial.VBox9609.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9609.whole_ok BoxTrial.VBox9609.node_checks (by decide +kernel)
theorem marginK_9609 : BoxMarginAt BoxTrial.VBox9609.target (floorOfK 4000 9609 BoxTrial.VBox9609.target) :=
  boxMarginAt_mono marginAt_9609 (by decide +kernel)
open private BoxTrial.VBox9610.whole_ok BoxTrial.VBox9610.node_checks BoxTrial.VBox9610.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9610
/-- archive line 9610: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9610 : BoxMarginAt BoxTrial.VBox9610.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9610.whole_ok BoxTrial.VBox9610.node_checks (by decide +kernel)
theorem marginK_9610 : BoxMarginAt BoxTrial.VBox9610.target (floorOfK 4000 9610 BoxTrial.VBox9610.target) :=
  boxMarginAt_mono marginAt_9610 (by decide +kernel)
open private BoxTrial.VBox9617.whole_ok BoxTrial.VBox9617.node_checks BoxTrial.VBox9617.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9617
/-- archive line 9617: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9617 : BoxMarginAt BoxTrial.VBox9617.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9617.whole_ok BoxTrial.VBox9617.node_checks (by decide +kernel)
theorem marginK_9617 : BoxMarginAt BoxTrial.VBox9617.target (floorOfK 4000 9617 BoxTrial.VBox9617.target) :=
  boxMarginAt_mono marginAt_9617 (by decide +kernel)
open private BoxTrial.VBox9618.whole_ok BoxTrial.VBox9618.node_checks BoxTrial.VBox9618.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9618
/-- archive line 9618: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9618 : BoxMarginAt BoxTrial.VBox9618.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9618.whole_ok BoxTrial.VBox9618.node_checks (by decide +kernel)
theorem marginK_9618 : BoxMarginAt BoxTrial.VBox9618.target (floorOfK 4000 9618 BoxTrial.VBox9618.target) :=
  boxMarginAt_mono marginAt_9618 (by decide +kernel)
open private BoxTrial.VBox9625.whole_ok BoxTrial.VBox9625.node_checks BoxTrial.VBox9625.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9625
/-- archive line 9625: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9625 : BoxMarginAt BoxTrial.VBox9625.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9625.whole_ok BoxTrial.VBox9625.node_checks (by decide +kernel)
theorem marginK_9625 : BoxMarginAt BoxTrial.VBox9625.target (floorOfK 4000 9625 BoxTrial.VBox9625.target) :=
  boxMarginAt_mono marginAt_9625 (by decide +kernel)
open private BoxTrial.VBox9626.whole_ok BoxTrial.VBox9626.node_checks BoxTrial.VBox9626.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9626
/-- archive line 9626: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9626 : BoxMarginAt BoxTrial.VBox9626.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9626.whole_ok BoxTrial.VBox9626.node_checks (by decide +kernel)
theorem marginK_9626 : BoxMarginAt BoxTrial.VBox9626.target (floorOfK 4000 9626 BoxTrial.VBox9626.target) :=
  boxMarginAt_mono marginAt_9626 (by decide +kernel)
open private BoxTrial.VBox9628.whole_ok BoxTrial.VBox9628.node_checks BoxTrial.VBox9628.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9628
/-- archive line 9628: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9628 : BoxMarginAt BoxTrial.VBox9628.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9628.whole_ok BoxTrial.VBox9628.node_checks (by decide +kernel)
theorem marginK_9628 : BoxMarginAt BoxTrial.VBox9628.target (floorOfK 4000 9628 BoxTrial.VBox9628.target) :=
  boxMarginAt_mono marginAt_9628 (by decide +kernel)
open private BoxTrial.VBox9629.whole_ok BoxTrial.VBox9629.node_checks BoxTrial.VBox9629.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9629
/-- archive line 9629: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9629 : BoxMarginAt BoxTrial.VBox9629.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9629.whole_ok BoxTrial.VBox9629.node_checks (by decide +kernel)
theorem marginK_9629 : BoxMarginAt BoxTrial.VBox9629.target (floorOfK 4000 9629 BoxTrial.VBox9629.target) :=
  boxMarginAt_mono marginAt_9629 (by decide +kernel)
open private BoxTrial.VBox9634.whole_ok BoxTrial.VBox9634.node_checks BoxTrial.VBox9634.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9634
/-- archive line 9634: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9634 : BoxMarginAt BoxTrial.VBox9634.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9634.whole_ok BoxTrial.VBox9634.node_checks (by decide +kernel)
theorem marginK_9634 : BoxMarginAt BoxTrial.VBox9634.target (floorOfK 4000 9634 BoxTrial.VBox9634.target) :=
  boxMarginAt_mono marginAt_9634 (by decide +kernel)
open private BoxTrial.VBox9635.whole_ok BoxTrial.VBox9635.node_checks BoxTrial.VBox9635.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9635
/-- archive line 9635: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9635 : BoxMarginAt BoxTrial.VBox9635.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9635.whole_ok BoxTrial.VBox9635.node_checks (by decide +kernel)
theorem marginK_9635 : BoxMarginAt BoxTrial.VBox9635.target (floorOfK 4000 9635 BoxTrial.VBox9635.target) :=
  boxMarginAt_mono marginAt_9635 (by decide +kernel)
open private BoxTrial.VBox9642.whole_ok BoxTrial.VBox9642.node_checks BoxTrial.VBox9642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9642
/-- archive line 9642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9642 : BoxMarginAt BoxTrial.VBox9642.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9642.whole_ok BoxTrial.VBox9642.node_checks (by decide +kernel)
theorem marginK_9642 : BoxMarginAt BoxTrial.VBox9642.target (floorOfK 4000 9642 BoxTrial.VBox9642.target) :=
  boxMarginAt_mono marginAt_9642 (by decide +kernel)
open private BoxTrial.VBox9643.whole_ok BoxTrial.VBox9643.node_checks BoxTrial.VBox9643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9643
/-- archive line 9643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9643 : BoxMarginAt BoxTrial.VBox9643.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9643.whole_ok BoxTrial.VBox9643.node_checks (by decide +kernel)
theorem marginK_9643 : BoxMarginAt BoxTrial.VBox9643.target (floorOfK 4000 9643 BoxTrial.VBox9643.target) :=
  boxMarginAt_mono marginAt_9643 (by decide +kernel)
open private BoxTrial.VBox9645.whole_ok BoxTrial.VBox9645.node_checks BoxTrial.VBox9645.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9645
/-- archive line 9645: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9645 : BoxMarginAt BoxTrial.VBox9645.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9645.whole_ok BoxTrial.VBox9645.node_checks (by decide +kernel)
theorem marginK_9645 : BoxMarginAt BoxTrial.VBox9645.target (floorOfK 4000 9645 BoxTrial.VBox9645.target) :=
  boxMarginAt_mono marginAt_9645 (by decide +kernel)
open private BoxTrial.VBox9646.whole_ok BoxTrial.VBox9646.node_checks BoxTrial.VBox9646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9646
/-- archive line 9646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9646 : BoxMarginAt BoxTrial.VBox9646.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9646.whole_ok BoxTrial.VBox9646.node_checks (by decide +kernel)
theorem marginK_9646 : BoxMarginAt BoxTrial.VBox9646.target (floorOfK 4000 9646 BoxTrial.VBox9646.target) :=
  boxMarginAt_mono marginAt_9646 (by decide +kernel)
open private BoxTrial.VBox9651.whole_ok BoxTrial.VBox9651.node_checks BoxTrial.VBox9651.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9651
/-- archive line 9651: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9651 : BoxMarginAt BoxTrial.VBox9651.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9651.whole_ok BoxTrial.VBox9651.node_checks (by decide +kernel)
theorem marginK_9651 : BoxMarginAt BoxTrial.VBox9651.target (floorOfK 4000 9651 BoxTrial.VBox9651.target) :=
  boxMarginAt_mono marginAt_9651 (by decide +kernel)
open private BoxTrial.VBox9653.whole_ok BoxTrial.VBox9653.node_checks BoxTrial.VBox9653.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9653
/-- archive line 9653: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9653 : BoxMarginAt BoxTrial.VBox9653.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9653.whole_ok BoxTrial.VBox9653.node_checks (by decide +kernel)
theorem marginK_9653 : BoxMarginAt BoxTrial.VBox9653.target (floorOfK 4000 9653 BoxTrial.VBox9653.target) :=
  boxMarginAt_mono marginAt_9653 (by decide +kernel)
open private BoxTrial.VBox9654.whole_ok BoxTrial.VBox9654.node_checks BoxTrial.VBox9654.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9654
/-- archive line 9654: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9654 : BoxMarginAt BoxTrial.VBox9654.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9654.whole_ok BoxTrial.VBox9654.node_checks (by decide +kernel)
theorem marginK_9654 : BoxMarginAt BoxTrial.VBox9654.target (floorOfK 4000 9654 BoxTrial.VBox9654.target) :=
  boxMarginAt_mono marginAt_9654 (by decide +kernel)
open private BoxTrial.VBox9657.whole_ok BoxTrial.VBox9657.node_checks BoxTrial.VBox9657.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9657
/-- archive line 9657: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9657 : BoxMarginAt BoxTrial.VBox9657.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9657.whole_ok BoxTrial.VBox9657.node_checks (by decide +kernel)
theorem marginK_9657 : BoxMarginAt BoxTrial.VBox9657.target (floorOfK 4000 9657 BoxTrial.VBox9657.target) :=
  boxMarginAt_mono marginAt_9657 (by decide +kernel)
open private BoxTrial.VBox9658.whole_ok BoxTrial.VBox9658.node_checks BoxTrial.VBox9658.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9658
/-- archive line 9658: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9658 : BoxMarginAt BoxTrial.VBox9658.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9658.whole_ok BoxTrial.VBox9658.node_checks (by decide +kernel)
theorem marginK_9658 : BoxMarginAt BoxTrial.VBox9658.target (floorOfK 4000 9658 BoxTrial.VBox9658.target) :=
  boxMarginAt_mono marginAt_9658 (by decide +kernel)
open private BoxTrial.VBox9660.whole_ok BoxTrial.VBox9660.node_checks BoxTrial.VBox9660.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9660
/-- archive line 9660: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9660 : BoxMarginAt BoxTrial.VBox9660.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9660.whole_ok BoxTrial.VBox9660.node_checks (by decide +kernel)
theorem marginK_9660 : BoxMarginAt BoxTrial.VBox9660.target (floorOfK 4000 9660 BoxTrial.VBox9660.target) :=
  boxMarginAt_mono marginAt_9660 (by decide +kernel)
open private BoxTrial.VBox9661.whole_ok BoxTrial.VBox9661.node_checks BoxTrial.VBox9661.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9661
/-- archive line 9661: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9661 : BoxMarginAt BoxTrial.VBox9661.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9661.whole_ok BoxTrial.VBox9661.node_checks (by decide +kernel)
theorem marginK_9661 : BoxMarginAt BoxTrial.VBox9661.target (floorOfK 4000 9661 BoxTrial.VBox9661.target) :=
  boxMarginAt_mono marginAt_9661 (by decide +kernel)
open private BoxTrial.VBox9665.whole_ok BoxTrial.VBox9665.node_checks BoxTrial.VBox9665.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9665
/-- archive line 9665: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9665 : BoxMarginAt BoxTrial.VBox9665.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9665.whole_ok BoxTrial.VBox9665.node_checks (by decide +kernel)
theorem marginK_9665 : BoxMarginAt BoxTrial.VBox9665.target (floorOfK 4000 9665 BoxTrial.VBox9665.target) :=
  boxMarginAt_mono marginAt_9665 (by decide +kernel)
open private BoxTrial.VBox9666.whole_ok BoxTrial.VBox9666.node_checks BoxTrial.VBox9666.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9666
/-- archive line 9666: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9666 : BoxMarginAt BoxTrial.VBox9666.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9666.whole_ok BoxTrial.VBox9666.node_checks (by decide +kernel)
theorem marginK_9666 : BoxMarginAt BoxTrial.VBox9666.target (floorOfK 4000 9666 BoxTrial.VBox9666.target) :=
  boxMarginAt_mono marginAt_9666 (by decide +kernel)
open private BoxTrial.VBox9668.whole_ok BoxTrial.VBox9668.node_checks BoxTrial.VBox9668.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9668
/-- archive line 9668: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9668 : BoxMarginAt BoxTrial.VBox9668.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9668.whole_ok BoxTrial.VBox9668.node_checks (by decide +kernel)
theorem marginK_9668 : BoxMarginAt BoxTrial.VBox9668.target (floorOfK 4000 9668 BoxTrial.VBox9668.target) :=
  boxMarginAt_mono marginAt_9668 (by decide +kernel)
open private BoxTrial.VBox9669.whole_ok BoxTrial.VBox9669.node_checks BoxTrial.VBox9669.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9669
/-- archive line 9669: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9669 : BoxMarginAt BoxTrial.VBox9669.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9669.whole_ok BoxTrial.VBox9669.node_checks (by decide +kernel)
theorem marginK_9669 : BoxMarginAt BoxTrial.VBox9669.target (floorOfK 4000 9669 BoxTrial.VBox9669.target) :=
  boxMarginAt_mono marginAt_9669 (by decide +kernel)
open private BoxTrial.VBox9672.whole_ok BoxTrial.VBox9672.node_checks BoxTrial.VBox9672.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9672
/-- archive line 9672: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9672 : BoxMarginAt BoxTrial.VBox9672.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9672.whole_ok BoxTrial.VBox9672.node_checks (by decide +kernel)
theorem marginK_9672 : BoxMarginAt BoxTrial.VBox9672.target (floorOfK 4000 9672 BoxTrial.VBox9672.target) :=
  boxMarginAt_mono marginAt_9672 (by decide +kernel)
open private BoxTrial.VBox9674.whole_ok BoxTrial.VBox9674.node_checks BoxTrial.VBox9674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9674
/-- archive line 9674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9674 : BoxMarginAt BoxTrial.VBox9674.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9674.whole_ok BoxTrial.VBox9674.node_checks (by decide +kernel)
theorem marginK_9674 : BoxMarginAt BoxTrial.VBox9674.target (floorOfK 4000 9674 BoxTrial.VBox9674.target) :=
  boxMarginAt_mono marginAt_9674 (by decide +kernel)
open private BoxTrial.VBox9675.whole_ok BoxTrial.VBox9675.node_checks BoxTrial.VBox9675.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9675
/-- archive line 9675: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9675 : BoxMarginAt BoxTrial.VBox9675.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9675.whole_ok BoxTrial.VBox9675.node_checks (by decide +kernel)
theorem marginK_9675 : BoxMarginAt BoxTrial.VBox9675.target (floorOfK 4000 9675 BoxTrial.VBox9675.target) :=
  boxMarginAt_mono marginAt_9675 (by decide +kernel)
open private BoxTrial.VBox9678.whole_ok BoxTrial.VBox9678.node_checks BoxTrial.VBox9678.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9678
/-- archive line 9678: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9678 : BoxMarginAt BoxTrial.VBox9678.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9678.whole_ok BoxTrial.VBox9678.node_checks (by decide +kernel)
theorem marginK_9678 : BoxMarginAt BoxTrial.VBox9678.target (floorOfK 4000 9678 BoxTrial.VBox9678.target) :=
  boxMarginAt_mono marginAt_9678 (by decide +kernel)
open private BoxTrial.VBox9679.whole_ok BoxTrial.VBox9679.node_checks BoxTrial.VBox9679.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9679
/-- archive line 9679: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9679 : BoxMarginAt BoxTrial.VBox9679.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9679.whole_ok BoxTrial.VBox9679.node_checks (by decide +kernel)
theorem marginK_9679 : BoxMarginAt BoxTrial.VBox9679.target (floorOfK 4000 9679 BoxTrial.VBox9679.target) :=
  boxMarginAt_mono marginAt_9679 (by decide +kernel)
open private BoxTrial.VBox9681.whole_ok BoxTrial.VBox9681.node_checks BoxTrial.VBox9681.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9681
/-- archive line 9681: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9681 : BoxMarginAt BoxTrial.VBox9681.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9681.whole_ok BoxTrial.VBox9681.node_checks (by decide +kernel)
theorem marginK_9681 : BoxMarginAt BoxTrial.VBox9681.target (floorOfK 4000 9681 BoxTrial.VBox9681.target) :=
  boxMarginAt_mono marginAt_9681 (by decide +kernel)
open private BoxTrial.VBox9682.whole_ok BoxTrial.VBox9682.node_checks BoxTrial.VBox9682.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9682
/-- archive line 9682: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9682 : BoxMarginAt BoxTrial.VBox9682.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9682.whole_ok BoxTrial.VBox9682.node_checks (by decide +kernel)
theorem marginK_9682 : BoxMarginAt BoxTrial.VBox9682.target (floorOfK 4000 9682 BoxTrial.VBox9682.target) :=
  boxMarginAt_mono marginAt_9682 (by decide +kernel)
open private BoxTrial.VBox9687.whole_ok BoxTrial.VBox9687.node_checks BoxTrial.VBox9687.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9687
/-- archive line 9687: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9687 : BoxMarginAt BoxTrial.VBox9687.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9687.whole_ok BoxTrial.VBox9687.node_checks (by decide +kernel)
theorem marginK_9687 : BoxMarginAt BoxTrial.VBox9687.target (floorOfK 4000 9687 BoxTrial.VBox9687.target) :=
  boxMarginAt_mono marginAt_9687 (by decide +kernel)
open private BoxTrial.VBox9688.whole_ok BoxTrial.VBox9688.node_checks BoxTrial.VBox9688.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9688
/-- archive line 9688: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9688 : BoxMarginAt BoxTrial.VBox9688.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9688.whole_ok BoxTrial.VBox9688.node_checks (by decide +kernel)
theorem marginK_9688 : BoxMarginAt BoxTrial.VBox9688.target (floorOfK 4000 9688 BoxTrial.VBox9688.target) :=
  boxMarginAt_mono marginAt_9688 (by decide +kernel)
open private BoxTrial.VBox9690.whole_ok BoxTrial.VBox9690.node_checks BoxTrial.VBox9690.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9690
/-- archive line 9690: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9690 : BoxMarginAt BoxTrial.VBox9690.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9690.whole_ok BoxTrial.VBox9690.node_checks (by decide +kernel)
theorem marginK_9690 : BoxMarginAt BoxTrial.VBox9690.target (floorOfK 4000 9690 BoxTrial.VBox9690.target) :=
  boxMarginAt_mono marginAt_9690 (by decide +kernel)
open private BoxTrial.VBox9691.whole_ok BoxTrial.VBox9691.node_checks BoxTrial.VBox9691.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9691
/-- archive line 9691: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9691 : BoxMarginAt BoxTrial.VBox9691.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9691.whole_ok BoxTrial.VBox9691.node_checks (by decide +kernel)
theorem marginK_9691 : BoxMarginAt BoxTrial.VBox9691.target (floorOfK 4000 9691 BoxTrial.VBox9691.target) :=
  boxMarginAt_mono marginAt_9691 (by decide +kernel)
end BoxTrial.VAt_c069
