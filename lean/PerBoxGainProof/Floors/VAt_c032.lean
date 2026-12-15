import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4527
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4530
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4531
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4533
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4534
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4538
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4540
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4541
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4544
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4546
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4547
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4551
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4553
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4554
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4558
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4559
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4561
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4572
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4575
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4586
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4587
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4593
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4594
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4607
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4608
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4610
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4611
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4614
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4616
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4617
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4619
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4621
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4622
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4627
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4628
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4630
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4631
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4634
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4635
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4637
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4638
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4642
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4643
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4645
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4646
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4649
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4650
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4652
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4653
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4658
namespace BoxTrial.VAt_c032
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox4527.whole_ok BoxTrial.VBox4527.node_checks BoxTrial.VBox4527.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4527
/-- archive line 4527: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4527 : BoxMarginAt BoxTrial.VBox4527.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4527.whole_ok BoxTrial.VBox4527.node_checks (by decide +kernel)
theorem marginK_4527 : BoxMarginAt BoxTrial.VBox4527.target (floorOfK 4000 4527 BoxTrial.VBox4527.target) :=
  boxMarginAt_mono marginAt_4527 (by decide +kernel)
open private BoxTrial.VBox4530.whole_ok BoxTrial.VBox4530.node_checks BoxTrial.VBox4530.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4530
/-- archive line 4530: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4530 : BoxMarginAt BoxTrial.VBox4530.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4530.whole_ok BoxTrial.VBox4530.node_checks (by decide +kernel)
theorem marginK_4530 : BoxMarginAt BoxTrial.VBox4530.target (floorOfK 4000 4530 BoxTrial.VBox4530.target) :=
  boxMarginAt_mono marginAt_4530 (by decide +kernel)
open private BoxTrial.VBox4531.whole_ok BoxTrial.VBox4531.node_checks BoxTrial.VBox4531.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4531
/-- archive line 4531: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4531 : BoxMarginAt BoxTrial.VBox4531.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4531.whole_ok BoxTrial.VBox4531.node_checks (by decide +kernel)
theorem marginK_4531 : BoxMarginAt BoxTrial.VBox4531.target (floorOfK 4000 4531 BoxTrial.VBox4531.target) :=
  boxMarginAt_mono marginAt_4531 (by decide +kernel)
open private BoxTrial.VBox4533.whole_ok BoxTrial.VBox4533.node_checks BoxTrial.VBox4533.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4533
/-- archive line 4533: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4533 : BoxMarginAt BoxTrial.VBox4533.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4533.whole_ok BoxTrial.VBox4533.node_checks (by decide +kernel)
theorem marginK_4533 : BoxMarginAt BoxTrial.VBox4533.target (floorOfK 4000 4533 BoxTrial.VBox4533.target) :=
  boxMarginAt_mono marginAt_4533 (by decide +kernel)
open private BoxTrial.VBox4534.whole_ok BoxTrial.VBox4534.node_checks BoxTrial.VBox4534.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4534
/-- archive line 4534: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4534 : BoxMarginAt BoxTrial.VBox4534.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4534.whole_ok BoxTrial.VBox4534.node_checks (by decide +kernel)
theorem marginK_4534 : BoxMarginAt BoxTrial.VBox4534.target (floorOfK 4000 4534 BoxTrial.VBox4534.target) :=
  boxMarginAt_mono marginAt_4534 (by decide +kernel)
open private BoxTrial.VBox4538.whole_ok BoxTrial.VBox4538.node_checks BoxTrial.VBox4538.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4538
/-- archive line 4538: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4538 : BoxMarginAt BoxTrial.VBox4538.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4538.whole_ok BoxTrial.VBox4538.node_checks (by decide +kernel)
theorem marginK_4538 : BoxMarginAt BoxTrial.VBox4538.target (floorOfK 4000 4538 BoxTrial.VBox4538.target) :=
  boxMarginAt_mono marginAt_4538 (by decide +kernel)
open private BoxTrial.VBox4540.whole_ok BoxTrial.VBox4540.node_checks BoxTrial.VBox4540.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4540
/-- archive line 4540: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4540 : BoxMarginAt BoxTrial.VBox4540.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4540.whole_ok BoxTrial.VBox4540.node_checks (by decide +kernel)
theorem marginK_4540 : BoxMarginAt BoxTrial.VBox4540.target (floorOfK 4000 4540 BoxTrial.VBox4540.target) :=
  boxMarginAt_mono marginAt_4540 (by decide +kernel)
open private BoxTrial.VBox4541.whole_ok BoxTrial.VBox4541.node_checks BoxTrial.VBox4541.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4541
/-- archive line 4541: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4541 : BoxMarginAt BoxTrial.VBox4541.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4541.whole_ok BoxTrial.VBox4541.node_checks (by decide +kernel)
theorem marginK_4541 : BoxMarginAt BoxTrial.VBox4541.target (floorOfK 4000 4541 BoxTrial.VBox4541.target) :=
  boxMarginAt_mono marginAt_4541 (by decide +kernel)
open private BoxTrial.VBox4544.whole_ok BoxTrial.VBox4544.node_checks BoxTrial.VBox4544.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4544
/-- archive line 4544: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4544 : BoxMarginAt BoxTrial.VBox4544.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4544.whole_ok BoxTrial.VBox4544.node_checks (by decide +kernel)
theorem marginK_4544 : BoxMarginAt BoxTrial.VBox4544.target (floorOfK 4000 4544 BoxTrial.VBox4544.target) :=
  boxMarginAt_mono marginAt_4544 (by decide +kernel)
open private BoxTrial.VBox4546.whole_ok BoxTrial.VBox4546.node_checks BoxTrial.VBox4546.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4546
/-- archive line 4546: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4546 : BoxMarginAt BoxTrial.VBox4546.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox4546.whole_ok BoxTrial.VBox4546.node_checks (by decide +kernel)
theorem marginK_4546 : BoxMarginAt BoxTrial.VBox4546.target (floorOfK 4000 4546 BoxTrial.VBox4546.target) :=
  boxMarginAt_mono marginAt_4546 (by decide +kernel)
open private BoxTrial.VBox4547.whole_ok BoxTrial.VBox4547.node_checks BoxTrial.VBox4547.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4547
/-- archive line 4547: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4547 : BoxMarginAt BoxTrial.VBox4547.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4547.whole_ok BoxTrial.VBox4547.node_checks (by decide +kernel)
theorem marginK_4547 : BoxMarginAt BoxTrial.VBox4547.target (floorOfK 4000 4547 BoxTrial.VBox4547.target) :=
  boxMarginAt_mono marginAt_4547 (by decide +kernel)
open private BoxTrial.VBox4551.whole_ok BoxTrial.VBox4551.node_checks BoxTrial.VBox4551.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4551
/-- archive line 4551: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4551 : BoxMarginAt BoxTrial.VBox4551.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4551.whole_ok BoxTrial.VBox4551.node_checks (by decide +kernel)
theorem marginK_4551 : BoxMarginAt BoxTrial.VBox4551.target (floorOfK 4000 4551 BoxTrial.VBox4551.target) :=
  boxMarginAt_mono marginAt_4551 (by decide +kernel)
open private BoxTrial.VBox4553.whole_ok BoxTrial.VBox4553.node_checks BoxTrial.VBox4553.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4553
/-- archive line 4553: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4553 : BoxMarginAt BoxTrial.VBox4553.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4553.whole_ok BoxTrial.VBox4553.node_checks (by decide +kernel)
theorem marginK_4553 : BoxMarginAt BoxTrial.VBox4553.target (floorOfK 4000 4553 BoxTrial.VBox4553.target) :=
  boxMarginAt_mono marginAt_4553 (by decide +kernel)
open private BoxTrial.VBox4554.whole_ok BoxTrial.VBox4554.node_checks BoxTrial.VBox4554.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4554
/-- archive line 4554: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4554 : BoxMarginAt BoxTrial.VBox4554.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4554.whole_ok BoxTrial.VBox4554.node_checks (by decide +kernel)
theorem marginK_4554 : BoxMarginAt BoxTrial.VBox4554.target (floorOfK 4000 4554 BoxTrial.VBox4554.target) :=
  boxMarginAt_mono marginAt_4554 (by decide +kernel)
open private BoxTrial.VBox4558.whole_ok BoxTrial.VBox4558.node_checks BoxTrial.VBox4558.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4558
/-- archive line 4558: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4558 : BoxMarginAt BoxTrial.VBox4558.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4558.whole_ok BoxTrial.VBox4558.node_checks (by decide +kernel)
theorem marginK_4558 : BoxMarginAt BoxTrial.VBox4558.target (floorOfK 4000 4558 BoxTrial.VBox4558.target) :=
  boxMarginAt_mono marginAt_4558 (by decide +kernel)
open private BoxTrial.VBox4559.whole_ok BoxTrial.VBox4559.node_checks BoxTrial.VBox4559.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4559
/-- archive line 4559: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4559 : BoxMarginAt BoxTrial.VBox4559.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4559.whole_ok BoxTrial.VBox4559.node_checks (by decide +kernel)
theorem marginK_4559 : BoxMarginAt BoxTrial.VBox4559.target (floorOfK 4000 4559 BoxTrial.VBox4559.target) :=
  boxMarginAt_mono marginAt_4559 (by decide +kernel)
open private BoxTrial.VBox4561.whole_ok BoxTrial.VBox4561.node_checks BoxTrial.VBox4561.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4561
/-- archive line 4561: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4561 : BoxMarginAt BoxTrial.VBox4561.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4561.whole_ok BoxTrial.VBox4561.node_checks (by decide +kernel)
theorem marginK_4561 : BoxMarginAt BoxTrial.VBox4561.target (floorOfK 4000 4561 BoxTrial.VBox4561.target) :=
  boxMarginAt_mono marginAt_4561 (by decide +kernel)
open private BoxTrial.VBox4572.whole_ok BoxTrial.VBox4572.node_checks BoxTrial.VBox4572.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4572
/-- archive line 4572: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4572 : BoxMarginAt BoxTrial.VBox4572.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4572.whole_ok BoxTrial.VBox4572.node_checks (by decide +kernel)
theorem marginK_4572 : BoxMarginAt BoxTrial.VBox4572.target (floorOfK 4000 4572 BoxTrial.VBox4572.target) :=
  boxMarginAt_mono marginAt_4572 (by decide +kernel)
open private BoxTrial.VBox4575.whole_ok BoxTrial.VBox4575.node_checks BoxTrial.VBox4575.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4575
/-- archive line 4575: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4575 : BoxMarginAt BoxTrial.VBox4575.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4575.whole_ok BoxTrial.VBox4575.node_checks (by decide +kernel)
theorem marginK_4575 : BoxMarginAt BoxTrial.VBox4575.target (floorOfK 4000 4575 BoxTrial.VBox4575.target) :=
  boxMarginAt_mono marginAt_4575 (by decide +kernel)
open private BoxTrial.VBox4586.whole_ok BoxTrial.VBox4586.node_checks BoxTrial.VBox4586.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4586
/-- archive line 4586: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4586 : BoxMarginAt BoxTrial.VBox4586.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4586.whole_ok BoxTrial.VBox4586.node_checks (by decide +kernel)
theorem marginK_4586 : BoxMarginAt BoxTrial.VBox4586.target (floorOfK 4000 4586 BoxTrial.VBox4586.target) :=
  boxMarginAt_mono marginAt_4586 (by decide +kernel)
open private BoxTrial.VBox4587.whole_ok BoxTrial.VBox4587.node_checks BoxTrial.VBox4587.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4587
/-- archive line 4587: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4587 : BoxMarginAt BoxTrial.VBox4587.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4587.whole_ok BoxTrial.VBox4587.node_checks (by decide +kernel)
theorem marginK_4587 : BoxMarginAt BoxTrial.VBox4587.target (floorOfK 4000 4587 BoxTrial.VBox4587.target) :=
  boxMarginAt_mono marginAt_4587 (by decide +kernel)
open private BoxTrial.VBox4593.whole_ok BoxTrial.VBox4593.node_checks BoxTrial.VBox4593.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4593
/-- archive line 4593: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4593 : BoxMarginAt BoxTrial.VBox4593.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4593.whole_ok BoxTrial.VBox4593.node_checks (by decide +kernel)
theorem marginK_4593 : BoxMarginAt BoxTrial.VBox4593.target (floorOfK 4000 4593 BoxTrial.VBox4593.target) :=
  boxMarginAt_mono marginAt_4593 (by decide +kernel)
open private BoxTrial.VBox4594.whole_ok BoxTrial.VBox4594.node_checks BoxTrial.VBox4594.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4594
/-- archive line 4594: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4594 : BoxMarginAt BoxTrial.VBox4594.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4594.whole_ok BoxTrial.VBox4594.node_checks (by decide +kernel)
theorem marginK_4594 : BoxMarginAt BoxTrial.VBox4594.target (floorOfK 4000 4594 BoxTrial.VBox4594.target) :=
  boxMarginAt_mono marginAt_4594 (by decide +kernel)
open private BoxTrial.VBox4607.whole_ok BoxTrial.VBox4607.node_checks BoxTrial.VBox4607.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4607
/-- archive line 4607: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4607 : BoxMarginAt BoxTrial.VBox4607.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4607.whole_ok BoxTrial.VBox4607.node_checks (by decide +kernel)
theorem marginK_4607 : BoxMarginAt BoxTrial.VBox4607.target (floorOfK 4000 4607 BoxTrial.VBox4607.target) :=
  boxMarginAt_mono marginAt_4607 (by decide +kernel)
open private BoxTrial.VBox4608.whole_ok BoxTrial.VBox4608.node_checks BoxTrial.VBox4608.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4608
/-- archive line 4608: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4608 : BoxMarginAt BoxTrial.VBox4608.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4608.whole_ok BoxTrial.VBox4608.node_checks (by decide +kernel)
theorem marginK_4608 : BoxMarginAt BoxTrial.VBox4608.target (floorOfK 4000 4608 BoxTrial.VBox4608.target) :=
  boxMarginAt_mono marginAt_4608 (by decide +kernel)
open private BoxTrial.VBox4610.whole_ok BoxTrial.VBox4610.node_checks BoxTrial.VBox4610.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4610
/-- archive line 4610: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4610 : BoxMarginAt BoxTrial.VBox4610.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4610.whole_ok BoxTrial.VBox4610.node_checks (by decide +kernel)
theorem marginK_4610 : BoxMarginAt BoxTrial.VBox4610.target (floorOfK 4000 4610 BoxTrial.VBox4610.target) :=
  boxMarginAt_mono marginAt_4610 (by decide +kernel)
open private BoxTrial.VBox4611.whole_ok BoxTrial.VBox4611.node_checks BoxTrial.VBox4611.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4611
/-- archive line 4611: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4611 : BoxMarginAt BoxTrial.VBox4611.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4611.whole_ok BoxTrial.VBox4611.node_checks (by decide +kernel)
theorem marginK_4611 : BoxMarginAt BoxTrial.VBox4611.target (floorOfK 4000 4611 BoxTrial.VBox4611.target) :=
  boxMarginAt_mono marginAt_4611 (by decide +kernel)
open private BoxTrial.VBox4614.whole_ok BoxTrial.VBox4614.node_checks BoxTrial.VBox4614.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4614
/-- archive line 4614: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4614 : BoxMarginAt BoxTrial.VBox4614.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4614.whole_ok BoxTrial.VBox4614.node_checks (by decide +kernel)
theorem marginK_4614 : BoxMarginAt BoxTrial.VBox4614.target (floorOfK 4000 4614 BoxTrial.VBox4614.target) :=
  boxMarginAt_mono marginAt_4614 (by decide +kernel)
open private BoxTrial.VBox4616.whole_ok BoxTrial.VBox4616.node_checks BoxTrial.VBox4616.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4616
/-- archive line 4616: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4616 : BoxMarginAt BoxTrial.VBox4616.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4616.whole_ok BoxTrial.VBox4616.node_checks (by decide +kernel)
theorem marginK_4616 : BoxMarginAt BoxTrial.VBox4616.target (floorOfK 4000 4616 BoxTrial.VBox4616.target) :=
  boxMarginAt_mono marginAt_4616 (by decide +kernel)
open private BoxTrial.VBox4617.whole_ok BoxTrial.VBox4617.node_checks BoxTrial.VBox4617.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4617
/-- archive line 4617: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4617 : BoxMarginAt BoxTrial.VBox4617.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4617.whole_ok BoxTrial.VBox4617.node_checks (by decide +kernel)
theorem marginK_4617 : BoxMarginAt BoxTrial.VBox4617.target (floorOfK 4000 4617 BoxTrial.VBox4617.target) :=
  boxMarginAt_mono marginAt_4617 (by decide +kernel)
open private BoxTrial.VBox4619.whole_ok BoxTrial.VBox4619.node_checks BoxTrial.VBox4619.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4619
/-- archive line 4619: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4619 : BoxMarginAt BoxTrial.VBox4619.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4619.whole_ok BoxTrial.VBox4619.node_checks (by decide +kernel)
theorem marginK_4619 : BoxMarginAt BoxTrial.VBox4619.target (floorOfK 4000 4619 BoxTrial.VBox4619.target) :=
  boxMarginAt_mono marginAt_4619 (by decide +kernel)
open private BoxTrial.VBox4621.whole_ok BoxTrial.VBox4621.node_checks BoxTrial.VBox4621.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4621
/-- archive line 4621: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4621 : BoxMarginAt BoxTrial.VBox4621.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4621.whole_ok BoxTrial.VBox4621.node_checks (by decide +kernel)
theorem marginK_4621 : BoxMarginAt BoxTrial.VBox4621.target (floorOfK 4000 4621 BoxTrial.VBox4621.target) :=
  boxMarginAt_mono marginAt_4621 (by decide +kernel)
open private BoxTrial.VBox4622.whole_ok BoxTrial.VBox4622.node_checks BoxTrial.VBox4622.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4622
/-- archive line 4622: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4622 : BoxMarginAt BoxTrial.VBox4622.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4622.whole_ok BoxTrial.VBox4622.node_checks (by decide +kernel)
theorem marginK_4622 : BoxMarginAt BoxTrial.VBox4622.target (floorOfK 4000 4622 BoxTrial.VBox4622.target) :=
  boxMarginAt_mono marginAt_4622 (by decide +kernel)
open private BoxTrial.VBox4627.whole_ok BoxTrial.VBox4627.node_checks BoxTrial.VBox4627.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4627
/-- archive line 4627: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4627 : BoxMarginAt BoxTrial.VBox4627.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4627.whole_ok BoxTrial.VBox4627.node_checks (by decide +kernel)
theorem marginK_4627 : BoxMarginAt BoxTrial.VBox4627.target (floorOfK 4000 4627 BoxTrial.VBox4627.target) :=
  boxMarginAt_mono marginAt_4627 (by decide +kernel)
open private BoxTrial.VBox4628.whole_ok BoxTrial.VBox4628.node_checks BoxTrial.VBox4628.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4628
/-- archive line 4628: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4628 : BoxMarginAt BoxTrial.VBox4628.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4628.whole_ok BoxTrial.VBox4628.node_checks (by decide +kernel)
theorem marginK_4628 : BoxMarginAt BoxTrial.VBox4628.target (floorOfK 4000 4628 BoxTrial.VBox4628.target) :=
  boxMarginAt_mono marginAt_4628 (by decide +kernel)
open private BoxTrial.VBox4630.whole_ok BoxTrial.VBox4630.node_checks BoxTrial.VBox4630.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4630
/-- archive line 4630: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4630 : BoxMarginAt BoxTrial.VBox4630.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4630.whole_ok BoxTrial.VBox4630.node_checks (by decide +kernel)
theorem marginK_4630 : BoxMarginAt BoxTrial.VBox4630.target (floorOfK 4000 4630 BoxTrial.VBox4630.target) :=
  boxMarginAt_mono marginAt_4630 (by decide +kernel)
open private BoxTrial.VBox4631.whole_ok BoxTrial.VBox4631.node_checks BoxTrial.VBox4631.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4631
/-- archive line 4631: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4631 : BoxMarginAt BoxTrial.VBox4631.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4631.whole_ok BoxTrial.VBox4631.node_checks (by decide +kernel)
theorem marginK_4631 : BoxMarginAt BoxTrial.VBox4631.target (floorOfK 4000 4631 BoxTrial.VBox4631.target) :=
  boxMarginAt_mono marginAt_4631 (by decide +kernel)
open private BoxTrial.VBox4634.whole_ok BoxTrial.VBox4634.node_checks BoxTrial.VBox4634.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4634
/-- archive line 4634: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4634 : BoxMarginAt BoxTrial.VBox4634.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4634.whole_ok BoxTrial.VBox4634.node_checks (by decide +kernel)
theorem marginK_4634 : BoxMarginAt BoxTrial.VBox4634.target (floorOfK 4000 4634 BoxTrial.VBox4634.target) :=
  boxMarginAt_mono marginAt_4634 (by decide +kernel)
open private BoxTrial.VBox4635.whole_ok BoxTrial.VBox4635.node_checks BoxTrial.VBox4635.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4635
/-- archive line 4635: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4635 : BoxMarginAt BoxTrial.VBox4635.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4635.whole_ok BoxTrial.VBox4635.node_checks (by decide +kernel)
theorem marginK_4635 : BoxMarginAt BoxTrial.VBox4635.target (floorOfK 4000 4635 BoxTrial.VBox4635.target) :=
  boxMarginAt_mono marginAt_4635 (by decide +kernel)
open private BoxTrial.VBox4637.whole_ok BoxTrial.VBox4637.node_checks BoxTrial.VBox4637.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4637
/-- archive line 4637: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4637 : BoxMarginAt BoxTrial.VBox4637.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4637.whole_ok BoxTrial.VBox4637.node_checks (by decide +kernel)
theorem marginK_4637 : BoxMarginAt BoxTrial.VBox4637.target (floorOfK 4000 4637 BoxTrial.VBox4637.target) :=
  boxMarginAt_mono marginAt_4637 (by decide +kernel)
open private BoxTrial.VBox4638.whole_ok BoxTrial.VBox4638.node_checks BoxTrial.VBox4638.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4638
/-- archive line 4638: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4638 : BoxMarginAt BoxTrial.VBox4638.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4638.whole_ok BoxTrial.VBox4638.node_checks (by decide +kernel)
theorem marginK_4638 : BoxMarginAt BoxTrial.VBox4638.target (floorOfK 4000 4638 BoxTrial.VBox4638.target) :=
  boxMarginAt_mono marginAt_4638 (by decide +kernel)
open private BoxTrial.VBox4642.whole_ok BoxTrial.VBox4642.node_checks BoxTrial.VBox4642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4642
/-- archive line 4642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4642 : BoxMarginAt BoxTrial.VBox4642.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4642.whole_ok BoxTrial.VBox4642.node_checks (by decide +kernel)
theorem marginK_4642 : BoxMarginAt BoxTrial.VBox4642.target (floorOfK 4000 4642 BoxTrial.VBox4642.target) :=
  boxMarginAt_mono marginAt_4642 (by decide +kernel)
open private BoxTrial.VBox4643.whole_ok BoxTrial.VBox4643.node_checks BoxTrial.VBox4643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4643
/-- archive line 4643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4643 : BoxMarginAt BoxTrial.VBox4643.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4643.whole_ok BoxTrial.VBox4643.node_checks (by decide +kernel)
theorem marginK_4643 : BoxMarginAt BoxTrial.VBox4643.target (floorOfK 4000 4643 BoxTrial.VBox4643.target) :=
  boxMarginAt_mono marginAt_4643 (by decide +kernel)
open private BoxTrial.VBox4645.whole_ok BoxTrial.VBox4645.node_checks BoxTrial.VBox4645.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4645
/-- archive line 4645: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4645 : BoxMarginAt BoxTrial.VBox4645.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox4645.whole_ok BoxTrial.VBox4645.node_checks (by decide +kernel)
theorem marginK_4645 : BoxMarginAt BoxTrial.VBox4645.target (floorOfK 4000 4645 BoxTrial.VBox4645.target) :=
  boxMarginAt_mono marginAt_4645 (by decide +kernel)
open private BoxTrial.VBox4646.whole_ok BoxTrial.VBox4646.node_checks BoxTrial.VBox4646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4646
/-- archive line 4646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4646 : BoxMarginAt BoxTrial.VBox4646.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4646.whole_ok BoxTrial.VBox4646.node_checks (by decide +kernel)
theorem marginK_4646 : BoxMarginAt BoxTrial.VBox4646.target (floorOfK 4000 4646 BoxTrial.VBox4646.target) :=
  boxMarginAt_mono marginAt_4646 (by decide +kernel)
open private BoxTrial.VBox4649.whole_ok BoxTrial.VBox4649.node_checks BoxTrial.VBox4649.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4649
/-- archive line 4649: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4649 : BoxMarginAt BoxTrial.VBox4649.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4649.whole_ok BoxTrial.VBox4649.node_checks (by decide +kernel)
theorem marginK_4649 : BoxMarginAt BoxTrial.VBox4649.target (floorOfK 4000 4649 BoxTrial.VBox4649.target) :=
  boxMarginAt_mono marginAt_4649 (by decide +kernel)
open private BoxTrial.VBox4650.whole_ok BoxTrial.VBox4650.node_checks BoxTrial.VBox4650.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4650
/-- archive line 4650: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4650 : BoxMarginAt BoxTrial.VBox4650.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4650.whole_ok BoxTrial.VBox4650.node_checks (by decide +kernel)
theorem marginK_4650 : BoxMarginAt BoxTrial.VBox4650.target (floorOfK 4000 4650 BoxTrial.VBox4650.target) :=
  boxMarginAt_mono marginAt_4650 (by decide +kernel)
open private BoxTrial.VBox4652.whole_ok BoxTrial.VBox4652.node_checks BoxTrial.VBox4652.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4652
/-- archive line 4652: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4652 : BoxMarginAt BoxTrial.VBox4652.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4652.whole_ok BoxTrial.VBox4652.node_checks (by decide +kernel)
theorem marginK_4652 : BoxMarginAt BoxTrial.VBox4652.target (floorOfK 4000 4652 BoxTrial.VBox4652.target) :=
  boxMarginAt_mono marginAt_4652 (by decide +kernel)
open private BoxTrial.VBox4653.whole_ok BoxTrial.VBox4653.node_checks BoxTrial.VBox4653.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4653
/-- archive line 4653: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4653 : BoxMarginAt BoxTrial.VBox4653.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4653.whole_ok BoxTrial.VBox4653.node_checks (by decide +kernel)
theorem marginK_4653 : BoxMarginAt BoxTrial.VBox4653.target (floorOfK 4000 4653 BoxTrial.VBox4653.target) :=
  boxMarginAt_mono marginAt_4653 (by decide +kernel)
open private BoxTrial.VBox4658.whole_ok BoxTrial.VBox4658.node_checks BoxTrial.VBox4658.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4658
/-- archive line 4658: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4658 : BoxMarginAt BoxTrial.VBox4658.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4658.whole_ok BoxTrial.VBox4658.node_checks (by decide +kernel)
theorem marginK_4658 : BoxMarginAt BoxTrial.VBox4658.target (floorOfK 4000 4658 BoxTrial.VBox4658.target) :=
  boxMarginAt_mono marginAt_4658 (by decide +kernel)
end BoxTrial.VAt_c032
