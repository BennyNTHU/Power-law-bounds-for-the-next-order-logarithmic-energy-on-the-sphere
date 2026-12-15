import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12432
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12435
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12436
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12438
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12443
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12444
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12446
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12459
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12461
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12462
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12465
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12466
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12468
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12469
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12473
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12475
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12476
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12479
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12480
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12482
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12483
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12487
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12488
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12490
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12491
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12494
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12495
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12497
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12498
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12503
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12504
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12506
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12507
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12510
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12511
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12513
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12515
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12516
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12521
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12522
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12524
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12525
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12528
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12529
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12531
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12532
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12536
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12537
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12539
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12540
namespace BoxTrial.VAt_c085
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox12432.whole_ok BoxTrial.VBox12432.node_checks BoxTrial.VBox12432.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12432
/-- archive line 12432: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12432 : BoxMarginAt BoxTrial.VBox12432.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12432.whole_ok BoxTrial.VBox12432.node_checks (by decide +kernel)
theorem marginK_12432 : BoxMarginAt BoxTrial.VBox12432.target (floorOfK 4000 12432 BoxTrial.VBox12432.target) :=
  boxMarginAt_mono marginAt_12432 (by decide +kernel)
open private BoxTrial.VBox12435.whole_ok BoxTrial.VBox12435.node_checks BoxTrial.VBox12435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12435
/-- archive line 12435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12435 : BoxMarginAt BoxTrial.VBox12435.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12435.whole_ok BoxTrial.VBox12435.node_checks (by decide +kernel)
theorem marginK_12435 : BoxMarginAt BoxTrial.VBox12435.target (floorOfK 4000 12435 BoxTrial.VBox12435.target) :=
  boxMarginAt_mono marginAt_12435 (by decide +kernel)
open private BoxTrial.VBox12436.whole_ok BoxTrial.VBox12436.node_checks BoxTrial.VBox12436.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12436
/-- archive line 12436: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12436 : BoxMarginAt BoxTrial.VBox12436.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12436.whole_ok BoxTrial.VBox12436.node_checks (by decide +kernel)
theorem marginK_12436 : BoxMarginAt BoxTrial.VBox12436.target (floorOfK 4000 12436 BoxTrial.VBox12436.target) :=
  boxMarginAt_mono marginAt_12436 (by decide +kernel)
open private BoxTrial.VBox12438.whole_ok BoxTrial.VBox12438.node_checks BoxTrial.VBox12438.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12438
/-- archive line 12438: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12438 : BoxMarginAt BoxTrial.VBox12438.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12438.whole_ok BoxTrial.VBox12438.node_checks (by decide +kernel)
theorem marginK_12438 : BoxMarginAt BoxTrial.VBox12438.target (floorOfK 4000 12438 BoxTrial.VBox12438.target) :=
  boxMarginAt_mono marginAt_12438 (by decide +kernel)
open private BoxTrial.VBox12443.whole_ok BoxTrial.VBox12443.node_checks BoxTrial.VBox12443.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12443
/-- archive line 12443: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12443 : BoxMarginAt BoxTrial.VBox12443.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12443.whole_ok BoxTrial.VBox12443.node_checks (by decide +kernel)
theorem marginK_12443 : BoxMarginAt BoxTrial.VBox12443.target (floorOfK 4000 12443 BoxTrial.VBox12443.target) :=
  boxMarginAt_mono marginAt_12443 (by decide +kernel)
open private BoxTrial.VBox12444.whole_ok BoxTrial.VBox12444.node_checks BoxTrial.VBox12444.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12444
/-- archive line 12444: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12444 : BoxMarginAt BoxTrial.VBox12444.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12444.whole_ok BoxTrial.VBox12444.node_checks (by decide +kernel)
theorem marginK_12444 : BoxMarginAt BoxTrial.VBox12444.target (floorOfK 4000 12444 BoxTrial.VBox12444.target) :=
  boxMarginAt_mono marginAt_12444 (by decide +kernel)
open private BoxTrial.VBox12446.whole_ok BoxTrial.VBox12446.node_checks BoxTrial.VBox12446.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12446
/-- archive line 12446: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12446 : BoxMarginAt BoxTrial.VBox12446.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12446.whole_ok BoxTrial.VBox12446.node_checks (by decide +kernel)
theorem marginK_12446 : BoxMarginAt BoxTrial.VBox12446.target (floorOfK 4000 12446 BoxTrial.VBox12446.target) :=
  boxMarginAt_mono marginAt_12446 (by decide +kernel)
open private BoxTrial.VBox12459.whole_ok BoxTrial.VBox12459.node_checks BoxTrial.VBox12459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12459
/-- archive line 12459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12459 : BoxMarginAt BoxTrial.VBox12459.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12459.whole_ok BoxTrial.VBox12459.node_checks (by decide +kernel)
theorem marginK_12459 : BoxMarginAt BoxTrial.VBox12459.target (floorOfK 4000 12459 BoxTrial.VBox12459.target) :=
  boxMarginAt_mono marginAt_12459 (by decide +kernel)
open private BoxTrial.VBox12461.whole_ok BoxTrial.VBox12461.node_checks BoxTrial.VBox12461.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12461
/-- archive line 12461: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12461 : BoxMarginAt BoxTrial.VBox12461.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12461.whole_ok BoxTrial.VBox12461.node_checks (by decide +kernel)
theorem marginK_12461 : BoxMarginAt BoxTrial.VBox12461.target (floorOfK 4000 12461 BoxTrial.VBox12461.target) :=
  boxMarginAt_mono marginAt_12461 (by decide +kernel)
open private BoxTrial.VBox12462.whole_ok BoxTrial.VBox12462.node_checks BoxTrial.VBox12462.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12462
/-- archive line 12462: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12462 : BoxMarginAt BoxTrial.VBox12462.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12462.whole_ok BoxTrial.VBox12462.node_checks (by decide +kernel)
theorem marginK_12462 : BoxMarginAt BoxTrial.VBox12462.target (floorOfK 4000 12462 BoxTrial.VBox12462.target) :=
  boxMarginAt_mono marginAt_12462 (by decide +kernel)
open private BoxTrial.VBox12465.whole_ok BoxTrial.VBox12465.node_checks BoxTrial.VBox12465.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12465
/-- archive line 12465: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12465 : BoxMarginAt BoxTrial.VBox12465.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12465.whole_ok BoxTrial.VBox12465.node_checks (by decide +kernel)
theorem marginK_12465 : BoxMarginAt BoxTrial.VBox12465.target (floorOfK 4000 12465 BoxTrial.VBox12465.target) :=
  boxMarginAt_mono marginAt_12465 (by decide +kernel)
open private BoxTrial.VBox12466.whole_ok BoxTrial.VBox12466.node_checks BoxTrial.VBox12466.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12466
/-- archive line 12466: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12466 : BoxMarginAt BoxTrial.VBox12466.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12466.whole_ok BoxTrial.VBox12466.node_checks (by decide +kernel)
theorem marginK_12466 : BoxMarginAt BoxTrial.VBox12466.target (floorOfK 4000 12466 BoxTrial.VBox12466.target) :=
  boxMarginAt_mono marginAt_12466 (by decide +kernel)
open private BoxTrial.VBox12468.whole_ok BoxTrial.VBox12468.node_checks BoxTrial.VBox12468.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12468
/-- archive line 12468: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12468 : BoxMarginAt BoxTrial.VBox12468.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12468.whole_ok BoxTrial.VBox12468.node_checks (by decide +kernel)
theorem marginK_12468 : BoxMarginAt BoxTrial.VBox12468.target (floorOfK 4000 12468 BoxTrial.VBox12468.target) :=
  boxMarginAt_mono marginAt_12468 (by decide +kernel)
open private BoxTrial.VBox12469.whole_ok BoxTrial.VBox12469.node_checks BoxTrial.VBox12469.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12469
/-- archive line 12469: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12469 : BoxMarginAt BoxTrial.VBox12469.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12469.whole_ok BoxTrial.VBox12469.node_checks (by decide +kernel)
theorem marginK_12469 : BoxMarginAt BoxTrial.VBox12469.target (floorOfK 4000 12469 BoxTrial.VBox12469.target) :=
  boxMarginAt_mono marginAt_12469 (by decide +kernel)
open private BoxTrial.VBox12473.whole_ok BoxTrial.VBox12473.node_checks BoxTrial.VBox12473.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12473
/-- archive line 12473: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12473 : BoxMarginAt BoxTrial.VBox12473.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12473.whole_ok BoxTrial.VBox12473.node_checks (by decide +kernel)
theorem marginK_12473 : BoxMarginAt BoxTrial.VBox12473.target (floorOfK 4000 12473 BoxTrial.VBox12473.target) :=
  boxMarginAt_mono marginAt_12473 (by decide +kernel)
open private BoxTrial.VBox12475.whole_ok BoxTrial.VBox12475.node_checks BoxTrial.VBox12475.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12475
/-- archive line 12475: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12475 : BoxMarginAt BoxTrial.VBox12475.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12475.whole_ok BoxTrial.VBox12475.node_checks (by decide +kernel)
theorem marginK_12475 : BoxMarginAt BoxTrial.VBox12475.target (floorOfK 4000 12475 BoxTrial.VBox12475.target) :=
  boxMarginAt_mono marginAt_12475 (by decide +kernel)
open private BoxTrial.VBox12476.whole_ok BoxTrial.VBox12476.node_checks BoxTrial.VBox12476.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12476
/-- archive line 12476: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12476 : BoxMarginAt BoxTrial.VBox12476.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12476.whole_ok BoxTrial.VBox12476.node_checks (by decide +kernel)
theorem marginK_12476 : BoxMarginAt BoxTrial.VBox12476.target (floorOfK 4000 12476 BoxTrial.VBox12476.target) :=
  boxMarginAt_mono marginAt_12476 (by decide +kernel)
open private BoxTrial.VBox12479.whole_ok BoxTrial.VBox12479.node_checks BoxTrial.VBox12479.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12479
/-- archive line 12479: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12479 : BoxMarginAt BoxTrial.VBox12479.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12479.whole_ok BoxTrial.VBox12479.node_checks (by decide +kernel)
theorem marginK_12479 : BoxMarginAt BoxTrial.VBox12479.target (floorOfK 4000 12479 BoxTrial.VBox12479.target) :=
  boxMarginAt_mono marginAt_12479 (by decide +kernel)
open private BoxTrial.VBox12480.whole_ok BoxTrial.VBox12480.node_checks BoxTrial.VBox12480.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12480
/-- archive line 12480: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12480 : BoxMarginAt BoxTrial.VBox12480.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12480.whole_ok BoxTrial.VBox12480.node_checks (by decide +kernel)
theorem marginK_12480 : BoxMarginAt BoxTrial.VBox12480.target (floorOfK 4000 12480 BoxTrial.VBox12480.target) :=
  boxMarginAt_mono marginAt_12480 (by decide +kernel)
open private BoxTrial.VBox12482.whole_ok BoxTrial.VBox12482.node_checks BoxTrial.VBox12482.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12482
/-- archive line 12482: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12482 : BoxMarginAt BoxTrial.VBox12482.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12482.whole_ok BoxTrial.VBox12482.node_checks (by decide +kernel)
theorem marginK_12482 : BoxMarginAt BoxTrial.VBox12482.target (floorOfK 4000 12482 BoxTrial.VBox12482.target) :=
  boxMarginAt_mono marginAt_12482 (by decide +kernel)
open private BoxTrial.VBox12483.whole_ok BoxTrial.VBox12483.node_checks BoxTrial.VBox12483.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12483
/-- archive line 12483: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12483 : BoxMarginAt BoxTrial.VBox12483.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12483.whole_ok BoxTrial.VBox12483.node_checks (by decide +kernel)
theorem marginK_12483 : BoxMarginAt BoxTrial.VBox12483.target (floorOfK 4000 12483 BoxTrial.VBox12483.target) :=
  boxMarginAt_mono marginAt_12483 (by decide +kernel)
open private BoxTrial.VBox12487.whole_ok BoxTrial.VBox12487.node_checks BoxTrial.VBox12487.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12487
/-- archive line 12487: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12487 : BoxMarginAt BoxTrial.VBox12487.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12487.whole_ok BoxTrial.VBox12487.node_checks (by decide +kernel)
theorem marginK_12487 : BoxMarginAt BoxTrial.VBox12487.target (floorOfK 4000 12487 BoxTrial.VBox12487.target) :=
  boxMarginAt_mono marginAt_12487 (by decide +kernel)
open private BoxTrial.VBox12488.whole_ok BoxTrial.VBox12488.node_checks BoxTrial.VBox12488.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12488
/-- archive line 12488: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12488 : BoxMarginAt BoxTrial.VBox12488.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12488.whole_ok BoxTrial.VBox12488.node_checks (by decide +kernel)
theorem marginK_12488 : BoxMarginAt BoxTrial.VBox12488.target (floorOfK 4000 12488 BoxTrial.VBox12488.target) :=
  boxMarginAt_mono marginAt_12488 (by decide +kernel)
open private BoxTrial.VBox12490.whole_ok BoxTrial.VBox12490.node_checks BoxTrial.VBox12490.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12490
/-- archive line 12490: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12490 : BoxMarginAt BoxTrial.VBox12490.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12490.whole_ok BoxTrial.VBox12490.node_checks (by decide +kernel)
theorem marginK_12490 : BoxMarginAt BoxTrial.VBox12490.target (floorOfK 4000 12490 BoxTrial.VBox12490.target) :=
  boxMarginAt_mono marginAt_12490 (by decide +kernel)
open private BoxTrial.VBox12491.whole_ok BoxTrial.VBox12491.node_checks BoxTrial.VBox12491.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12491
/-- archive line 12491: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12491 : BoxMarginAt BoxTrial.VBox12491.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12491.whole_ok BoxTrial.VBox12491.node_checks (by decide +kernel)
theorem marginK_12491 : BoxMarginAt BoxTrial.VBox12491.target (floorOfK 4000 12491 BoxTrial.VBox12491.target) :=
  boxMarginAt_mono marginAt_12491 (by decide +kernel)
open private BoxTrial.VBox12494.whole_ok BoxTrial.VBox12494.node_checks BoxTrial.VBox12494.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12494
/-- archive line 12494: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12494 : BoxMarginAt BoxTrial.VBox12494.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12494.whole_ok BoxTrial.VBox12494.node_checks (by decide +kernel)
theorem marginK_12494 : BoxMarginAt BoxTrial.VBox12494.target (floorOfK 4000 12494 BoxTrial.VBox12494.target) :=
  boxMarginAt_mono marginAt_12494 (by decide +kernel)
open private BoxTrial.VBox12495.whole_ok BoxTrial.VBox12495.node_checks BoxTrial.VBox12495.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12495
/-- archive line 12495: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12495 : BoxMarginAt BoxTrial.VBox12495.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12495.whole_ok BoxTrial.VBox12495.node_checks (by decide +kernel)
theorem marginK_12495 : BoxMarginAt BoxTrial.VBox12495.target (floorOfK 4000 12495 BoxTrial.VBox12495.target) :=
  boxMarginAt_mono marginAt_12495 (by decide +kernel)
open private BoxTrial.VBox12497.whole_ok BoxTrial.VBox12497.node_checks BoxTrial.VBox12497.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12497
/-- archive line 12497: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12497 : BoxMarginAt BoxTrial.VBox12497.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12497.whole_ok BoxTrial.VBox12497.node_checks (by decide +kernel)
theorem marginK_12497 : BoxMarginAt BoxTrial.VBox12497.target (floorOfK 4000 12497 BoxTrial.VBox12497.target) :=
  boxMarginAt_mono marginAt_12497 (by decide +kernel)
open private BoxTrial.VBox12498.whole_ok BoxTrial.VBox12498.node_checks BoxTrial.VBox12498.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12498
/-- archive line 12498: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12498 : BoxMarginAt BoxTrial.VBox12498.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12498.whole_ok BoxTrial.VBox12498.node_checks (by decide +kernel)
theorem marginK_12498 : BoxMarginAt BoxTrial.VBox12498.target (floorOfK 4000 12498 BoxTrial.VBox12498.target) :=
  boxMarginAt_mono marginAt_12498 (by decide +kernel)
open private BoxTrial.VBox12503.whole_ok BoxTrial.VBox12503.node_checks BoxTrial.VBox12503.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12503
/-- archive line 12503: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12503 : BoxMarginAt BoxTrial.VBox12503.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12503.whole_ok BoxTrial.VBox12503.node_checks (by decide +kernel)
theorem marginK_12503 : BoxMarginAt BoxTrial.VBox12503.target (floorOfK 4000 12503 BoxTrial.VBox12503.target) :=
  boxMarginAt_mono marginAt_12503 (by decide +kernel)
open private BoxTrial.VBox12504.whole_ok BoxTrial.VBox12504.node_checks BoxTrial.VBox12504.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12504
/-- archive line 12504: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12504 : BoxMarginAt BoxTrial.VBox12504.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12504.whole_ok BoxTrial.VBox12504.node_checks (by decide +kernel)
theorem marginK_12504 : BoxMarginAt BoxTrial.VBox12504.target (floorOfK 4000 12504 BoxTrial.VBox12504.target) :=
  boxMarginAt_mono marginAt_12504 (by decide +kernel)
open private BoxTrial.VBox12506.whole_ok BoxTrial.VBox12506.node_checks BoxTrial.VBox12506.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12506
/-- archive line 12506: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12506 : BoxMarginAt BoxTrial.VBox12506.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12506.whole_ok BoxTrial.VBox12506.node_checks (by decide +kernel)
theorem marginK_12506 : BoxMarginAt BoxTrial.VBox12506.target (floorOfK 4000 12506 BoxTrial.VBox12506.target) :=
  boxMarginAt_mono marginAt_12506 (by decide +kernel)
open private BoxTrial.VBox12507.whole_ok BoxTrial.VBox12507.node_checks BoxTrial.VBox12507.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12507
/-- archive line 12507: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12507 : BoxMarginAt BoxTrial.VBox12507.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12507.whole_ok BoxTrial.VBox12507.node_checks (by decide +kernel)
theorem marginK_12507 : BoxMarginAt BoxTrial.VBox12507.target (floorOfK 4000 12507 BoxTrial.VBox12507.target) :=
  boxMarginAt_mono marginAt_12507 (by decide +kernel)
open private BoxTrial.VBox12510.whole_ok BoxTrial.VBox12510.node_checks BoxTrial.VBox12510.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12510
/-- archive line 12510: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12510 : BoxMarginAt BoxTrial.VBox12510.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12510.whole_ok BoxTrial.VBox12510.node_checks (by decide +kernel)
theorem marginK_12510 : BoxMarginAt BoxTrial.VBox12510.target (floorOfK 4000 12510 BoxTrial.VBox12510.target) :=
  boxMarginAt_mono marginAt_12510 (by decide +kernel)
open private BoxTrial.VBox12511.whole_ok BoxTrial.VBox12511.node_checks BoxTrial.VBox12511.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12511
/-- archive line 12511: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12511 : BoxMarginAt BoxTrial.VBox12511.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12511.whole_ok BoxTrial.VBox12511.node_checks (by decide +kernel)
theorem marginK_12511 : BoxMarginAt BoxTrial.VBox12511.target (floorOfK 4000 12511 BoxTrial.VBox12511.target) :=
  boxMarginAt_mono marginAt_12511 (by decide +kernel)
open private BoxTrial.VBox12513.whole_ok BoxTrial.VBox12513.node_checks BoxTrial.VBox12513.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12513
/-- archive line 12513: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12513 : BoxMarginAt BoxTrial.VBox12513.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12513.whole_ok BoxTrial.VBox12513.node_checks (by decide +kernel)
theorem marginK_12513 : BoxMarginAt BoxTrial.VBox12513.target (floorOfK 4000 12513 BoxTrial.VBox12513.target) :=
  boxMarginAt_mono marginAt_12513 (by decide +kernel)
open private BoxTrial.VBox12515.whole_ok BoxTrial.VBox12515.node_checks BoxTrial.VBox12515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12515
/-- archive line 12515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12515 : BoxMarginAt BoxTrial.VBox12515.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12515.whole_ok BoxTrial.VBox12515.node_checks (by decide +kernel)
theorem marginK_12515 : BoxMarginAt BoxTrial.VBox12515.target (floorOfK 4000 12515 BoxTrial.VBox12515.target) :=
  boxMarginAt_mono marginAt_12515 (by decide +kernel)
open private BoxTrial.VBox12516.whole_ok BoxTrial.VBox12516.node_checks BoxTrial.VBox12516.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12516
/-- archive line 12516: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12516 : BoxMarginAt BoxTrial.VBox12516.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12516.whole_ok BoxTrial.VBox12516.node_checks (by decide +kernel)
theorem marginK_12516 : BoxMarginAt BoxTrial.VBox12516.target (floorOfK 4000 12516 BoxTrial.VBox12516.target) :=
  boxMarginAt_mono marginAt_12516 (by decide +kernel)
open private BoxTrial.VBox12521.whole_ok BoxTrial.VBox12521.node_checks BoxTrial.VBox12521.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12521
/-- archive line 12521: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12521 : BoxMarginAt BoxTrial.VBox12521.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12521.whole_ok BoxTrial.VBox12521.node_checks (by decide +kernel)
theorem marginK_12521 : BoxMarginAt BoxTrial.VBox12521.target (floorOfK 4000 12521 BoxTrial.VBox12521.target) :=
  boxMarginAt_mono marginAt_12521 (by decide +kernel)
open private BoxTrial.VBox12522.whole_ok BoxTrial.VBox12522.node_checks BoxTrial.VBox12522.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12522
/-- archive line 12522: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12522 : BoxMarginAt BoxTrial.VBox12522.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12522.whole_ok BoxTrial.VBox12522.node_checks (by decide +kernel)
theorem marginK_12522 : BoxMarginAt BoxTrial.VBox12522.target (floorOfK 4000 12522 BoxTrial.VBox12522.target) :=
  boxMarginAt_mono marginAt_12522 (by decide +kernel)
open private BoxTrial.VBox12524.whole_ok BoxTrial.VBox12524.node_checks BoxTrial.VBox12524.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12524
/-- archive line 12524: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12524 : BoxMarginAt BoxTrial.VBox12524.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12524.whole_ok BoxTrial.VBox12524.node_checks (by decide +kernel)
theorem marginK_12524 : BoxMarginAt BoxTrial.VBox12524.target (floorOfK 4000 12524 BoxTrial.VBox12524.target) :=
  boxMarginAt_mono marginAt_12524 (by decide +kernel)
open private BoxTrial.VBox12525.whole_ok BoxTrial.VBox12525.node_checks BoxTrial.VBox12525.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12525
/-- archive line 12525: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12525 : BoxMarginAt BoxTrial.VBox12525.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12525.whole_ok BoxTrial.VBox12525.node_checks (by decide +kernel)
theorem marginK_12525 : BoxMarginAt BoxTrial.VBox12525.target (floorOfK 4000 12525 BoxTrial.VBox12525.target) :=
  boxMarginAt_mono marginAt_12525 (by decide +kernel)
open private BoxTrial.VBox12528.whole_ok BoxTrial.VBox12528.node_checks BoxTrial.VBox12528.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12528
/-- archive line 12528: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12528 : BoxMarginAt BoxTrial.VBox12528.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12528.whole_ok BoxTrial.VBox12528.node_checks (by decide +kernel)
theorem marginK_12528 : BoxMarginAt BoxTrial.VBox12528.target (floorOfK 4000 12528 BoxTrial.VBox12528.target) :=
  boxMarginAt_mono marginAt_12528 (by decide +kernel)
open private BoxTrial.VBox12529.whole_ok BoxTrial.VBox12529.node_checks BoxTrial.VBox12529.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12529
/-- archive line 12529: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12529 : BoxMarginAt BoxTrial.VBox12529.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12529.whole_ok BoxTrial.VBox12529.node_checks (by decide +kernel)
theorem marginK_12529 : BoxMarginAt BoxTrial.VBox12529.target (floorOfK 4000 12529 BoxTrial.VBox12529.target) :=
  boxMarginAt_mono marginAt_12529 (by decide +kernel)
open private BoxTrial.VBox12531.whole_ok BoxTrial.VBox12531.node_checks BoxTrial.VBox12531.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12531
/-- archive line 12531: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12531 : BoxMarginAt BoxTrial.VBox12531.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12531.whole_ok BoxTrial.VBox12531.node_checks (by decide +kernel)
theorem marginK_12531 : BoxMarginAt BoxTrial.VBox12531.target (floorOfK 4000 12531 BoxTrial.VBox12531.target) :=
  boxMarginAt_mono marginAt_12531 (by decide +kernel)
open private BoxTrial.VBox12532.whole_ok BoxTrial.VBox12532.node_checks BoxTrial.VBox12532.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12532
/-- archive line 12532: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12532 : BoxMarginAt BoxTrial.VBox12532.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12532.whole_ok BoxTrial.VBox12532.node_checks (by decide +kernel)
theorem marginK_12532 : BoxMarginAt BoxTrial.VBox12532.target (floorOfK 4000 12532 BoxTrial.VBox12532.target) :=
  boxMarginAt_mono marginAt_12532 (by decide +kernel)
open private BoxTrial.VBox12536.whole_ok BoxTrial.VBox12536.node_checks BoxTrial.VBox12536.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12536
/-- archive line 12536: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12536 : BoxMarginAt BoxTrial.VBox12536.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12536.whole_ok BoxTrial.VBox12536.node_checks (by decide +kernel)
theorem marginK_12536 : BoxMarginAt BoxTrial.VBox12536.target (floorOfK 4000 12536 BoxTrial.VBox12536.target) :=
  boxMarginAt_mono marginAt_12536 (by decide +kernel)
open private BoxTrial.VBox12537.whole_ok BoxTrial.VBox12537.node_checks BoxTrial.VBox12537.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12537
/-- archive line 12537: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12537 : BoxMarginAt BoxTrial.VBox12537.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12537.whole_ok BoxTrial.VBox12537.node_checks (by decide +kernel)
theorem marginK_12537 : BoxMarginAt BoxTrial.VBox12537.target (floorOfK 4000 12537 BoxTrial.VBox12537.target) :=
  boxMarginAt_mono marginAt_12537 (by decide +kernel)
open private BoxTrial.VBox12539.whole_ok BoxTrial.VBox12539.node_checks BoxTrial.VBox12539.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12539
/-- archive line 12539: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12539 : BoxMarginAt BoxTrial.VBox12539.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12539.whole_ok BoxTrial.VBox12539.node_checks (by decide +kernel)
theorem marginK_12539 : BoxMarginAt BoxTrial.VBox12539.target (floorOfK 4000 12539 BoxTrial.VBox12539.target) :=
  boxMarginAt_mono marginAt_12539 (by decide +kernel)
open private BoxTrial.VBox12540.whole_ok BoxTrial.VBox12540.node_checks BoxTrial.VBox12540.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12540
/-- archive line 12540: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12540 : BoxMarginAt BoxTrial.VBox12540.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12540.whole_ok BoxTrial.VBox12540.node_checks (by decide +kernel)
theorem marginK_12540 : BoxMarginAt BoxTrial.VBox12540.target (floorOfK 4000 12540 BoxTrial.VBox12540.target) :=
  boxMarginAt_mono marginAt_12540 (by decide +kernel)
end BoxTrial.VAt_c085
