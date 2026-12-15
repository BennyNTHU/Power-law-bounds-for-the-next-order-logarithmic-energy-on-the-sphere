import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3532
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3533
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3536
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3537
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3539
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3540
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3544
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3545
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3547
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3548
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3551
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3552
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3554
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3556
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3557
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3562
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3563
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3565
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3567
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3568
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3571
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3572
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3575
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3576
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3578
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3580
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3581
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3585
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3588
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3589
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3591
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3592
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3596
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3597
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3599
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3600
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3603
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3604
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3606
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3608
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3609
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3613
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3614
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3617
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3618
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3620
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3621
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3625
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3626
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3628
namespace BoxTrial.VAt_c024
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox3532.whole_ok BoxTrial.VBox3532.node_checks BoxTrial.VBox3532.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3532
/-- archive line 3532: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3532 : BoxMarginAt BoxTrial.VBox3532.target (9/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3532.whole_ok BoxTrial.VBox3532.node_checks (by decide +kernel)
theorem marginK_3532 : BoxMarginAt BoxTrial.VBox3532.target (floorOfK 4000 3532 BoxTrial.VBox3532.target) :=
  boxMarginAt_mono marginAt_3532 (by decide +kernel)
open private BoxTrial.VBox3533.whole_ok BoxTrial.VBox3533.node_checks BoxTrial.VBox3533.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3533
/-- archive line 3533: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3533 : BoxMarginAt BoxTrial.VBox3533.target (47/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3533.whole_ok BoxTrial.VBox3533.node_checks (by decide +kernel)
theorem marginK_3533 : BoxMarginAt BoxTrial.VBox3533.target (floorOfK 4000 3533 BoxTrial.VBox3533.target) :=
  boxMarginAt_mono marginAt_3533 (by decide +kernel)
open private BoxTrial.VBox3536.whole_ok BoxTrial.VBox3536.node_checks BoxTrial.VBox3536.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3536
/-- archive line 3536: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3536 : BoxMarginAt BoxTrial.VBox3536.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3536.whole_ok BoxTrial.VBox3536.node_checks (by decide +kernel)
theorem marginK_3536 : BoxMarginAt BoxTrial.VBox3536.target (floorOfK 4000 3536 BoxTrial.VBox3536.target) :=
  boxMarginAt_mono marginAt_3536 (by decide +kernel)
open private BoxTrial.VBox3537.whole_ok BoxTrial.VBox3537.node_checks BoxTrial.VBox3537.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3537
/-- archive line 3537: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3537 : BoxMarginAt BoxTrial.VBox3537.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3537.whole_ok BoxTrial.VBox3537.node_checks (by decide +kernel)
theorem marginK_3537 : BoxMarginAt BoxTrial.VBox3537.target (floorOfK 4000 3537 BoxTrial.VBox3537.target) :=
  boxMarginAt_mono marginAt_3537 (by decide +kernel)
open private BoxTrial.VBox3539.whole_ok BoxTrial.VBox3539.node_checks BoxTrial.VBox3539.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3539
/-- archive line 3539: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3539 : BoxMarginAt BoxTrial.VBox3539.target (69/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3539.whole_ok BoxTrial.VBox3539.node_checks (by decide +kernel)
theorem marginK_3539 : BoxMarginAt BoxTrial.VBox3539.target (floorOfK 4000 3539 BoxTrial.VBox3539.target) :=
  boxMarginAt_mono marginAt_3539 (by decide +kernel)
open private BoxTrial.VBox3540.whole_ok BoxTrial.VBox3540.node_checks BoxTrial.VBox3540.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3540
/-- archive line 3540: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3540 : BoxMarginAt BoxTrial.VBox3540.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3540.whole_ok BoxTrial.VBox3540.node_checks (by decide +kernel)
theorem marginK_3540 : BoxMarginAt BoxTrial.VBox3540.target (floorOfK 4000 3540 BoxTrial.VBox3540.target) :=
  boxMarginAt_mono marginAt_3540 (by decide +kernel)
open private BoxTrial.VBox3544.whole_ok BoxTrial.VBox3544.node_checks BoxTrial.VBox3544.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3544
/-- archive line 3544: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3544 : BoxMarginAt BoxTrial.VBox3544.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3544.whole_ok BoxTrial.VBox3544.node_checks (by decide +kernel)
theorem marginK_3544 : BoxMarginAt BoxTrial.VBox3544.target (floorOfK 4000 3544 BoxTrial.VBox3544.target) :=
  boxMarginAt_mono marginAt_3544 (by decide +kernel)
open private BoxTrial.VBox3545.whole_ok BoxTrial.VBox3545.node_checks BoxTrial.VBox3545.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3545
/-- archive line 3545: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3545 : BoxMarginAt BoxTrial.VBox3545.target (23/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3545.whole_ok BoxTrial.VBox3545.node_checks (by decide +kernel)
theorem marginK_3545 : BoxMarginAt BoxTrial.VBox3545.target (floorOfK 4000 3545 BoxTrial.VBox3545.target) :=
  boxMarginAt_mono marginAt_3545 (by decide +kernel)
open private BoxTrial.VBox3547.whole_ok BoxTrial.VBox3547.node_checks BoxTrial.VBox3547.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3547
/-- archive line 3547: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3547 : BoxMarginAt BoxTrial.VBox3547.target (89/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3547.whole_ok BoxTrial.VBox3547.node_checks (by decide +kernel)
theorem marginK_3547 : BoxMarginAt BoxTrial.VBox3547.target (floorOfK 4000 3547 BoxTrial.VBox3547.target) :=
  boxMarginAt_mono marginAt_3547 (by decide +kernel)
open private BoxTrial.VBox3548.whole_ok BoxTrial.VBox3548.node_checks BoxTrial.VBox3548.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3548
/-- archive line 3548: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3548 : BoxMarginAt BoxTrial.VBox3548.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3548.whole_ok BoxTrial.VBox3548.node_checks (by decide +kernel)
theorem marginK_3548 : BoxMarginAt BoxTrial.VBox3548.target (floorOfK 4000 3548 BoxTrial.VBox3548.target) :=
  boxMarginAt_mono marginAt_3548 (by decide +kernel)
open private BoxTrial.VBox3551.whole_ok BoxTrial.VBox3551.node_checks BoxTrial.VBox3551.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3551
/-- archive line 3551: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3551 : BoxMarginAt BoxTrial.VBox3551.target (73/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3551.whole_ok BoxTrial.VBox3551.node_checks (by decide +kernel)
theorem marginK_3551 : BoxMarginAt BoxTrial.VBox3551.target (floorOfK 4000 3551 BoxTrial.VBox3551.target) :=
  boxMarginAt_mono marginAt_3551 (by decide +kernel)
open private BoxTrial.VBox3552.whole_ok BoxTrial.VBox3552.node_checks BoxTrial.VBox3552.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3552
/-- archive line 3552: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3552 : BoxMarginAt BoxTrial.VBox3552.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3552.whole_ok BoxTrial.VBox3552.node_checks (by decide +kernel)
theorem marginK_3552 : BoxMarginAt BoxTrial.VBox3552.target (floorOfK 4000 3552 BoxTrial.VBox3552.target) :=
  boxMarginAt_mono marginAt_3552 (by decide +kernel)
open private BoxTrial.VBox3554.whole_ok BoxTrial.VBox3554.node_checks BoxTrial.VBox3554.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3554
/-- archive line 3554: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3554 : BoxMarginAt BoxTrial.VBox3554.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3554.whole_ok BoxTrial.VBox3554.node_checks (by decide +kernel)
theorem marginK_3554 : BoxMarginAt BoxTrial.VBox3554.target (floorOfK 4000 3554 BoxTrial.VBox3554.target) :=
  boxMarginAt_mono marginAt_3554 (by decide +kernel)
open private BoxTrial.VBox3556.whole_ok BoxTrial.VBox3556.node_checks BoxTrial.VBox3556.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3556
/-- archive line 3556: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3556 : BoxMarginAt BoxTrial.VBox3556.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3556.whole_ok BoxTrial.VBox3556.node_checks (by decide +kernel)
theorem marginK_3556 : BoxMarginAt BoxTrial.VBox3556.target (floorOfK 4000 3556 BoxTrial.VBox3556.target) :=
  boxMarginAt_mono marginAt_3556 (by decide +kernel)
open private BoxTrial.VBox3557.whole_ok BoxTrial.VBox3557.node_checks BoxTrial.VBox3557.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3557
/-- archive line 3557: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3557 : BoxMarginAt BoxTrial.VBox3557.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3557.whole_ok BoxTrial.VBox3557.node_checks (by decide +kernel)
theorem marginK_3557 : BoxMarginAt BoxTrial.VBox3557.target (floorOfK 4000 3557 BoxTrial.VBox3557.target) :=
  boxMarginAt_mono marginAt_3557 (by decide +kernel)
open private BoxTrial.VBox3562.whole_ok BoxTrial.VBox3562.node_checks BoxTrial.VBox3562.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3562
/-- archive line 3562: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3562 : BoxMarginAt BoxTrial.VBox3562.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3562.whole_ok BoxTrial.VBox3562.node_checks (by decide +kernel)
theorem marginK_3562 : BoxMarginAt BoxTrial.VBox3562.target (floorOfK 4000 3562 BoxTrial.VBox3562.target) :=
  boxMarginAt_mono marginAt_3562 (by decide +kernel)
open private BoxTrial.VBox3563.whole_ok BoxTrial.VBox3563.node_checks BoxTrial.VBox3563.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3563
/-- archive line 3563: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3563 : BoxMarginAt BoxTrial.VBox3563.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3563.whole_ok BoxTrial.VBox3563.node_checks (by decide +kernel)
theorem marginK_3563 : BoxMarginAt BoxTrial.VBox3563.target (floorOfK 4000 3563 BoxTrial.VBox3563.target) :=
  boxMarginAt_mono marginAt_3563 (by decide +kernel)
open private BoxTrial.VBox3565.whole_ok BoxTrial.VBox3565.node_checks BoxTrial.VBox3565.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3565
/-- archive line 3565: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3565 : BoxMarginAt BoxTrial.VBox3565.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3565.whole_ok BoxTrial.VBox3565.node_checks (by decide +kernel)
theorem marginK_3565 : BoxMarginAt BoxTrial.VBox3565.target (floorOfK 4000 3565 BoxTrial.VBox3565.target) :=
  boxMarginAt_mono marginAt_3565 (by decide +kernel)
open private BoxTrial.VBox3567.whole_ok BoxTrial.VBox3567.node_checks BoxTrial.VBox3567.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3567
/-- archive line 3567: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3567 : BoxMarginAt BoxTrial.VBox3567.target (79/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3567.whole_ok BoxTrial.VBox3567.node_checks (by decide +kernel)
theorem marginK_3567 : BoxMarginAt BoxTrial.VBox3567.target (floorOfK 4000 3567 BoxTrial.VBox3567.target) :=
  boxMarginAt_mono marginAt_3567 (by decide +kernel)
open private BoxTrial.VBox3568.whole_ok BoxTrial.VBox3568.node_checks BoxTrial.VBox3568.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3568
/-- archive line 3568: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3568 : BoxMarginAt BoxTrial.VBox3568.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3568.whole_ok BoxTrial.VBox3568.node_checks (by decide +kernel)
theorem marginK_3568 : BoxMarginAt BoxTrial.VBox3568.target (floorOfK 4000 3568 BoxTrial.VBox3568.target) :=
  boxMarginAt_mono marginAt_3568 (by decide +kernel)
open private BoxTrial.VBox3571.whole_ok BoxTrial.VBox3571.node_checks BoxTrial.VBox3571.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3571
/-- archive line 3571: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3571 : BoxMarginAt BoxTrial.VBox3571.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3571.whole_ok BoxTrial.VBox3571.node_checks (by decide +kernel)
theorem marginK_3571 : BoxMarginAt BoxTrial.VBox3571.target (floorOfK 4000 3571 BoxTrial.VBox3571.target) :=
  boxMarginAt_mono marginAt_3571 (by decide +kernel)
open private BoxTrial.VBox3572.whole_ok BoxTrial.VBox3572.node_checks BoxTrial.VBox3572.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3572
/-- archive line 3572: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3572 : BoxMarginAt BoxTrial.VBox3572.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3572.whole_ok BoxTrial.VBox3572.node_checks (by decide +kernel)
theorem marginK_3572 : BoxMarginAt BoxTrial.VBox3572.target (floorOfK 4000 3572 BoxTrial.VBox3572.target) :=
  boxMarginAt_mono marginAt_3572 (by decide +kernel)
open private BoxTrial.VBox3575.whole_ok BoxTrial.VBox3575.node_checks BoxTrial.VBox3575.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3575
/-- archive line 3575: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3575 : BoxMarginAt BoxTrial.VBox3575.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3575.whole_ok BoxTrial.VBox3575.node_checks (by decide +kernel)
theorem marginK_3575 : BoxMarginAt BoxTrial.VBox3575.target (floorOfK 4000 3575 BoxTrial.VBox3575.target) :=
  boxMarginAt_mono marginAt_3575 (by decide +kernel)
open private BoxTrial.VBox3576.whole_ok BoxTrial.VBox3576.node_checks BoxTrial.VBox3576.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3576
/-- archive line 3576: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3576 : BoxMarginAt BoxTrial.VBox3576.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3576.whole_ok BoxTrial.VBox3576.node_checks (by decide +kernel)
theorem marginK_3576 : BoxMarginAt BoxTrial.VBox3576.target (floorOfK 4000 3576 BoxTrial.VBox3576.target) :=
  boxMarginAt_mono marginAt_3576 (by decide +kernel)
open private BoxTrial.VBox3578.whole_ok BoxTrial.VBox3578.node_checks BoxTrial.VBox3578.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3578
/-- archive line 3578: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3578 : BoxMarginAt BoxTrial.VBox3578.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3578.whole_ok BoxTrial.VBox3578.node_checks (by decide +kernel)
theorem marginK_3578 : BoxMarginAt BoxTrial.VBox3578.target (floorOfK 4000 3578 BoxTrial.VBox3578.target) :=
  boxMarginAt_mono marginAt_3578 (by decide +kernel)
open private BoxTrial.VBox3580.whole_ok BoxTrial.VBox3580.node_checks BoxTrial.VBox3580.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3580
/-- archive line 3580: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3580 : BoxMarginAt BoxTrial.VBox3580.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3580.whole_ok BoxTrial.VBox3580.node_checks (by decide +kernel)
theorem marginK_3580 : BoxMarginAt BoxTrial.VBox3580.target (floorOfK 4000 3580 BoxTrial.VBox3580.target) :=
  boxMarginAt_mono marginAt_3580 (by decide +kernel)
open private BoxTrial.VBox3581.whole_ok BoxTrial.VBox3581.node_checks BoxTrial.VBox3581.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3581
/-- archive line 3581: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3581 : BoxMarginAt BoxTrial.VBox3581.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3581.whole_ok BoxTrial.VBox3581.node_checks (by decide +kernel)
theorem marginK_3581 : BoxMarginAt BoxTrial.VBox3581.target (floorOfK 4000 3581 BoxTrial.VBox3581.target) :=
  boxMarginAt_mono marginAt_3581 (by decide +kernel)
open private BoxTrial.VBox3585.whole_ok BoxTrial.VBox3585.node_checks BoxTrial.VBox3585.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3585
/-- archive line 3585: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3585 : BoxMarginAt BoxTrial.VBox3585.target (1/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox3585.whole_ok BoxTrial.VBox3585.node_checks (by decide +kernel)
theorem marginK_3585 : BoxMarginAt BoxTrial.VBox3585.target (floorOfK 4000 3585 BoxTrial.VBox3585.target) :=
  boxMarginAt_mono marginAt_3585 (by decide +kernel)
open private BoxTrial.VBox3588.whole_ok BoxTrial.VBox3588.node_checks BoxTrial.VBox3588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3588
/-- archive line 3588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3588 : BoxMarginAt BoxTrial.VBox3588.target (99/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3588.whole_ok BoxTrial.VBox3588.node_checks (by decide +kernel)
theorem marginK_3588 : BoxMarginAt BoxTrial.VBox3588.target (floorOfK 4000 3588 BoxTrial.VBox3588.target) :=
  boxMarginAt_mono marginAt_3588 (by decide +kernel)
open private BoxTrial.VBox3589.whole_ok BoxTrial.VBox3589.node_checks BoxTrial.VBox3589.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3589
/-- archive line 3589: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3589 : BoxMarginAt BoxTrial.VBox3589.target (9/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3589.whole_ok BoxTrial.VBox3589.node_checks (by decide +kernel)
theorem marginK_3589 : BoxMarginAt BoxTrial.VBox3589.target (floorOfK 4000 3589 BoxTrial.VBox3589.target) :=
  boxMarginAt_mono marginAt_3589 (by decide +kernel)
open private BoxTrial.VBox3591.whole_ok BoxTrial.VBox3591.node_checks BoxTrial.VBox3591.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3591
/-- archive line 3591: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3591 : BoxMarginAt BoxTrial.VBox3591.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3591.whole_ok BoxTrial.VBox3591.node_checks (by decide +kernel)
theorem marginK_3591 : BoxMarginAt BoxTrial.VBox3591.target (floorOfK 4000 3591 BoxTrial.VBox3591.target) :=
  boxMarginAt_mono marginAt_3591 (by decide +kernel)
open private BoxTrial.VBox3592.whole_ok BoxTrial.VBox3592.node_checks BoxTrial.VBox3592.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3592
/-- archive line 3592: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3592 : BoxMarginAt BoxTrial.VBox3592.target (19/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3592.whole_ok BoxTrial.VBox3592.node_checks (by decide +kernel)
theorem marginK_3592 : BoxMarginAt BoxTrial.VBox3592.target (floorOfK 4000 3592 BoxTrial.VBox3592.target) :=
  boxMarginAt_mono marginAt_3592 (by decide +kernel)
open private BoxTrial.VBox3596.whole_ok BoxTrial.VBox3596.node_checks BoxTrial.VBox3596.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3596
/-- archive line 3596: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3596 : BoxMarginAt BoxTrial.VBox3596.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3596.whole_ok BoxTrial.VBox3596.node_checks (by decide +kernel)
theorem marginK_3596 : BoxMarginAt BoxTrial.VBox3596.target (floorOfK 4000 3596 BoxTrial.VBox3596.target) :=
  boxMarginAt_mono marginAt_3596 (by decide +kernel)
open private BoxTrial.VBox3597.whole_ok BoxTrial.VBox3597.node_checks BoxTrial.VBox3597.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3597
/-- archive line 3597: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3597 : BoxMarginAt BoxTrial.VBox3597.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3597.whole_ok BoxTrial.VBox3597.node_checks (by decide +kernel)
theorem marginK_3597 : BoxMarginAt BoxTrial.VBox3597.target (floorOfK 4000 3597 BoxTrial.VBox3597.target) :=
  boxMarginAt_mono marginAt_3597 (by decide +kernel)
open private BoxTrial.VBox3599.whole_ok BoxTrial.VBox3599.node_checks BoxTrial.VBox3599.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3599
/-- archive line 3599: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3599 : BoxMarginAt BoxTrial.VBox3599.target (91/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3599.whole_ok BoxTrial.VBox3599.node_checks (by decide +kernel)
theorem marginK_3599 : BoxMarginAt BoxTrial.VBox3599.target (floorOfK 4000 3599 BoxTrial.VBox3599.target) :=
  boxMarginAt_mono marginAt_3599 (by decide +kernel)
open private BoxTrial.VBox3600.whole_ok BoxTrial.VBox3600.node_checks BoxTrial.VBox3600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3600
/-- archive line 3600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3600 : BoxMarginAt BoxTrial.VBox3600.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3600.whole_ok BoxTrial.VBox3600.node_checks (by decide +kernel)
theorem marginK_3600 : BoxMarginAt BoxTrial.VBox3600.target (floorOfK 4000 3600 BoxTrial.VBox3600.target) :=
  boxMarginAt_mono marginAt_3600 (by decide +kernel)
open private BoxTrial.VBox3603.whole_ok BoxTrial.VBox3603.node_checks BoxTrial.VBox3603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3603
/-- archive line 3603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3603 : BoxMarginAt BoxTrial.VBox3603.target (49/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3603.whole_ok BoxTrial.VBox3603.node_checks (by decide +kernel)
theorem marginK_3603 : BoxMarginAt BoxTrial.VBox3603.target (floorOfK 4000 3603 BoxTrial.VBox3603.target) :=
  boxMarginAt_mono marginAt_3603 (by decide +kernel)
open private BoxTrial.VBox3604.whole_ok BoxTrial.VBox3604.node_checks BoxTrial.VBox3604.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3604
/-- archive line 3604: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3604 : BoxMarginAt BoxTrial.VBox3604.target (23/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3604.whole_ok BoxTrial.VBox3604.node_checks (by decide +kernel)
theorem marginK_3604 : BoxMarginAt BoxTrial.VBox3604.target (floorOfK 4000 3604 BoxTrial.VBox3604.target) :=
  boxMarginAt_mono marginAt_3604 (by decide +kernel)
open private BoxTrial.VBox3606.whole_ok BoxTrial.VBox3606.node_checks BoxTrial.VBox3606.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3606
/-- archive line 3606: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3606 : BoxMarginAt BoxTrial.VBox3606.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3606.whole_ok BoxTrial.VBox3606.node_checks (by decide +kernel)
theorem marginK_3606 : BoxMarginAt BoxTrial.VBox3606.target (floorOfK 4000 3606 BoxTrial.VBox3606.target) :=
  boxMarginAt_mono marginAt_3606 (by decide +kernel)
open private BoxTrial.VBox3608.whole_ok BoxTrial.VBox3608.node_checks BoxTrial.VBox3608.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3608
/-- archive line 3608: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3608 : BoxMarginAt BoxTrial.VBox3608.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3608.whole_ok BoxTrial.VBox3608.node_checks (by decide +kernel)
theorem marginK_3608 : BoxMarginAt BoxTrial.VBox3608.target (floorOfK 4000 3608 BoxTrial.VBox3608.target) :=
  boxMarginAt_mono marginAt_3608 (by decide +kernel)
open private BoxTrial.VBox3609.whole_ok BoxTrial.VBox3609.node_checks BoxTrial.VBox3609.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3609
/-- archive line 3609: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3609 : BoxMarginAt BoxTrial.VBox3609.target (89/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3609.whole_ok BoxTrial.VBox3609.node_checks (by decide +kernel)
theorem marginK_3609 : BoxMarginAt BoxTrial.VBox3609.target (floorOfK 4000 3609 BoxTrial.VBox3609.target) :=
  boxMarginAt_mono marginAt_3609 (by decide +kernel)
open private BoxTrial.VBox3613.whole_ok BoxTrial.VBox3613.node_checks BoxTrial.VBox3613.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3613
/-- archive line 3613: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3613 : BoxMarginAt BoxTrial.VBox3613.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3613.whole_ok BoxTrial.VBox3613.node_checks (by decide +kernel)
theorem marginK_3613 : BoxMarginAt BoxTrial.VBox3613.target (floorOfK 4000 3613 BoxTrial.VBox3613.target) :=
  boxMarginAt_mono marginAt_3613 (by decide +kernel)
open private BoxTrial.VBox3614.whole_ok BoxTrial.VBox3614.node_checks BoxTrial.VBox3614.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3614
/-- archive line 3614: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3614 : BoxMarginAt BoxTrial.VBox3614.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3614.whole_ok BoxTrial.VBox3614.node_checks (by decide +kernel)
theorem marginK_3614 : BoxMarginAt BoxTrial.VBox3614.target (floorOfK 4000 3614 BoxTrial.VBox3614.target) :=
  boxMarginAt_mono marginAt_3614 (by decide +kernel)
open private BoxTrial.VBox3617.whole_ok BoxTrial.VBox3617.node_checks BoxTrial.VBox3617.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3617
/-- archive line 3617: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3617 : BoxMarginAt BoxTrial.VBox3617.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3617.whole_ok BoxTrial.VBox3617.node_checks (by decide +kernel)
theorem marginK_3617 : BoxMarginAt BoxTrial.VBox3617.target (floorOfK 4000 3617 BoxTrial.VBox3617.target) :=
  boxMarginAt_mono marginAt_3617 (by decide +kernel)
open private BoxTrial.VBox3618.whole_ok BoxTrial.VBox3618.node_checks BoxTrial.VBox3618.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3618
/-- archive line 3618: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3618 : BoxMarginAt BoxTrial.VBox3618.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3618.whole_ok BoxTrial.VBox3618.node_checks (by decide +kernel)
theorem marginK_3618 : BoxMarginAt BoxTrial.VBox3618.target (floorOfK 4000 3618 BoxTrial.VBox3618.target) :=
  boxMarginAt_mono marginAt_3618 (by decide +kernel)
open private BoxTrial.VBox3620.whole_ok BoxTrial.VBox3620.node_checks BoxTrial.VBox3620.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3620
/-- archive line 3620: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3620 : BoxMarginAt BoxTrial.VBox3620.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3620.whole_ok BoxTrial.VBox3620.node_checks (by decide +kernel)
theorem marginK_3620 : BoxMarginAt BoxTrial.VBox3620.target (floorOfK 4000 3620 BoxTrial.VBox3620.target) :=
  boxMarginAt_mono marginAt_3620 (by decide +kernel)
open private BoxTrial.VBox3621.whole_ok BoxTrial.VBox3621.node_checks BoxTrial.VBox3621.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3621
/-- archive line 3621: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3621 : BoxMarginAt BoxTrial.VBox3621.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3621.whole_ok BoxTrial.VBox3621.node_checks (by decide +kernel)
theorem marginK_3621 : BoxMarginAt BoxTrial.VBox3621.target (floorOfK 4000 3621 BoxTrial.VBox3621.target) :=
  boxMarginAt_mono marginAt_3621 (by decide +kernel)
open private BoxTrial.VBox3625.whole_ok BoxTrial.VBox3625.node_checks BoxTrial.VBox3625.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3625
/-- archive line 3625: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3625 : BoxMarginAt BoxTrial.VBox3625.target (77/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3625.whole_ok BoxTrial.VBox3625.node_checks (by decide +kernel)
theorem marginK_3625 : BoxMarginAt BoxTrial.VBox3625.target (floorOfK 4000 3625 BoxTrial.VBox3625.target) :=
  boxMarginAt_mono marginAt_3625 (by decide +kernel)
open private BoxTrial.VBox3626.whole_ok BoxTrial.VBox3626.node_checks BoxTrial.VBox3626.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3626
/-- archive line 3626: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3626 : BoxMarginAt BoxTrial.VBox3626.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3626.whole_ok BoxTrial.VBox3626.node_checks (by decide +kernel)
theorem marginK_3626 : BoxMarginAt BoxTrial.VBox3626.target (floorOfK 4000 3626 BoxTrial.VBox3626.target) :=
  boxMarginAt_mono marginAt_3626 (by decide +kernel)
open private BoxTrial.VBox3628.whole_ok BoxTrial.VBox3628.node_checks BoxTrial.VBox3628.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3628
/-- archive line 3628: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3628 : BoxMarginAt BoxTrial.VBox3628.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3628.whole_ok BoxTrial.VBox3628.node_checks (by decide +kernel)
theorem marginK_3628 : BoxMarginAt BoxTrial.VBox3628.target (floorOfK 4000 3628 BoxTrial.VBox3628.target) :=
  boxMarginAt_mono marginAt_3628 (by decide +kernel)
end BoxTrial.VAt_c024
