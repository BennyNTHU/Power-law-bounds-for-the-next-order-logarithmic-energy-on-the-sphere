import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10437
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10443
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10444
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10452
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10453
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10459
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10461
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10471
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10473
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10474
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10477
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10479
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10480
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10485
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10486
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10489
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10490
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10492
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10497
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10498
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10500
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10512
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10514
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10515
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10517
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10519
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10520
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10524
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10525
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10527
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10528
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10531
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10536
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10544
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10545
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10547
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10548
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10551
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10552
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10554
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10555
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10559
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10560
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10562
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10563
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10566
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10568
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10571
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10573
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10580
namespace BoxTrial.VAt_c076
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox10437.whole_ok BoxTrial.VBox10437.node_checks BoxTrial.VBox10437.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10437
/-- archive line 10437: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10437 : BoxMarginAt BoxTrial.VBox10437.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox10437.whole_ok BoxTrial.VBox10437.node_checks (by decide +kernel)
theorem marginK_10437 : BoxMarginAt BoxTrial.VBox10437.target (floorOfK 4000 10437 BoxTrial.VBox10437.target) :=
  boxMarginAt_mono marginAt_10437 (by decide +kernel)
open private BoxTrial.VBox10443.whole_ok BoxTrial.VBox10443.node_checks BoxTrial.VBox10443.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10443
/-- archive line 10443: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10443 : BoxMarginAt BoxTrial.VBox10443.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10443.whole_ok BoxTrial.VBox10443.node_checks (by decide +kernel)
theorem marginK_10443 : BoxMarginAt BoxTrial.VBox10443.target (floorOfK 4000 10443 BoxTrial.VBox10443.target) :=
  boxMarginAt_mono marginAt_10443 (by decide +kernel)
open private BoxTrial.VBox10444.whole_ok BoxTrial.VBox10444.node_checks BoxTrial.VBox10444.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10444
/-- archive line 10444: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10444 : BoxMarginAt BoxTrial.VBox10444.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10444.whole_ok BoxTrial.VBox10444.node_checks (by decide +kernel)
theorem marginK_10444 : BoxMarginAt BoxTrial.VBox10444.target (floorOfK 4000 10444 BoxTrial.VBox10444.target) :=
  boxMarginAt_mono marginAt_10444 (by decide +kernel)
open private BoxTrial.VBox10452.whole_ok BoxTrial.VBox10452.node_checks BoxTrial.VBox10452.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10452
/-- archive line 10452: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10452 : BoxMarginAt BoxTrial.VBox10452.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10452.whole_ok BoxTrial.VBox10452.node_checks (by decide +kernel)
theorem marginK_10452 : BoxMarginAt BoxTrial.VBox10452.target (floorOfK 4000 10452 BoxTrial.VBox10452.target) :=
  boxMarginAt_mono marginAt_10452 (by decide +kernel)
open private BoxTrial.VBox10453.whole_ok BoxTrial.VBox10453.node_checks BoxTrial.VBox10453.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10453
/-- archive line 10453: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10453 : BoxMarginAt BoxTrial.VBox10453.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10453.whole_ok BoxTrial.VBox10453.node_checks (by decide +kernel)
theorem marginK_10453 : BoxMarginAt BoxTrial.VBox10453.target (floorOfK 4000 10453 BoxTrial.VBox10453.target) :=
  boxMarginAt_mono marginAt_10453 (by decide +kernel)
open private BoxTrial.VBox10459.whole_ok BoxTrial.VBox10459.node_checks BoxTrial.VBox10459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10459
/-- archive line 10459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10459 : BoxMarginAt BoxTrial.VBox10459.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10459.whole_ok BoxTrial.VBox10459.node_checks (by decide +kernel)
theorem marginK_10459 : BoxMarginAt BoxTrial.VBox10459.target (floorOfK 4000 10459 BoxTrial.VBox10459.target) :=
  boxMarginAt_mono marginAt_10459 (by decide +kernel)
open private BoxTrial.VBox10461.whole_ok BoxTrial.VBox10461.node_checks BoxTrial.VBox10461.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10461
/-- archive line 10461: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10461 : BoxMarginAt BoxTrial.VBox10461.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10461.whole_ok BoxTrial.VBox10461.node_checks (by decide +kernel)
theorem marginK_10461 : BoxMarginAt BoxTrial.VBox10461.target (floorOfK 4000 10461 BoxTrial.VBox10461.target) :=
  boxMarginAt_mono marginAt_10461 (by decide +kernel)
open private BoxTrial.VBox10471.whole_ok BoxTrial.VBox10471.node_checks BoxTrial.VBox10471.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10471
/-- archive line 10471: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10471 : BoxMarginAt BoxTrial.VBox10471.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10471.whole_ok BoxTrial.VBox10471.node_checks (by decide +kernel)
theorem marginK_10471 : BoxMarginAt BoxTrial.VBox10471.target (floorOfK 4000 10471 BoxTrial.VBox10471.target) :=
  boxMarginAt_mono marginAt_10471 (by decide +kernel)
open private BoxTrial.VBox10473.whole_ok BoxTrial.VBox10473.node_checks BoxTrial.VBox10473.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10473
/-- archive line 10473: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10473 : BoxMarginAt BoxTrial.VBox10473.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10473.whole_ok BoxTrial.VBox10473.node_checks (by decide +kernel)
theorem marginK_10473 : BoxMarginAt BoxTrial.VBox10473.target (floorOfK 4000 10473 BoxTrial.VBox10473.target) :=
  boxMarginAt_mono marginAt_10473 (by decide +kernel)
open private BoxTrial.VBox10474.whole_ok BoxTrial.VBox10474.node_checks BoxTrial.VBox10474.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10474
/-- archive line 10474: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10474 : BoxMarginAt BoxTrial.VBox10474.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10474.whole_ok BoxTrial.VBox10474.node_checks (by decide +kernel)
theorem marginK_10474 : BoxMarginAt BoxTrial.VBox10474.target (floorOfK 4000 10474 BoxTrial.VBox10474.target) :=
  boxMarginAt_mono marginAt_10474 (by decide +kernel)
open private BoxTrial.VBox10477.whole_ok BoxTrial.VBox10477.node_checks BoxTrial.VBox10477.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10477
/-- archive line 10477: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10477 : BoxMarginAt BoxTrial.VBox10477.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10477.whole_ok BoxTrial.VBox10477.node_checks (by decide +kernel)
theorem marginK_10477 : BoxMarginAt BoxTrial.VBox10477.target (floorOfK 4000 10477 BoxTrial.VBox10477.target) :=
  boxMarginAt_mono marginAt_10477 (by decide +kernel)
open private BoxTrial.VBox10479.whole_ok BoxTrial.VBox10479.node_checks BoxTrial.VBox10479.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10479
/-- archive line 10479: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10479 : BoxMarginAt BoxTrial.VBox10479.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox10479.whole_ok BoxTrial.VBox10479.node_checks (by decide +kernel)
theorem marginK_10479 : BoxMarginAt BoxTrial.VBox10479.target (floorOfK 4000 10479 BoxTrial.VBox10479.target) :=
  boxMarginAt_mono marginAt_10479 (by decide +kernel)
open private BoxTrial.VBox10480.whole_ok BoxTrial.VBox10480.node_checks BoxTrial.VBox10480.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10480
/-- archive line 10480: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10480 : BoxMarginAt BoxTrial.VBox10480.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10480.whole_ok BoxTrial.VBox10480.node_checks (by decide +kernel)
theorem marginK_10480 : BoxMarginAt BoxTrial.VBox10480.target (floorOfK 4000 10480 BoxTrial.VBox10480.target) :=
  boxMarginAt_mono marginAt_10480 (by decide +kernel)
open private BoxTrial.VBox10485.whole_ok BoxTrial.VBox10485.node_checks BoxTrial.VBox10485.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10485
/-- archive line 10485: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10485 : BoxMarginAt BoxTrial.VBox10485.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10485.whole_ok BoxTrial.VBox10485.node_checks (by decide +kernel)
theorem marginK_10485 : BoxMarginAt BoxTrial.VBox10485.target (floorOfK 4000 10485 BoxTrial.VBox10485.target) :=
  boxMarginAt_mono marginAt_10485 (by decide +kernel)
open private BoxTrial.VBox10486.whole_ok BoxTrial.VBox10486.node_checks BoxTrial.VBox10486.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10486
/-- archive line 10486: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10486 : BoxMarginAt BoxTrial.VBox10486.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10486.whole_ok BoxTrial.VBox10486.node_checks (by decide +kernel)
theorem marginK_10486 : BoxMarginAt BoxTrial.VBox10486.target (floorOfK 4000 10486 BoxTrial.VBox10486.target) :=
  boxMarginAt_mono marginAt_10486 (by decide +kernel)
open private BoxTrial.VBox10489.whole_ok BoxTrial.VBox10489.node_checks BoxTrial.VBox10489.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10489
/-- archive line 10489: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10489 : BoxMarginAt BoxTrial.VBox10489.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10489.whole_ok BoxTrial.VBox10489.node_checks (by decide +kernel)
theorem marginK_10489 : BoxMarginAt BoxTrial.VBox10489.target (floorOfK 4000 10489 BoxTrial.VBox10489.target) :=
  boxMarginAt_mono marginAt_10489 (by decide +kernel)
open private BoxTrial.VBox10490.whole_ok BoxTrial.VBox10490.node_checks BoxTrial.VBox10490.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10490
/-- archive line 10490: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10490 : BoxMarginAt BoxTrial.VBox10490.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10490.whole_ok BoxTrial.VBox10490.node_checks (by decide +kernel)
theorem marginK_10490 : BoxMarginAt BoxTrial.VBox10490.target (floorOfK 4000 10490 BoxTrial.VBox10490.target) :=
  boxMarginAt_mono marginAt_10490 (by decide +kernel)
open private BoxTrial.VBox10492.whole_ok BoxTrial.VBox10492.node_checks BoxTrial.VBox10492.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10492
/-- archive line 10492: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10492 : BoxMarginAt BoxTrial.VBox10492.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10492.whole_ok BoxTrial.VBox10492.node_checks (by decide +kernel)
theorem marginK_10492 : BoxMarginAt BoxTrial.VBox10492.target (floorOfK 4000 10492 BoxTrial.VBox10492.target) :=
  boxMarginAt_mono marginAt_10492 (by decide +kernel)
open private BoxTrial.VBox10497.whole_ok BoxTrial.VBox10497.node_checks BoxTrial.VBox10497.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10497
/-- archive line 10497: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10497 : BoxMarginAt BoxTrial.VBox10497.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10497.whole_ok BoxTrial.VBox10497.node_checks (by decide +kernel)
theorem marginK_10497 : BoxMarginAt BoxTrial.VBox10497.target (floorOfK 4000 10497 BoxTrial.VBox10497.target) :=
  boxMarginAt_mono marginAt_10497 (by decide +kernel)
open private BoxTrial.VBox10498.whole_ok BoxTrial.VBox10498.node_checks BoxTrial.VBox10498.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10498
/-- archive line 10498: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10498 : BoxMarginAt BoxTrial.VBox10498.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10498.whole_ok BoxTrial.VBox10498.node_checks (by decide +kernel)
theorem marginK_10498 : BoxMarginAt BoxTrial.VBox10498.target (floorOfK 4000 10498 BoxTrial.VBox10498.target) :=
  boxMarginAt_mono marginAt_10498 (by decide +kernel)
open private BoxTrial.VBox10500.whole_ok BoxTrial.VBox10500.node_checks BoxTrial.VBox10500.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10500
/-- archive line 10500: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10500 : BoxMarginAt BoxTrial.VBox10500.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10500.whole_ok BoxTrial.VBox10500.node_checks (by decide +kernel)
theorem marginK_10500 : BoxMarginAt BoxTrial.VBox10500.target (floorOfK 4000 10500 BoxTrial.VBox10500.target) :=
  boxMarginAt_mono marginAt_10500 (by decide +kernel)
open private BoxTrial.VBox10512.whole_ok BoxTrial.VBox10512.node_checks BoxTrial.VBox10512.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10512
/-- archive line 10512: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10512 : BoxMarginAt BoxTrial.VBox10512.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10512.whole_ok BoxTrial.VBox10512.node_checks (by decide +kernel)
theorem marginK_10512 : BoxMarginAt BoxTrial.VBox10512.target (floorOfK 4000 10512 BoxTrial.VBox10512.target) :=
  boxMarginAt_mono marginAt_10512 (by decide +kernel)
open private BoxTrial.VBox10514.whole_ok BoxTrial.VBox10514.node_checks BoxTrial.VBox10514.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10514
/-- archive line 10514: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10514 : BoxMarginAt BoxTrial.VBox10514.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10514.whole_ok BoxTrial.VBox10514.node_checks (by decide +kernel)
theorem marginK_10514 : BoxMarginAt BoxTrial.VBox10514.target (floorOfK 4000 10514 BoxTrial.VBox10514.target) :=
  boxMarginAt_mono marginAt_10514 (by decide +kernel)
open private BoxTrial.VBox10515.whole_ok BoxTrial.VBox10515.node_checks BoxTrial.VBox10515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10515
/-- archive line 10515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10515 : BoxMarginAt BoxTrial.VBox10515.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10515.whole_ok BoxTrial.VBox10515.node_checks (by decide +kernel)
theorem marginK_10515 : BoxMarginAt BoxTrial.VBox10515.target (floorOfK 4000 10515 BoxTrial.VBox10515.target) :=
  boxMarginAt_mono marginAt_10515 (by decide +kernel)
open private BoxTrial.VBox10517.whole_ok BoxTrial.VBox10517.node_checks BoxTrial.VBox10517.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10517
/-- archive line 10517: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10517 : BoxMarginAt BoxTrial.VBox10517.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10517.whole_ok BoxTrial.VBox10517.node_checks (by decide +kernel)
theorem marginK_10517 : BoxMarginAt BoxTrial.VBox10517.target (floorOfK 4000 10517 BoxTrial.VBox10517.target) :=
  boxMarginAt_mono marginAt_10517 (by decide +kernel)
open private BoxTrial.VBox10519.whole_ok BoxTrial.VBox10519.node_checks BoxTrial.VBox10519.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10519
/-- archive line 10519: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10519 : BoxMarginAt BoxTrial.VBox10519.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10519.whole_ok BoxTrial.VBox10519.node_checks (by decide +kernel)
theorem marginK_10519 : BoxMarginAt BoxTrial.VBox10519.target (floorOfK 4000 10519 BoxTrial.VBox10519.target) :=
  boxMarginAt_mono marginAt_10519 (by decide +kernel)
open private BoxTrial.VBox10520.whole_ok BoxTrial.VBox10520.node_checks BoxTrial.VBox10520.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10520
/-- archive line 10520: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10520 : BoxMarginAt BoxTrial.VBox10520.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10520.whole_ok BoxTrial.VBox10520.node_checks (by decide +kernel)
theorem marginK_10520 : BoxMarginAt BoxTrial.VBox10520.target (floorOfK 4000 10520 BoxTrial.VBox10520.target) :=
  boxMarginAt_mono marginAt_10520 (by decide +kernel)
open private BoxTrial.VBox10524.whole_ok BoxTrial.VBox10524.node_checks BoxTrial.VBox10524.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10524
/-- archive line 10524: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10524 : BoxMarginAt BoxTrial.VBox10524.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10524.whole_ok BoxTrial.VBox10524.node_checks (by decide +kernel)
theorem marginK_10524 : BoxMarginAt BoxTrial.VBox10524.target (floorOfK 4000 10524 BoxTrial.VBox10524.target) :=
  boxMarginAt_mono marginAt_10524 (by decide +kernel)
open private BoxTrial.VBox10525.whole_ok BoxTrial.VBox10525.node_checks BoxTrial.VBox10525.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10525
/-- archive line 10525: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10525 : BoxMarginAt BoxTrial.VBox10525.target (19/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10525.whole_ok BoxTrial.VBox10525.node_checks (by decide +kernel)
theorem marginK_10525 : BoxMarginAt BoxTrial.VBox10525.target (floorOfK 4000 10525 BoxTrial.VBox10525.target) :=
  boxMarginAt_mono marginAt_10525 (by decide +kernel)
open private BoxTrial.VBox10527.whole_ok BoxTrial.VBox10527.node_checks BoxTrial.VBox10527.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10527
/-- archive line 10527: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10527 : BoxMarginAt BoxTrial.VBox10527.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10527.whole_ok BoxTrial.VBox10527.node_checks (by decide +kernel)
theorem marginK_10527 : BoxMarginAt BoxTrial.VBox10527.target (floorOfK 4000 10527 BoxTrial.VBox10527.target) :=
  boxMarginAt_mono marginAt_10527 (by decide +kernel)
open private BoxTrial.VBox10528.whole_ok BoxTrial.VBox10528.node_checks BoxTrial.VBox10528.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10528
/-- archive line 10528: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10528 : BoxMarginAt BoxTrial.VBox10528.target (27/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10528.whole_ok BoxTrial.VBox10528.node_checks (by decide +kernel)
theorem marginK_10528 : BoxMarginAt BoxTrial.VBox10528.target (floorOfK 4000 10528 BoxTrial.VBox10528.target) :=
  boxMarginAt_mono marginAt_10528 (by decide +kernel)
open private BoxTrial.VBox10531.whole_ok BoxTrial.VBox10531.node_checks BoxTrial.VBox10531.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10531
/-- archive line 10531: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10531 : BoxMarginAt BoxTrial.VBox10531.target (53/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10531.whole_ok BoxTrial.VBox10531.node_checks (by decide +kernel)
theorem marginK_10531 : BoxMarginAt BoxTrial.VBox10531.target (floorOfK 4000 10531 BoxTrial.VBox10531.target) :=
  boxMarginAt_mono marginAt_10531 (by decide +kernel)
open private BoxTrial.VBox10536.whole_ok BoxTrial.VBox10536.node_checks BoxTrial.VBox10536.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10536
/-- archive line 10536: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10536 : BoxMarginAt BoxTrial.VBox10536.target (57/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10536.whole_ok BoxTrial.VBox10536.node_checks (by decide +kernel)
theorem marginK_10536 : BoxMarginAt BoxTrial.VBox10536.target (floorOfK 4000 10536 BoxTrial.VBox10536.target) :=
  boxMarginAt_mono marginAt_10536 (by decide +kernel)
open private BoxTrial.VBox10544.whole_ok BoxTrial.VBox10544.node_checks BoxTrial.VBox10544.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10544
/-- archive line 10544: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10544 : BoxMarginAt BoxTrial.VBox10544.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10544.whole_ok BoxTrial.VBox10544.node_checks (by decide +kernel)
theorem marginK_10544 : BoxMarginAt BoxTrial.VBox10544.target (floorOfK 4000 10544 BoxTrial.VBox10544.target) :=
  boxMarginAt_mono marginAt_10544 (by decide +kernel)
open private BoxTrial.VBox10545.whole_ok BoxTrial.VBox10545.node_checks BoxTrial.VBox10545.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10545
/-- archive line 10545: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10545 : BoxMarginAt BoxTrial.VBox10545.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10545.whole_ok BoxTrial.VBox10545.node_checks (by decide +kernel)
theorem marginK_10545 : BoxMarginAt BoxTrial.VBox10545.target (floorOfK 4000 10545 BoxTrial.VBox10545.target) :=
  boxMarginAt_mono marginAt_10545 (by decide +kernel)
open private BoxTrial.VBox10547.whole_ok BoxTrial.VBox10547.node_checks BoxTrial.VBox10547.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10547
/-- archive line 10547: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10547 : BoxMarginAt BoxTrial.VBox10547.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10547.whole_ok BoxTrial.VBox10547.node_checks (by decide +kernel)
theorem marginK_10547 : BoxMarginAt BoxTrial.VBox10547.target (floorOfK 4000 10547 BoxTrial.VBox10547.target) :=
  boxMarginAt_mono marginAt_10547 (by decide +kernel)
open private BoxTrial.VBox10548.whole_ok BoxTrial.VBox10548.node_checks BoxTrial.VBox10548.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10548
/-- archive line 10548: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10548 : BoxMarginAt BoxTrial.VBox10548.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10548.whole_ok BoxTrial.VBox10548.node_checks (by decide +kernel)
theorem marginK_10548 : BoxMarginAt BoxTrial.VBox10548.target (floorOfK 4000 10548 BoxTrial.VBox10548.target) :=
  boxMarginAt_mono marginAt_10548 (by decide +kernel)
open private BoxTrial.VBox10551.whole_ok BoxTrial.VBox10551.node_checks BoxTrial.VBox10551.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10551
/-- archive line 10551: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10551 : BoxMarginAt BoxTrial.VBox10551.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10551.whole_ok BoxTrial.VBox10551.node_checks (by decide +kernel)
theorem marginK_10551 : BoxMarginAt BoxTrial.VBox10551.target (floorOfK 4000 10551 BoxTrial.VBox10551.target) :=
  boxMarginAt_mono marginAt_10551 (by decide +kernel)
open private BoxTrial.VBox10552.whole_ok BoxTrial.VBox10552.node_checks BoxTrial.VBox10552.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10552
/-- archive line 10552: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10552 : BoxMarginAt BoxTrial.VBox10552.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10552.whole_ok BoxTrial.VBox10552.node_checks (by decide +kernel)
theorem marginK_10552 : BoxMarginAt BoxTrial.VBox10552.target (floorOfK 4000 10552 BoxTrial.VBox10552.target) :=
  boxMarginAt_mono marginAt_10552 (by decide +kernel)
open private BoxTrial.VBox10554.whole_ok BoxTrial.VBox10554.node_checks BoxTrial.VBox10554.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10554
/-- archive line 10554: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10554 : BoxMarginAt BoxTrial.VBox10554.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10554.whole_ok BoxTrial.VBox10554.node_checks (by decide +kernel)
theorem marginK_10554 : BoxMarginAt BoxTrial.VBox10554.target (floorOfK 4000 10554 BoxTrial.VBox10554.target) :=
  boxMarginAt_mono marginAt_10554 (by decide +kernel)
open private BoxTrial.VBox10555.whole_ok BoxTrial.VBox10555.node_checks BoxTrial.VBox10555.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10555
/-- archive line 10555: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10555 : BoxMarginAt BoxTrial.VBox10555.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10555.whole_ok BoxTrial.VBox10555.node_checks (by decide +kernel)
theorem marginK_10555 : BoxMarginAt BoxTrial.VBox10555.target (floorOfK 4000 10555 BoxTrial.VBox10555.target) :=
  boxMarginAt_mono marginAt_10555 (by decide +kernel)
open private BoxTrial.VBox10559.whole_ok BoxTrial.VBox10559.node_checks BoxTrial.VBox10559.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10559
/-- archive line 10559: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10559 : BoxMarginAt BoxTrial.VBox10559.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10559.whole_ok BoxTrial.VBox10559.node_checks (by decide +kernel)
theorem marginK_10559 : BoxMarginAt BoxTrial.VBox10559.target (floorOfK 4000 10559 BoxTrial.VBox10559.target) :=
  boxMarginAt_mono marginAt_10559 (by decide +kernel)
open private BoxTrial.VBox10560.whole_ok BoxTrial.VBox10560.node_checks BoxTrial.VBox10560.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10560
/-- archive line 10560: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10560 : BoxMarginAt BoxTrial.VBox10560.target (19/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10560.whole_ok BoxTrial.VBox10560.node_checks (by decide +kernel)
theorem marginK_10560 : BoxMarginAt BoxTrial.VBox10560.target (floorOfK 4000 10560 BoxTrial.VBox10560.target) :=
  boxMarginAt_mono marginAt_10560 (by decide +kernel)
open private BoxTrial.VBox10562.whole_ok BoxTrial.VBox10562.node_checks BoxTrial.VBox10562.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10562
/-- archive line 10562: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10562 : BoxMarginAt BoxTrial.VBox10562.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10562.whole_ok BoxTrial.VBox10562.node_checks (by decide +kernel)
theorem marginK_10562 : BoxMarginAt BoxTrial.VBox10562.target (floorOfK 4000 10562 BoxTrial.VBox10562.target) :=
  boxMarginAt_mono marginAt_10562 (by decide +kernel)
open private BoxTrial.VBox10563.whole_ok BoxTrial.VBox10563.node_checks BoxTrial.VBox10563.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10563
/-- archive line 10563: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10563 : BoxMarginAt BoxTrial.VBox10563.target (21/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10563.whole_ok BoxTrial.VBox10563.node_checks (by decide +kernel)
theorem marginK_10563 : BoxMarginAt BoxTrial.VBox10563.target (floorOfK 4000 10563 BoxTrial.VBox10563.target) :=
  boxMarginAt_mono marginAt_10563 (by decide +kernel)
open private BoxTrial.VBox10566.whole_ok BoxTrial.VBox10566.node_checks BoxTrial.VBox10566.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10566
/-- archive line 10566: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10566 : BoxMarginAt BoxTrial.VBox10566.target (3/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10566.whole_ok BoxTrial.VBox10566.node_checks (by decide +kernel)
theorem marginK_10566 : BoxMarginAt BoxTrial.VBox10566.target (floorOfK 4000 10566 BoxTrial.VBox10566.target) :=
  boxMarginAt_mono marginAt_10566 (by decide +kernel)
open private BoxTrial.VBox10568.whole_ok BoxTrial.VBox10568.node_checks BoxTrial.VBox10568.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10568
/-- archive line 10568: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10568 : BoxMarginAt BoxTrial.VBox10568.target (1/62500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10568.whole_ok BoxTrial.VBox10568.node_checks (by decide +kernel)
theorem marginK_10568 : BoxMarginAt BoxTrial.VBox10568.target (floorOfK 4000 10568 BoxTrial.VBox10568.target) :=
  boxMarginAt_mono marginAt_10568 (by decide +kernel)
open private BoxTrial.VBox10571.whole_ok BoxTrial.VBox10571.node_checks BoxTrial.VBox10571.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10571
/-- archive line 10571: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10571 : BoxMarginAt BoxTrial.VBox10571.target (27/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10571.whole_ok BoxTrial.VBox10571.node_checks (by decide +kernel)
theorem marginK_10571 : BoxMarginAt BoxTrial.VBox10571.target (floorOfK 4000 10571 BoxTrial.VBox10571.target) :=
  boxMarginAt_mono marginAt_10571 (by decide +kernel)
open private BoxTrial.VBox10573.whole_ok BoxTrial.VBox10573.node_checks BoxTrial.VBox10573.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10573
/-- archive line 10573: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10573 : BoxMarginAt BoxTrial.VBox10573.target (17/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10573.whole_ok BoxTrial.VBox10573.node_checks (by decide +kernel)
theorem marginK_10573 : BoxMarginAt BoxTrial.VBox10573.target (floorOfK 4000 10573 BoxTrial.VBox10573.target) :=
  boxMarginAt_mono marginAt_10573 (by decide +kernel)
open private BoxTrial.VBox10580.whole_ok BoxTrial.VBox10580.node_checks BoxTrial.VBox10580.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10580
/-- archive line 10580: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10580 : BoxMarginAt BoxTrial.VBox10580.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10580.whole_ok BoxTrial.VBox10580.node_checks (by decide +kernel)
theorem marginK_10580 : BoxMarginAt BoxTrial.VBox10580.target (floorOfK 4000 10580 BoxTrial.VBox10580.target) :=
  boxMarginAt_mono marginAt_10580 (by decide +kernel)
end BoxTrial.VAt_c076
