import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8451
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8452
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8454
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8456
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8457
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8463
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8467
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8468
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8471
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8476
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8477
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8480
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8481
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8483
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8484
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8489
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8491
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8492
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8495
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8496
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8498
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8499
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8503
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8504
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8507
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8508
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8510
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8511
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8515
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8516
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8518
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8519
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8522
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8523
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8525
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8526
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8532
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8533
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8535
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8536
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8539
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8540
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8542
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8543
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8547
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8548
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8550
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8552
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8553
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8556
namespace BoxTrial.VAt_c061
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox8451.whole_ok BoxTrial.VBox8451.node_checks BoxTrial.VBox8451.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8451
/-- archive line 8451: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8451 : BoxMarginAt BoxTrial.VBox8451.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8451.whole_ok BoxTrial.VBox8451.node_checks (by decide +kernel)
theorem marginK_8451 : BoxMarginAt BoxTrial.VBox8451.target (floorOfK 4000 8451 BoxTrial.VBox8451.target) :=
  boxMarginAt_mono marginAt_8451 (by decide +kernel)
open private BoxTrial.VBox8452.whole_ok BoxTrial.VBox8452.node_checks BoxTrial.VBox8452.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8452
/-- archive line 8452: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8452 : BoxMarginAt BoxTrial.VBox8452.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8452.whole_ok BoxTrial.VBox8452.node_checks (by decide +kernel)
theorem marginK_8452 : BoxMarginAt BoxTrial.VBox8452.target (floorOfK 4000 8452 BoxTrial.VBox8452.target) :=
  boxMarginAt_mono marginAt_8452 (by decide +kernel)
open private BoxTrial.VBox8454.whole_ok BoxTrial.VBox8454.node_checks BoxTrial.VBox8454.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8454
/-- archive line 8454: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8454 : BoxMarginAt BoxTrial.VBox8454.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8454.whole_ok BoxTrial.VBox8454.node_checks (by decide +kernel)
theorem marginK_8454 : BoxMarginAt BoxTrial.VBox8454.target (floorOfK 4000 8454 BoxTrial.VBox8454.target) :=
  boxMarginAt_mono marginAt_8454 (by decide +kernel)
open private BoxTrial.VBox8456.whole_ok BoxTrial.VBox8456.node_checks BoxTrial.VBox8456.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8456
/-- archive line 8456: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8456 : BoxMarginAt BoxTrial.VBox8456.target (79/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8456.whole_ok BoxTrial.VBox8456.node_checks (by decide +kernel)
theorem marginK_8456 : BoxMarginAt BoxTrial.VBox8456.target (floorOfK 4000 8456 BoxTrial.VBox8456.target) :=
  boxMarginAt_mono marginAt_8456 (by decide +kernel)
open private BoxTrial.VBox8457.whole_ok BoxTrial.VBox8457.node_checks BoxTrial.VBox8457.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8457
/-- archive line 8457: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8457 : BoxMarginAt BoxTrial.VBox8457.target (47/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8457.whole_ok BoxTrial.VBox8457.node_checks (by decide +kernel)
theorem marginK_8457 : BoxMarginAt BoxTrial.VBox8457.target (floorOfK 4000 8457 BoxTrial.VBox8457.target) :=
  boxMarginAt_mono marginAt_8457 (by decide +kernel)
open private BoxTrial.VBox8463.whole_ok BoxTrial.VBox8463.node_checks BoxTrial.VBox8463.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8463
/-- archive line 8463: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8463 : BoxMarginAt BoxTrial.VBox8463.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8463.whole_ok BoxTrial.VBox8463.node_checks (by decide +kernel)
theorem marginK_8463 : BoxMarginAt BoxTrial.VBox8463.target (floorOfK 4000 8463 BoxTrial.VBox8463.target) :=
  boxMarginAt_mono marginAt_8463 (by decide +kernel)
open private BoxTrial.VBox8467.whole_ok BoxTrial.VBox8467.node_checks BoxTrial.VBox8467.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8467
/-- archive line 8467: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8467 : BoxMarginAt BoxTrial.VBox8467.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8467.whole_ok BoxTrial.VBox8467.node_checks (by decide +kernel)
theorem marginK_8467 : BoxMarginAt BoxTrial.VBox8467.target (floorOfK 4000 8467 BoxTrial.VBox8467.target) :=
  boxMarginAt_mono marginAt_8467 (by decide +kernel)
open private BoxTrial.VBox8468.whole_ok BoxTrial.VBox8468.node_checks BoxTrial.VBox8468.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8468
/-- archive line 8468: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8468 : BoxMarginAt BoxTrial.VBox8468.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8468.whole_ok BoxTrial.VBox8468.node_checks (by decide +kernel)
theorem marginK_8468 : BoxMarginAt BoxTrial.VBox8468.target (floorOfK 4000 8468 BoxTrial.VBox8468.target) :=
  boxMarginAt_mono marginAt_8468 (by decide +kernel)
open private BoxTrial.VBox8471.whole_ok BoxTrial.VBox8471.node_checks BoxTrial.VBox8471.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8471
/-- archive line 8471: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8471 : BoxMarginAt BoxTrial.VBox8471.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8471.whole_ok BoxTrial.VBox8471.node_checks (by decide +kernel)
theorem marginK_8471 : BoxMarginAt BoxTrial.VBox8471.target (floorOfK 4000 8471 BoxTrial.VBox8471.target) :=
  boxMarginAt_mono marginAt_8471 (by decide +kernel)
open private BoxTrial.VBox8476.whole_ok BoxTrial.VBox8476.node_checks BoxTrial.VBox8476.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8476
/-- archive line 8476: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8476 : BoxMarginAt BoxTrial.VBox8476.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8476.whole_ok BoxTrial.VBox8476.node_checks (by decide +kernel)
theorem marginK_8476 : BoxMarginAt BoxTrial.VBox8476.target (floorOfK 4000 8476 BoxTrial.VBox8476.target) :=
  boxMarginAt_mono marginAt_8476 (by decide +kernel)
open private BoxTrial.VBox8477.whole_ok BoxTrial.VBox8477.node_checks BoxTrial.VBox8477.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8477
/-- archive line 8477: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8477 : BoxMarginAt BoxTrial.VBox8477.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8477.whole_ok BoxTrial.VBox8477.node_checks (by decide +kernel)
theorem marginK_8477 : BoxMarginAt BoxTrial.VBox8477.target (floorOfK 4000 8477 BoxTrial.VBox8477.target) :=
  boxMarginAt_mono marginAt_8477 (by decide +kernel)
open private BoxTrial.VBox8480.whole_ok BoxTrial.VBox8480.node_checks BoxTrial.VBox8480.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8480
/-- archive line 8480: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8480 : BoxMarginAt BoxTrial.VBox8480.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8480.whole_ok BoxTrial.VBox8480.node_checks (by decide +kernel)
theorem marginK_8480 : BoxMarginAt BoxTrial.VBox8480.target (floorOfK 4000 8480 BoxTrial.VBox8480.target) :=
  boxMarginAt_mono marginAt_8480 (by decide +kernel)
open private BoxTrial.VBox8481.whole_ok BoxTrial.VBox8481.node_checks BoxTrial.VBox8481.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8481
/-- archive line 8481: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8481 : BoxMarginAt BoxTrial.VBox8481.target (11/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8481.whole_ok BoxTrial.VBox8481.node_checks (by decide +kernel)
theorem marginK_8481 : BoxMarginAt BoxTrial.VBox8481.target (floorOfK 4000 8481 BoxTrial.VBox8481.target) :=
  boxMarginAt_mono marginAt_8481 (by decide +kernel)
open private BoxTrial.VBox8483.whole_ok BoxTrial.VBox8483.node_checks BoxTrial.VBox8483.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8483
/-- archive line 8483: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8483 : BoxMarginAt BoxTrial.VBox8483.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8483.whole_ok BoxTrial.VBox8483.node_checks (by decide +kernel)
theorem marginK_8483 : BoxMarginAt BoxTrial.VBox8483.target (floorOfK 4000 8483 BoxTrial.VBox8483.target) :=
  boxMarginAt_mono marginAt_8483 (by decide +kernel)
open private BoxTrial.VBox8484.whole_ok BoxTrial.VBox8484.node_checks BoxTrial.VBox8484.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8484
/-- archive line 8484: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8484 : BoxMarginAt BoxTrial.VBox8484.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8484.whole_ok BoxTrial.VBox8484.node_checks (by decide +kernel)
theorem marginK_8484 : BoxMarginAt BoxTrial.VBox8484.target (floorOfK 4000 8484 BoxTrial.VBox8484.target) :=
  boxMarginAt_mono marginAt_8484 (by decide +kernel)
open private BoxTrial.VBox8489.whole_ok BoxTrial.VBox8489.node_checks BoxTrial.VBox8489.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8489
/-- archive line 8489: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8489 : BoxMarginAt BoxTrial.VBox8489.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8489.whole_ok BoxTrial.VBox8489.node_checks (by decide +kernel)
theorem marginK_8489 : BoxMarginAt BoxTrial.VBox8489.target (floorOfK 4000 8489 BoxTrial.VBox8489.target) :=
  boxMarginAt_mono marginAt_8489 (by decide +kernel)
open private BoxTrial.VBox8491.whole_ok BoxTrial.VBox8491.node_checks BoxTrial.VBox8491.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8491
/-- archive line 8491: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8491 : BoxMarginAt BoxTrial.VBox8491.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8491.whole_ok BoxTrial.VBox8491.node_checks (by decide +kernel)
theorem marginK_8491 : BoxMarginAt BoxTrial.VBox8491.target (floorOfK 4000 8491 BoxTrial.VBox8491.target) :=
  boxMarginAt_mono marginAt_8491 (by decide +kernel)
open private BoxTrial.VBox8492.whole_ok BoxTrial.VBox8492.node_checks BoxTrial.VBox8492.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8492
/-- archive line 8492: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8492 : BoxMarginAt BoxTrial.VBox8492.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8492.whole_ok BoxTrial.VBox8492.node_checks (by decide +kernel)
theorem marginK_8492 : BoxMarginAt BoxTrial.VBox8492.target (floorOfK 4000 8492 BoxTrial.VBox8492.target) :=
  boxMarginAt_mono marginAt_8492 (by decide +kernel)
open private BoxTrial.VBox8495.whole_ok BoxTrial.VBox8495.node_checks BoxTrial.VBox8495.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8495
/-- archive line 8495: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8495 : BoxMarginAt BoxTrial.VBox8495.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8495.whole_ok BoxTrial.VBox8495.node_checks (by decide +kernel)
theorem marginK_8495 : BoxMarginAt BoxTrial.VBox8495.target (floorOfK 4000 8495 BoxTrial.VBox8495.target) :=
  boxMarginAt_mono marginAt_8495 (by decide +kernel)
open private BoxTrial.VBox8496.whole_ok BoxTrial.VBox8496.node_checks BoxTrial.VBox8496.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8496
/-- archive line 8496: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8496 : BoxMarginAt BoxTrial.VBox8496.target (59/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8496.whole_ok BoxTrial.VBox8496.node_checks (by decide +kernel)
theorem marginK_8496 : BoxMarginAt BoxTrial.VBox8496.target (floorOfK 4000 8496 BoxTrial.VBox8496.target) :=
  boxMarginAt_mono marginAt_8496 (by decide +kernel)
open private BoxTrial.VBox8498.whole_ok BoxTrial.VBox8498.node_checks BoxTrial.VBox8498.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8498
/-- archive line 8498: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8498 : BoxMarginAt BoxTrial.VBox8498.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8498.whole_ok BoxTrial.VBox8498.node_checks (by decide +kernel)
theorem marginK_8498 : BoxMarginAt BoxTrial.VBox8498.target (floorOfK 4000 8498 BoxTrial.VBox8498.target) :=
  boxMarginAt_mono marginAt_8498 (by decide +kernel)
open private BoxTrial.VBox8499.whole_ok BoxTrial.VBox8499.node_checks BoxTrial.VBox8499.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8499
/-- archive line 8499: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8499 : BoxMarginAt BoxTrial.VBox8499.target (3/31250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8499.whole_ok BoxTrial.VBox8499.node_checks (by decide +kernel)
theorem marginK_8499 : BoxMarginAt BoxTrial.VBox8499.target (floorOfK 4000 8499 BoxTrial.VBox8499.target) :=
  boxMarginAt_mono marginAt_8499 (by decide +kernel)
open private BoxTrial.VBox8503.whole_ok BoxTrial.VBox8503.node_checks BoxTrial.VBox8503.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8503
/-- archive line 8503: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8503 : BoxMarginAt BoxTrial.VBox8503.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8503.whole_ok BoxTrial.VBox8503.node_checks (by decide +kernel)
theorem marginK_8503 : BoxMarginAt BoxTrial.VBox8503.target (floorOfK 4000 8503 BoxTrial.VBox8503.target) :=
  boxMarginAt_mono marginAt_8503 (by decide +kernel)
open private BoxTrial.VBox8504.whole_ok BoxTrial.VBox8504.node_checks BoxTrial.VBox8504.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8504
/-- archive line 8504: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8504 : BoxMarginAt BoxTrial.VBox8504.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8504.whole_ok BoxTrial.VBox8504.node_checks (by decide +kernel)
theorem marginK_8504 : BoxMarginAt BoxTrial.VBox8504.target (floorOfK 4000 8504 BoxTrial.VBox8504.target) :=
  boxMarginAt_mono marginAt_8504 (by decide +kernel)
open private BoxTrial.VBox8507.whole_ok BoxTrial.VBox8507.node_checks BoxTrial.VBox8507.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8507
/-- archive line 8507: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8507 : BoxMarginAt BoxTrial.VBox8507.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8507.whole_ok BoxTrial.VBox8507.node_checks (by decide +kernel)
theorem marginK_8507 : BoxMarginAt BoxTrial.VBox8507.target (floorOfK 4000 8507 BoxTrial.VBox8507.target) :=
  boxMarginAt_mono marginAt_8507 (by decide +kernel)
open private BoxTrial.VBox8508.whole_ok BoxTrial.VBox8508.node_checks BoxTrial.VBox8508.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8508
/-- archive line 8508: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8508 : BoxMarginAt BoxTrial.VBox8508.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8508.whole_ok BoxTrial.VBox8508.node_checks (by decide +kernel)
theorem marginK_8508 : BoxMarginAt BoxTrial.VBox8508.target (floorOfK 4000 8508 BoxTrial.VBox8508.target) :=
  boxMarginAt_mono marginAt_8508 (by decide +kernel)
open private BoxTrial.VBox8510.whole_ok BoxTrial.VBox8510.node_checks BoxTrial.VBox8510.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8510
/-- archive line 8510: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8510 : BoxMarginAt BoxTrial.VBox8510.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8510.whole_ok BoxTrial.VBox8510.node_checks (by decide +kernel)
theorem marginK_8510 : BoxMarginAt BoxTrial.VBox8510.target (floorOfK 4000 8510 BoxTrial.VBox8510.target) :=
  boxMarginAt_mono marginAt_8510 (by decide +kernel)
open private BoxTrial.VBox8511.whole_ok BoxTrial.VBox8511.node_checks BoxTrial.VBox8511.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8511
/-- archive line 8511: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8511 : BoxMarginAt BoxTrial.VBox8511.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8511.whole_ok BoxTrial.VBox8511.node_checks (by decide +kernel)
theorem marginK_8511 : BoxMarginAt BoxTrial.VBox8511.target (floorOfK 4000 8511 BoxTrial.VBox8511.target) :=
  boxMarginAt_mono marginAt_8511 (by decide +kernel)
open private BoxTrial.VBox8515.whole_ok BoxTrial.VBox8515.node_checks BoxTrial.VBox8515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8515
/-- archive line 8515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8515 : BoxMarginAt BoxTrial.VBox8515.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8515.whole_ok BoxTrial.VBox8515.node_checks (by decide +kernel)
theorem marginK_8515 : BoxMarginAt BoxTrial.VBox8515.target (floorOfK 4000 8515 BoxTrial.VBox8515.target) :=
  boxMarginAt_mono marginAt_8515 (by decide +kernel)
open private BoxTrial.VBox8516.whole_ok BoxTrial.VBox8516.node_checks BoxTrial.VBox8516.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8516
/-- archive line 8516: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8516 : BoxMarginAt BoxTrial.VBox8516.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8516.whole_ok BoxTrial.VBox8516.node_checks (by decide +kernel)
theorem marginK_8516 : BoxMarginAt BoxTrial.VBox8516.target (floorOfK 4000 8516 BoxTrial.VBox8516.target) :=
  boxMarginAt_mono marginAt_8516 (by decide +kernel)
open private BoxTrial.VBox8518.whole_ok BoxTrial.VBox8518.node_checks BoxTrial.VBox8518.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8518
/-- archive line 8518: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8518 : BoxMarginAt BoxTrial.VBox8518.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8518.whole_ok BoxTrial.VBox8518.node_checks (by decide +kernel)
theorem marginK_8518 : BoxMarginAt BoxTrial.VBox8518.target (floorOfK 4000 8518 BoxTrial.VBox8518.target) :=
  boxMarginAt_mono marginAt_8518 (by decide +kernel)
open private BoxTrial.VBox8519.whole_ok BoxTrial.VBox8519.node_checks BoxTrial.VBox8519.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8519
/-- archive line 8519: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8519 : BoxMarginAt BoxTrial.VBox8519.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8519.whole_ok BoxTrial.VBox8519.node_checks (by decide +kernel)
theorem marginK_8519 : BoxMarginAt BoxTrial.VBox8519.target (floorOfK 4000 8519 BoxTrial.VBox8519.target) :=
  boxMarginAt_mono marginAt_8519 (by decide +kernel)
open private BoxTrial.VBox8522.whole_ok BoxTrial.VBox8522.node_checks BoxTrial.VBox8522.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8522
/-- archive line 8522: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8522 : BoxMarginAt BoxTrial.VBox8522.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8522.whole_ok BoxTrial.VBox8522.node_checks (by decide +kernel)
theorem marginK_8522 : BoxMarginAt BoxTrial.VBox8522.target (floorOfK 4000 8522 BoxTrial.VBox8522.target) :=
  boxMarginAt_mono marginAt_8522 (by decide +kernel)
open private BoxTrial.VBox8523.whole_ok BoxTrial.VBox8523.node_checks BoxTrial.VBox8523.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8523
/-- archive line 8523: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8523 : BoxMarginAt BoxTrial.VBox8523.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8523.whole_ok BoxTrial.VBox8523.node_checks (by decide +kernel)
theorem marginK_8523 : BoxMarginAt BoxTrial.VBox8523.target (floorOfK 4000 8523 BoxTrial.VBox8523.target) :=
  boxMarginAt_mono marginAt_8523 (by decide +kernel)
open private BoxTrial.VBox8525.whole_ok BoxTrial.VBox8525.node_checks BoxTrial.VBox8525.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8525
/-- archive line 8525: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8525 : BoxMarginAt BoxTrial.VBox8525.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8525.whole_ok BoxTrial.VBox8525.node_checks (by decide +kernel)
theorem marginK_8525 : BoxMarginAt BoxTrial.VBox8525.target (floorOfK 4000 8525 BoxTrial.VBox8525.target) :=
  boxMarginAt_mono marginAt_8525 (by decide +kernel)
open private BoxTrial.VBox8526.whole_ok BoxTrial.VBox8526.node_checks BoxTrial.VBox8526.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8526
/-- archive line 8526: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8526 : BoxMarginAt BoxTrial.VBox8526.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8526.whole_ok BoxTrial.VBox8526.node_checks (by decide +kernel)
theorem marginK_8526 : BoxMarginAt BoxTrial.VBox8526.target (floorOfK 4000 8526 BoxTrial.VBox8526.target) :=
  boxMarginAt_mono marginAt_8526 (by decide +kernel)
open private BoxTrial.VBox8532.whole_ok BoxTrial.VBox8532.node_checks BoxTrial.VBox8532.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8532
/-- archive line 8532: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8532 : BoxMarginAt BoxTrial.VBox8532.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8532.whole_ok BoxTrial.VBox8532.node_checks (by decide +kernel)
theorem marginK_8532 : BoxMarginAt BoxTrial.VBox8532.target (floorOfK 4000 8532 BoxTrial.VBox8532.target) :=
  boxMarginAt_mono marginAt_8532 (by decide +kernel)
open private BoxTrial.VBox8533.whole_ok BoxTrial.VBox8533.node_checks BoxTrial.VBox8533.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8533
/-- archive line 8533: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8533 : BoxMarginAt BoxTrial.VBox8533.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8533.whole_ok BoxTrial.VBox8533.node_checks (by decide +kernel)
theorem marginK_8533 : BoxMarginAt BoxTrial.VBox8533.target (floorOfK 4000 8533 BoxTrial.VBox8533.target) :=
  boxMarginAt_mono marginAt_8533 (by decide +kernel)
open private BoxTrial.VBox8535.whole_ok BoxTrial.VBox8535.node_checks BoxTrial.VBox8535.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8535
/-- archive line 8535: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8535 : BoxMarginAt BoxTrial.VBox8535.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8535.whole_ok BoxTrial.VBox8535.node_checks (by decide +kernel)
theorem marginK_8535 : BoxMarginAt BoxTrial.VBox8535.target (floorOfK 4000 8535 BoxTrial.VBox8535.target) :=
  boxMarginAt_mono marginAt_8535 (by decide +kernel)
open private BoxTrial.VBox8536.whole_ok BoxTrial.VBox8536.node_checks BoxTrial.VBox8536.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8536
/-- archive line 8536: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8536 : BoxMarginAt BoxTrial.VBox8536.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8536.whole_ok BoxTrial.VBox8536.node_checks (by decide +kernel)
theorem marginK_8536 : BoxMarginAt BoxTrial.VBox8536.target (floorOfK 4000 8536 BoxTrial.VBox8536.target) :=
  boxMarginAt_mono marginAt_8536 (by decide +kernel)
open private BoxTrial.VBox8539.whole_ok BoxTrial.VBox8539.node_checks BoxTrial.VBox8539.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8539
/-- archive line 8539: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8539 : BoxMarginAt BoxTrial.VBox8539.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8539.whole_ok BoxTrial.VBox8539.node_checks (by decide +kernel)
theorem marginK_8539 : BoxMarginAt BoxTrial.VBox8539.target (floorOfK 4000 8539 BoxTrial.VBox8539.target) :=
  boxMarginAt_mono marginAt_8539 (by decide +kernel)
open private BoxTrial.VBox8540.whole_ok BoxTrial.VBox8540.node_checks BoxTrial.VBox8540.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8540
/-- archive line 8540: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8540 : BoxMarginAt BoxTrial.VBox8540.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8540.whole_ok BoxTrial.VBox8540.node_checks (by decide +kernel)
theorem marginK_8540 : BoxMarginAt BoxTrial.VBox8540.target (floorOfK 4000 8540 BoxTrial.VBox8540.target) :=
  boxMarginAt_mono marginAt_8540 (by decide +kernel)
open private BoxTrial.VBox8542.whole_ok BoxTrial.VBox8542.node_checks BoxTrial.VBox8542.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8542
/-- archive line 8542: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8542 : BoxMarginAt BoxTrial.VBox8542.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8542.whole_ok BoxTrial.VBox8542.node_checks (by decide +kernel)
theorem marginK_8542 : BoxMarginAt BoxTrial.VBox8542.target (floorOfK 4000 8542 BoxTrial.VBox8542.target) :=
  boxMarginAt_mono marginAt_8542 (by decide +kernel)
open private BoxTrial.VBox8543.whole_ok BoxTrial.VBox8543.node_checks BoxTrial.VBox8543.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8543
/-- archive line 8543: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8543 : BoxMarginAt BoxTrial.VBox8543.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8543.whole_ok BoxTrial.VBox8543.node_checks (by decide +kernel)
theorem marginK_8543 : BoxMarginAt BoxTrial.VBox8543.target (floorOfK 4000 8543 BoxTrial.VBox8543.target) :=
  boxMarginAt_mono marginAt_8543 (by decide +kernel)
open private BoxTrial.VBox8547.whole_ok BoxTrial.VBox8547.node_checks BoxTrial.VBox8547.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8547
/-- archive line 8547: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8547 : BoxMarginAt BoxTrial.VBox8547.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8547.whole_ok BoxTrial.VBox8547.node_checks (by decide +kernel)
theorem marginK_8547 : BoxMarginAt BoxTrial.VBox8547.target (floorOfK 4000 8547 BoxTrial.VBox8547.target) :=
  boxMarginAt_mono marginAt_8547 (by decide +kernel)
open private BoxTrial.VBox8548.whole_ok BoxTrial.VBox8548.node_checks BoxTrial.VBox8548.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8548
/-- archive line 8548: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8548 : BoxMarginAt BoxTrial.VBox8548.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8548.whole_ok BoxTrial.VBox8548.node_checks (by decide +kernel)
theorem marginK_8548 : BoxMarginAt BoxTrial.VBox8548.target (floorOfK 4000 8548 BoxTrial.VBox8548.target) :=
  boxMarginAt_mono marginAt_8548 (by decide +kernel)
open private BoxTrial.VBox8550.whole_ok BoxTrial.VBox8550.node_checks BoxTrial.VBox8550.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8550
/-- archive line 8550: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8550 : BoxMarginAt BoxTrial.VBox8550.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8550.whole_ok BoxTrial.VBox8550.node_checks (by decide +kernel)
theorem marginK_8550 : BoxMarginAt BoxTrial.VBox8550.target (floorOfK 4000 8550 BoxTrial.VBox8550.target) :=
  boxMarginAt_mono marginAt_8550 (by decide +kernel)
open private BoxTrial.VBox8552.whole_ok BoxTrial.VBox8552.node_checks BoxTrial.VBox8552.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8552
/-- archive line 8552: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8552 : BoxMarginAt BoxTrial.VBox8552.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8552.whole_ok BoxTrial.VBox8552.node_checks (by decide +kernel)
theorem marginK_8552 : BoxMarginAt BoxTrial.VBox8552.target (floorOfK 4000 8552 BoxTrial.VBox8552.target) :=
  boxMarginAt_mono marginAt_8552 (by decide +kernel)
open private BoxTrial.VBox8553.whole_ok BoxTrial.VBox8553.node_checks BoxTrial.VBox8553.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8553
/-- archive line 8553: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8553 : BoxMarginAt BoxTrial.VBox8553.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8553.whole_ok BoxTrial.VBox8553.node_checks (by decide +kernel)
theorem marginK_8553 : BoxMarginAt BoxTrial.VBox8553.target (floorOfK 4000 8553 BoxTrial.VBox8553.target) :=
  boxMarginAt_mono marginAt_8553 (by decide +kernel)
open private BoxTrial.VBox8556.whole_ok BoxTrial.VBox8556.node_checks BoxTrial.VBox8556.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8556
/-- archive line 8556: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8556 : BoxMarginAt BoxTrial.VBox8556.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8556.whole_ok BoxTrial.VBox8556.node_checks (by decide +kernel)
theorem marginK_8556 : BoxMarginAt BoxTrial.VBox8556.target (floorOfK 4000 8556 BoxTrial.VBox8556.target) :=
  boxMarginAt_mono marginAt_8556 (by decide +kernel)
end BoxTrial.VAt_c061
