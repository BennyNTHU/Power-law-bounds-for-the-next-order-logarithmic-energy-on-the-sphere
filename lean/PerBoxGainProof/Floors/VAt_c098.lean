import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14596
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14597
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14600
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14601
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14603
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14604
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14609
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14610
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14612
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14613
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14616
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14617
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14619
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14620
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14624
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14625
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14627
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14631
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14638
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14640
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14641
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14643
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14644
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14648
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14649
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14651
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14655
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14656
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14658
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14664
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14665
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14667
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14671
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14672
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14674
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14686
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14687
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14801
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14802
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14808
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14813
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16139
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16140
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16143
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16147
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16148
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16150
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16151
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16154
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16156
namespace BoxTrial.VAt_c098
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox14596.whole_ok BoxTrial.VBox14596.node_checks BoxTrial.VBox14596.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14596
/-- archive line 14596: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14596 : BoxMarginAt BoxTrial.VBox14596.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14596.whole_ok BoxTrial.VBox14596.node_checks (by decide +kernel)
theorem marginK_14596 : BoxMarginAt BoxTrial.VBox14596.target (floorOfK 4000 14596 BoxTrial.VBox14596.target) :=
  boxMarginAt_mono marginAt_14596 (by decide +kernel)
open private BoxTrial.VBox14597.whole_ok BoxTrial.VBox14597.node_checks BoxTrial.VBox14597.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14597
/-- archive line 14597: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14597 : BoxMarginAt BoxTrial.VBox14597.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14597.whole_ok BoxTrial.VBox14597.node_checks (by decide +kernel)
theorem marginK_14597 : BoxMarginAt BoxTrial.VBox14597.target (floorOfK 4000 14597 BoxTrial.VBox14597.target) :=
  boxMarginAt_mono marginAt_14597 (by decide +kernel)
open private BoxTrial.VBox14600.whole_ok BoxTrial.VBox14600.node_checks BoxTrial.VBox14600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14600
/-- archive line 14600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14600 : BoxMarginAt BoxTrial.VBox14600.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14600.whole_ok BoxTrial.VBox14600.node_checks (by decide +kernel)
theorem marginK_14600 : BoxMarginAt BoxTrial.VBox14600.target (floorOfK 4000 14600 BoxTrial.VBox14600.target) :=
  boxMarginAt_mono marginAt_14600 (by decide +kernel)
open private BoxTrial.VBox14601.whole_ok BoxTrial.VBox14601.node_checks BoxTrial.VBox14601.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14601
/-- archive line 14601: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14601 : BoxMarginAt BoxTrial.VBox14601.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14601.whole_ok BoxTrial.VBox14601.node_checks (by decide +kernel)
theorem marginK_14601 : BoxMarginAt BoxTrial.VBox14601.target (floorOfK 4000 14601 BoxTrial.VBox14601.target) :=
  boxMarginAt_mono marginAt_14601 (by decide +kernel)
open private BoxTrial.VBox14603.whole_ok BoxTrial.VBox14603.node_checks BoxTrial.VBox14603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14603
/-- archive line 14603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14603 : BoxMarginAt BoxTrial.VBox14603.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14603.whole_ok BoxTrial.VBox14603.node_checks (by decide +kernel)
theorem marginK_14603 : BoxMarginAt BoxTrial.VBox14603.target (floorOfK 4000 14603 BoxTrial.VBox14603.target) :=
  boxMarginAt_mono marginAt_14603 (by decide +kernel)
open private BoxTrial.VBox14604.whole_ok BoxTrial.VBox14604.node_checks BoxTrial.VBox14604.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14604
/-- archive line 14604: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14604 : BoxMarginAt BoxTrial.VBox14604.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14604.whole_ok BoxTrial.VBox14604.node_checks (by decide +kernel)
theorem marginK_14604 : BoxMarginAt BoxTrial.VBox14604.target (floorOfK 4000 14604 BoxTrial.VBox14604.target) :=
  boxMarginAt_mono marginAt_14604 (by decide +kernel)
open private BoxTrial.VBox14609.whole_ok BoxTrial.VBox14609.node_checks BoxTrial.VBox14609.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14609
/-- archive line 14609: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14609 : BoxMarginAt BoxTrial.VBox14609.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14609.whole_ok BoxTrial.VBox14609.node_checks (by decide +kernel)
theorem marginK_14609 : BoxMarginAt BoxTrial.VBox14609.target (floorOfK 4000 14609 BoxTrial.VBox14609.target) :=
  boxMarginAt_mono marginAt_14609 (by decide +kernel)
open private BoxTrial.VBox14610.whole_ok BoxTrial.VBox14610.node_checks BoxTrial.VBox14610.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14610
/-- archive line 14610: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14610 : BoxMarginAt BoxTrial.VBox14610.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14610.whole_ok BoxTrial.VBox14610.node_checks (by decide +kernel)
theorem marginK_14610 : BoxMarginAt BoxTrial.VBox14610.target (floorOfK 4000 14610 BoxTrial.VBox14610.target) :=
  boxMarginAt_mono marginAt_14610 (by decide +kernel)
open private BoxTrial.VBox14612.whole_ok BoxTrial.VBox14612.node_checks BoxTrial.VBox14612.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14612
/-- archive line 14612: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14612 : BoxMarginAt BoxTrial.VBox14612.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14612.whole_ok BoxTrial.VBox14612.node_checks (by decide +kernel)
theorem marginK_14612 : BoxMarginAt BoxTrial.VBox14612.target (floorOfK 4000 14612 BoxTrial.VBox14612.target) :=
  boxMarginAt_mono marginAt_14612 (by decide +kernel)
open private BoxTrial.VBox14613.whole_ok BoxTrial.VBox14613.node_checks BoxTrial.VBox14613.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14613
/-- archive line 14613: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14613 : BoxMarginAt BoxTrial.VBox14613.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14613.whole_ok BoxTrial.VBox14613.node_checks (by decide +kernel)
theorem marginK_14613 : BoxMarginAt BoxTrial.VBox14613.target (floorOfK 4000 14613 BoxTrial.VBox14613.target) :=
  boxMarginAt_mono marginAt_14613 (by decide +kernel)
open private BoxTrial.VBox14616.whole_ok BoxTrial.VBox14616.node_checks BoxTrial.VBox14616.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14616
/-- archive line 14616: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14616 : BoxMarginAt BoxTrial.VBox14616.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14616.whole_ok BoxTrial.VBox14616.node_checks (by decide +kernel)
theorem marginK_14616 : BoxMarginAt BoxTrial.VBox14616.target (floorOfK 4000 14616 BoxTrial.VBox14616.target) :=
  boxMarginAt_mono marginAt_14616 (by decide +kernel)
open private BoxTrial.VBox14617.whole_ok BoxTrial.VBox14617.node_checks BoxTrial.VBox14617.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14617
/-- archive line 14617: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14617 : BoxMarginAt BoxTrial.VBox14617.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14617.whole_ok BoxTrial.VBox14617.node_checks (by decide +kernel)
theorem marginK_14617 : BoxMarginAt BoxTrial.VBox14617.target (floorOfK 4000 14617 BoxTrial.VBox14617.target) :=
  boxMarginAt_mono marginAt_14617 (by decide +kernel)
open private BoxTrial.VBox14619.whole_ok BoxTrial.VBox14619.node_checks BoxTrial.VBox14619.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14619
/-- archive line 14619: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14619 : BoxMarginAt BoxTrial.VBox14619.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14619.whole_ok BoxTrial.VBox14619.node_checks (by decide +kernel)
theorem marginK_14619 : BoxMarginAt BoxTrial.VBox14619.target (floorOfK 4000 14619 BoxTrial.VBox14619.target) :=
  boxMarginAt_mono marginAt_14619 (by decide +kernel)
open private BoxTrial.VBox14620.whole_ok BoxTrial.VBox14620.node_checks BoxTrial.VBox14620.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14620
/-- archive line 14620: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14620 : BoxMarginAt BoxTrial.VBox14620.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14620.whole_ok BoxTrial.VBox14620.node_checks (by decide +kernel)
theorem marginK_14620 : BoxMarginAt BoxTrial.VBox14620.target (floorOfK 4000 14620 BoxTrial.VBox14620.target) :=
  boxMarginAt_mono marginAt_14620 (by decide +kernel)
open private BoxTrial.VBox14624.whole_ok BoxTrial.VBox14624.node_checks BoxTrial.VBox14624.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14624
/-- archive line 14624: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14624 : BoxMarginAt BoxTrial.VBox14624.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14624.whole_ok BoxTrial.VBox14624.node_checks (by decide +kernel)
theorem marginK_14624 : BoxMarginAt BoxTrial.VBox14624.target (floorOfK 4000 14624 BoxTrial.VBox14624.target) :=
  boxMarginAt_mono marginAt_14624 (by decide +kernel)
open private BoxTrial.VBox14625.whole_ok BoxTrial.VBox14625.node_checks BoxTrial.VBox14625.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14625
/-- archive line 14625: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14625 : BoxMarginAt BoxTrial.VBox14625.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14625.whole_ok BoxTrial.VBox14625.node_checks (by decide +kernel)
theorem marginK_14625 : BoxMarginAt BoxTrial.VBox14625.target (floorOfK 4000 14625 BoxTrial.VBox14625.target) :=
  boxMarginAt_mono marginAt_14625 (by decide +kernel)
open private BoxTrial.VBox14627.whole_ok BoxTrial.VBox14627.node_checks BoxTrial.VBox14627.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14627
/-- archive line 14627: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14627 : BoxMarginAt BoxTrial.VBox14627.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14627.whole_ok BoxTrial.VBox14627.node_checks (by decide +kernel)
theorem marginK_14627 : BoxMarginAt BoxTrial.VBox14627.target (floorOfK 4000 14627 BoxTrial.VBox14627.target) :=
  boxMarginAt_mono marginAt_14627 (by decide +kernel)
open private BoxTrial.VBox14631.whole_ok BoxTrial.VBox14631.node_checks BoxTrial.VBox14631.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14631
/-- archive line 14631: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14631 : BoxMarginAt BoxTrial.VBox14631.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14631.whole_ok BoxTrial.VBox14631.node_checks (by decide +kernel)
theorem marginK_14631 : BoxMarginAt BoxTrial.VBox14631.target (floorOfK 4000 14631 BoxTrial.VBox14631.target) :=
  boxMarginAt_mono marginAt_14631 (by decide +kernel)
open private BoxTrial.VBox14638.whole_ok BoxTrial.VBox14638.node_checks BoxTrial.VBox14638.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14638
/-- archive line 14638: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14638 : BoxMarginAt BoxTrial.VBox14638.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14638.whole_ok BoxTrial.VBox14638.node_checks (by decide +kernel)
theorem marginK_14638 : BoxMarginAt BoxTrial.VBox14638.target (floorOfK 4000 14638 BoxTrial.VBox14638.target) :=
  boxMarginAt_mono marginAt_14638 (by decide +kernel)
open private BoxTrial.VBox14640.whole_ok BoxTrial.VBox14640.node_checks BoxTrial.VBox14640.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14640
/-- archive line 14640: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14640 : BoxMarginAt BoxTrial.VBox14640.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14640.whole_ok BoxTrial.VBox14640.node_checks (by decide +kernel)
theorem marginK_14640 : BoxMarginAt BoxTrial.VBox14640.target (floorOfK 4000 14640 BoxTrial.VBox14640.target) :=
  boxMarginAt_mono marginAt_14640 (by decide +kernel)
open private BoxTrial.VBox14641.whole_ok BoxTrial.VBox14641.node_checks BoxTrial.VBox14641.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14641
/-- archive line 14641: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14641 : BoxMarginAt BoxTrial.VBox14641.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14641.whole_ok BoxTrial.VBox14641.node_checks (by decide +kernel)
theorem marginK_14641 : BoxMarginAt BoxTrial.VBox14641.target (floorOfK 4000 14641 BoxTrial.VBox14641.target) :=
  boxMarginAt_mono marginAt_14641 (by decide +kernel)
open private BoxTrial.VBox14643.whole_ok BoxTrial.VBox14643.node_checks BoxTrial.VBox14643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14643
/-- archive line 14643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14643 : BoxMarginAt BoxTrial.VBox14643.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14643.whole_ok BoxTrial.VBox14643.node_checks (by decide +kernel)
theorem marginK_14643 : BoxMarginAt BoxTrial.VBox14643.target (floorOfK 4000 14643 BoxTrial.VBox14643.target) :=
  boxMarginAt_mono marginAt_14643 (by decide +kernel)
open private BoxTrial.VBox14644.whole_ok BoxTrial.VBox14644.node_checks BoxTrial.VBox14644.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14644
/-- archive line 14644: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14644 : BoxMarginAt BoxTrial.VBox14644.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14644.whole_ok BoxTrial.VBox14644.node_checks (by decide +kernel)
theorem marginK_14644 : BoxMarginAt BoxTrial.VBox14644.target (floorOfK 4000 14644 BoxTrial.VBox14644.target) :=
  boxMarginAt_mono marginAt_14644 (by decide +kernel)
open private BoxTrial.VBox14648.whole_ok BoxTrial.VBox14648.node_checks BoxTrial.VBox14648.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14648
/-- archive line 14648: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14648 : BoxMarginAt BoxTrial.VBox14648.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14648.whole_ok BoxTrial.VBox14648.node_checks (by decide +kernel)
theorem marginK_14648 : BoxMarginAt BoxTrial.VBox14648.target (floorOfK 4000 14648 BoxTrial.VBox14648.target) :=
  boxMarginAt_mono marginAt_14648 (by decide +kernel)
open private BoxTrial.VBox14649.whole_ok BoxTrial.VBox14649.node_checks BoxTrial.VBox14649.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14649
/-- archive line 14649: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14649 : BoxMarginAt BoxTrial.VBox14649.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14649.whole_ok BoxTrial.VBox14649.node_checks (by decide +kernel)
theorem marginK_14649 : BoxMarginAt BoxTrial.VBox14649.target (floorOfK 4000 14649 BoxTrial.VBox14649.target) :=
  boxMarginAt_mono marginAt_14649 (by decide +kernel)
open private BoxTrial.VBox14651.whole_ok BoxTrial.VBox14651.node_checks BoxTrial.VBox14651.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14651
/-- archive line 14651: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14651 : BoxMarginAt BoxTrial.VBox14651.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14651.whole_ok BoxTrial.VBox14651.node_checks (by decide +kernel)
theorem marginK_14651 : BoxMarginAt BoxTrial.VBox14651.target (floorOfK 4000 14651 BoxTrial.VBox14651.target) :=
  boxMarginAt_mono marginAt_14651 (by decide +kernel)
open private BoxTrial.VBox14655.whole_ok BoxTrial.VBox14655.node_checks BoxTrial.VBox14655.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14655
/-- archive line 14655: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14655 : BoxMarginAt BoxTrial.VBox14655.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14655.whole_ok BoxTrial.VBox14655.node_checks (by decide +kernel)
theorem marginK_14655 : BoxMarginAt BoxTrial.VBox14655.target (floorOfK 4000 14655 BoxTrial.VBox14655.target) :=
  boxMarginAt_mono marginAt_14655 (by decide +kernel)
open private BoxTrial.VBox14656.whole_ok BoxTrial.VBox14656.node_checks BoxTrial.VBox14656.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14656
/-- archive line 14656: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14656 : BoxMarginAt BoxTrial.VBox14656.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14656.whole_ok BoxTrial.VBox14656.node_checks (by decide +kernel)
theorem marginK_14656 : BoxMarginAt BoxTrial.VBox14656.target (floorOfK 4000 14656 BoxTrial.VBox14656.target) :=
  boxMarginAt_mono marginAt_14656 (by decide +kernel)
open private BoxTrial.VBox14658.whole_ok BoxTrial.VBox14658.node_checks BoxTrial.VBox14658.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14658
/-- archive line 14658: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14658 : BoxMarginAt BoxTrial.VBox14658.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14658.whole_ok BoxTrial.VBox14658.node_checks (by decide +kernel)
theorem marginK_14658 : BoxMarginAt BoxTrial.VBox14658.target (floorOfK 4000 14658 BoxTrial.VBox14658.target) :=
  boxMarginAt_mono marginAt_14658 (by decide +kernel)
open private BoxTrial.VBox14664.whole_ok BoxTrial.VBox14664.node_checks BoxTrial.VBox14664.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14664
/-- archive line 14664: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14664 : BoxMarginAt BoxTrial.VBox14664.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14664.whole_ok BoxTrial.VBox14664.node_checks (by decide +kernel)
theorem marginK_14664 : BoxMarginAt BoxTrial.VBox14664.target (floorOfK 4000 14664 BoxTrial.VBox14664.target) :=
  boxMarginAt_mono marginAt_14664 (by decide +kernel)
open private BoxTrial.VBox14665.whole_ok BoxTrial.VBox14665.node_checks BoxTrial.VBox14665.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14665
/-- archive line 14665: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14665 : BoxMarginAt BoxTrial.VBox14665.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14665.whole_ok BoxTrial.VBox14665.node_checks (by decide +kernel)
theorem marginK_14665 : BoxMarginAt BoxTrial.VBox14665.target (floorOfK 4000 14665 BoxTrial.VBox14665.target) :=
  boxMarginAt_mono marginAt_14665 (by decide +kernel)
open private BoxTrial.VBox14667.whole_ok BoxTrial.VBox14667.node_checks BoxTrial.VBox14667.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14667
/-- archive line 14667: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14667 : BoxMarginAt BoxTrial.VBox14667.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14667.whole_ok BoxTrial.VBox14667.node_checks (by decide +kernel)
theorem marginK_14667 : BoxMarginAt BoxTrial.VBox14667.target (floorOfK 4000 14667 BoxTrial.VBox14667.target) :=
  boxMarginAt_mono marginAt_14667 (by decide +kernel)
open private BoxTrial.VBox14671.whole_ok BoxTrial.VBox14671.node_checks BoxTrial.VBox14671.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14671
/-- archive line 14671: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14671 : BoxMarginAt BoxTrial.VBox14671.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14671.whole_ok BoxTrial.VBox14671.node_checks (by decide +kernel)
theorem marginK_14671 : BoxMarginAt BoxTrial.VBox14671.target (floorOfK 4000 14671 BoxTrial.VBox14671.target) :=
  boxMarginAt_mono marginAt_14671 (by decide +kernel)
open private BoxTrial.VBox14672.whole_ok BoxTrial.VBox14672.node_checks BoxTrial.VBox14672.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14672
/-- archive line 14672: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14672 : BoxMarginAt BoxTrial.VBox14672.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14672.whole_ok BoxTrial.VBox14672.node_checks (by decide +kernel)
theorem marginK_14672 : BoxMarginAt BoxTrial.VBox14672.target (floorOfK 4000 14672 BoxTrial.VBox14672.target) :=
  boxMarginAt_mono marginAt_14672 (by decide +kernel)
open private BoxTrial.VBox14674.whole_ok BoxTrial.VBox14674.node_checks BoxTrial.VBox14674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14674
/-- archive line 14674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14674 : BoxMarginAt BoxTrial.VBox14674.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14674.whole_ok BoxTrial.VBox14674.node_checks (by decide +kernel)
theorem marginK_14674 : BoxMarginAt BoxTrial.VBox14674.target (floorOfK 4000 14674 BoxTrial.VBox14674.target) :=
  boxMarginAt_mono marginAt_14674 (by decide +kernel)
open private BoxTrial.VBox14686.whole_ok BoxTrial.VBox14686.node_checks BoxTrial.VBox14686.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14686
/-- archive line 14686: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14686 : BoxMarginAt BoxTrial.VBox14686.target (39/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14686.whole_ok BoxTrial.VBox14686.node_checks (by decide +kernel)
theorem marginK_14686 : BoxMarginAt BoxTrial.VBox14686.target (floorOfK 4000 14686 BoxTrial.VBox14686.target) :=
  boxMarginAt_mono marginAt_14686 (by decide +kernel)
open private BoxTrial.VBox14687.whole_ok BoxTrial.VBox14687.node_checks BoxTrial.VBox14687.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14687
/-- archive line 14687: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14687 : BoxMarginAt BoxTrial.VBox14687.target (43/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14687.whole_ok BoxTrial.VBox14687.node_checks (by decide +kernel)
theorem marginK_14687 : BoxMarginAt BoxTrial.VBox14687.target (floorOfK 4000 14687 BoxTrial.VBox14687.target) :=
  boxMarginAt_mono marginAt_14687 (by decide +kernel)
open private BoxTrial.VBox14801.whole_ok BoxTrial.VBox14801.node_checks BoxTrial.VBox14801.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14801
/-- archive line 14801: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14801 : BoxMarginAt BoxTrial.VBox14801.target (51/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14801.whole_ok BoxTrial.VBox14801.node_checks (by decide +kernel)
theorem marginK_14801 : BoxMarginAt BoxTrial.VBox14801.target (floorOfK 4000 14801 BoxTrial.VBox14801.target) :=
  boxMarginAt_mono marginAt_14801 (by decide +kernel)
open private BoxTrial.VBox14802.whole_ok BoxTrial.VBox14802.node_checks BoxTrial.VBox14802.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14802
/-- archive line 14802: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14802 : BoxMarginAt BoxTrial.VBox14802.target (53/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14802.whole_ok BoxTrial.VBox14802.node_checks (by decide +kernel)
theorem marginK_14802 : BoxMarginAt BoxTrial.VBox14802.target (floorOfK 4000 14802 BoxTrial.VBox14802.target) :=
  boxMarginAt_mono marginAt_14802 (by decide +kernel)
open private BoxTrial.VBox14808.whole_ok BoxTrial.VBox14808.node_checks BoxTrial.VBox14808.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14808
/-- archive line 14808: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14808 : BoxMarginAt BoxTrial.VBox14808.target (31/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14808.whole_ok BoxTrial.VBox14808.node_checks (by decide +kernel)
theorem marginK_14808 : BoxMarginAt BoxTrial.VBox14808.target (floorOfK 4000 14808 BoxTrial.VBox14808.target) :=
  boxMarginAt_mono marginAt_14808 (by decide +kernel)
open private BoxTrial.VBox14813.whole_ok BoxTrial.VBox14813.node_checks BoxTrial.VBox14813.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14813
/-- archive line 14813: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14813 : BoxMarginAt BoxTrial.VBox14813.target (37/10000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14813.whole_ok BoxTrial.VBox14813.node_checks (by decide +kernel)
theorem marginK_14813 : BoxMarginAt BoxTrial.VBox14813.target (floorOfK 4000 14813 BoxTrial.VBox14813.target) :=
  boxMarginAt_mono marginAt_14813 (by decide +kernel)
open private BoxTrial.VBox16139.whole_ok BoxTrial.VBox16139.node_checks BoxTrial.VBox16139.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16139
/-- archive line 16139: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16139 : BoxMarginAt BoxTrial.VBox16139.target (13/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16139.whole_ok BoxTrial.VBox16139.node_checks (by decide +kernel)
theorem marginK_16139 : BoxMarginAt BoxTrial.VBox16139.target (floorOfK 4000 16139 BoxTrial.VBox16139.target) :=
  boxMarginAt_mono marginAt_16139 (by decide +kernel)
open private BoxTrial.VBox16140.whole_ok BoxTrial.VBox16140.node_checks BoxTrial.VBox16140.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16140
/-- archive line 16140: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16140 : BoxMarginAt BoxTrial.VBox16140.target (13/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16140.whole_ok BoxTrial.VBox16140.node_checks (by decide +kernel)
theorem marginK_16140 : BoxMarginAt BoxTrial.VBox16140.target (floorOfK 4000 16140 BoxTrial.VBox16140.target) :=
  boxMarginAt_mono marginAt_16140 (by decide +kernel)
open private BoxTrial.VBox16143.whole_ok BoxTrial.VBox16143.node_checks BoxTrial.VBox16143.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16143
/-- archive line 16143: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16143 : BoxMarginAt BoxTrial.VBox16143.target (21/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16143.whole_ok BoxTrial.VBox16143.node_checks (by decide +kernel)
theorem marginK_16143 : BoxMarginAt BoxTrial.VBox16143.target (floorOfK 4000 16143 BoxTrial.VBox16143.target) :=
  boxMarginAt_mono marginAt_16143 (by decide +kernel)
open private BoxTrial.VBox16147.whole_ok BoxTrial.VBox16147.node_checks BoxTrial.VBox16147.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16147
/-- archive line 16147: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16147 : BoxMarginAt BoxTrial.VBox16147.target (99/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16147.whole_ok BoxTrial.VBox16147.node_checks (by decide +kernel)
theorem marginK_16147 : BoxMarginAt BoxTrial.VBox16147.target (floorOfK 4000 16147 BoxTrial.VBox16147.target) :=
  boxMarginAt_mono marginAt_16147 (by decide +kernel)
open private BoxTrial.VBox16148.whole_ok BoxTrial.VBox16148.node_checks BoxTrial.VBox16148.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16148
/-- archive line 16148: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16148 : BoxMarginAt BoxTrial.VBox16148.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16148.whole_ok BoxTrial.VBox16148.node_checks (by decide +kernel)
theorem marginK_16148 : BoxMarginAt BoxTrial.VBox16148.target (floorOfK 4000 16148 BoxTrial.VBox16148.target) :=
  boxMarginAt_mono marginAt_16148 (by decide +kernel)
open private BoxTrial.VBox16150.whole_ok BoxTrial.VBox16150.node_checks BoxTrial.VBox16150.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16150
/-- archive line 16150: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16150 : BoxMarginAt BoxTrial.VBox16150.target (81/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16150.whole_ok BoxTrial.VBox16150.node_checks (by decide +kernel)
theorem marginK_16150 : BoxMarginAt BoxTrial.VBox16150.target (floorOfK 4000 16150 BoxTrial.VBox16150.target) :=
  boxMarginAt_mono marginAt_16150 (by decide +kernel)
open private BoxTrial.VBox16151.whole_ok BoxTrial.VBox16151.node_checks BoxTrial.VBox16151.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16151
/-- archive line 16151: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16151 : BoxMarginAt BoxTrial.VBox16151.target (93/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16151.whole_ok BoxTrial.VBox16151.node_checks (by decide +kernel)
theorem marginK_16151 : BoxMarginAt BoxTrial.VBox16151.target (floorOfK 4000 16151 BoxTrial.VBox16151.target) :=
  boxMarginAt_mono marginAt_16151 (by decide +kernel)
open private BoxTrial.VBox16154.whole_ok BoxTrial.VBox16154.node_checks BoxTrial.VBox16154.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16154
/-- archive line 16154: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16154 : BoxMarginAt BoxTrial.VBox16154.target (21/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16154.whole_ok BoxTrial.VBox16154.node_checks (by decide +kernel)
theorem marginK_16154 : BoxMarginAt BoxTrial.VBox16154.target (floorOfK 4000 16154 BoxTrial.VBox16154.target) :=
  boxMarginAt_mono marginAt_16154 (by decide +kernel)
open private BoxTrial.VBox16156.whole_ok BoxTrial.VBox16156.node_checks BoxTrial.VBox16156.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16156
/-- archive line 16156: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16156 : BoxMarginAt BoxTrial.VBox16156.target (3/31250 : ℚ) :=
  valueMarginAt BoxTrial.VBox16156.whole_ok BoxTrial.VBox16156.node_checks (by decide +kernel)
theorem marginK_16156 : BoxMarginAt BoxTrial.VBox16156.target (floorOfK 4000 16156 BoxTrial.VBox16156.target) :=
  boxMarginAt_mono marginAt_16156 (by decide +kernel)
end BoxTrial.VAt_c098
