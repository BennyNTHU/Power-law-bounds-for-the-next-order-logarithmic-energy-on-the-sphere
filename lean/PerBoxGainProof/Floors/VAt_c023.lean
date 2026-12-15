import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3365
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3385
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3390
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3393
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3396
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3397
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3399
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3400
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3411
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3417
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3424
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3429
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3431
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3432
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3435
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3436
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3438
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3439
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3447
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3451
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3454
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3458
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3459
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3461
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3462
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3465
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3466
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3468
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3469
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3477
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3482
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3485
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3486
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3492
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3497
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3500
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3502
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3503
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3507
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3508
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3510
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3511
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3514
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3515
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3518
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3519
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3521
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3522
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3529
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3530
namespace BoxTrial.VAt_c023
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox3365.whole_ok BoxTrial.VBox3365.node_checks BoxTrial.VBox3365.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3365
/-- archive line 3365: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3365 : BoxMarginAt BoxTrial.VBox3365.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3365.whole_ok BoxTrial.VBox3365.node_checks (by decide +kernel)
theorem marginK_3365 : BoxMarginAt BoxTrial.VBox3365.target (floorOfK 4000 3365 BoxTrial.VBox3365.target) :=
  boxMarginAt_mono marginAt_3365 (by decide +kernel)
open private BoxTrial.VBox3385.whole_ok BoxTrial.VBox3385.node_checks BoxTrial.VBox3385.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3385
/-- archive line 3385: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3385 : BoxMarginAt BoxTrial.VBox3385.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3385.whole_ok BoxTrial.VBox3385.node_checks (by decide +kernel)
theorem marginK_3385 : BoxMarginAt BoxTrial.VBox3385.target (floorOfK 4000 3385 BoxTrial.VBox3385.target) :=
  boxMarginAt_mono marginAt_3385 (by decide +kernel)
open private BoxTrial.VBox3390.whole_ok BoxTrial.VBox3390.node_checks BoxTrial.VBox3390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3390
/-- archive line 3390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3390 : BoxMarginAt BoxTrial.VBox3390.target (41/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3390.whole_ok BoxTrial.VBox3390.node_checks (by decide +kernel)
theorem marginK_3390 : BoxMarginAt BoxTrial.VBox3390.target (floorOfK 4000 3390 BoxTrial.VBox3390.target) :=
  boxMarginAt_mono marginAt_3390 (by decide +kernel)
open private BoxTrial.VBox3393.whole_ok BoxTrial.VBox3393.node_checks BoxTrial.VBox3393.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3393
/-- archive line 3393: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3393 : BoxMarginAt BoxTrial.VBox3393.target (79/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3393.whole_ok BoxTrial.VBox3393.node_checks (by decide +kernel)
theorem marginK_3393 : BoxMarginAt BoxTrial.VBox3393.target (floorOfK 4000 3393 BoxTrial.VBox3393.target) :=
  boxMarginAt_mono marginAt_3393 (by decide +kernel)
open private BoxTrial.VBox3396.whole_ok BoxTrial.VBox3396.node_checks BoxTrial.VBox3396.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3396
/-- archive line 3396: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3396 : BoxMarginAt BoxTrial.VBox3396.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3396.whole_ok BoxTrial.VBox3396.node_checks (by decide +kernel)
theorem marginK_3396 : BoxMarginAt BoxTrial.VBox3396.target (floorOfK 4000 3396 BoxTrial.VBox3396.target) :=
  boxMarginAt_mono marginAt_3396 (by decide +kernel)
open private BoxTrial.VBox3397.whole_ok BoxTrial.VBox3397.node_checks BoxTrial.VBox3397.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3397
/-- archive line 3397: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3397 : BoxMarginAt BoxTrial.VBox3397.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3397.whole_ok BoxTrial.VBox3397.node_checks (by decide +kernel)
theorem marginK_3397 : BoxMarginAt BoxTrial.VBox3397.target (floorOfK 4000 3397 BoxTrial.VBox3397.target) :=
  boxMarginAt_mono marginAt_3397 (by decide +kernel)
open private BoxTrial.VBox3399.whole_ok BoxTrial.VBox3399.node_checks BoxTrial.VBox3399.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3399
/-- archive line 3399: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3399 : BoxMarginAt BoxTrial.VBox3399.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3399.whole_ok BoxTrial.VBox3399.node_checks (by decide +kernel)
theorem marginK_3399 : BoxMarginAt BoxTrial.VBox3399.target (floorOfK 4000 3399 BoxTrial.VBox3399.target) :=
  boxMarginAt_mono marginAt_3399 (by decide +kernel)
open private BoxTrial.VBox3400.whole_ok BoxTrial.VBox3400.node_checks BoxTrial.VBox3400.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3400
/-- archive line 3400: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3400 : BoxMarginAt BoxTrial.VBox3400.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3400.whole_ok BoxTrial.VBox3400.node_checks (by decide +kernel)
theorem marginK_3400 : BoxMarginAt BoxTrial.VBox3400.target (floorOfK 4000 3400 BoxTrial.VBox3400.target) :=
  boxMarginAt_mono marginAt_3400 (by decide +kernel)
open private BoxTrial.VBox3411.whole_ok BoxTrial.VBox3411.node_checks BoxTrial.VBox3411.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3411
/-- archive line 3411: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3411 : BoxMarginAt BoxTrial.VBox3411.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3411.whole_ok BoxTrial.VBox3411.node_checks (by decide +kernel)
theorem marginK_3411 : BoxMarginAt BoxTrial.VBox3411.target (floorOfK 4000 3411 BoxTrial.VBox3411.target) :=
  boxMarginAt_mono marginAt_3411 (by decide +kernel)
open private BoxTrial.VBox3417.whole_ok BoxTrial.VBox3417.node_checks BoxTrial.VBox3417.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3417
/-- archive line 3417: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3417 : BoxMarginAt BoxTrial.VBox3417.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3417.whole_ok BoxTrial.VBox3417.node_checks (by decide +kernel)
theorem marginK_3417 : BoxMarginAt BoxTrial.VBox3417.target (floorOfK 4000 3417 BoxTrial.VBox3417.target) :=
  boxMarginAt_mono marginAt_3417 (by decide +kernel)
open private BoxTrial.VBox3424.whole_ok BoxTrial.VBox3424.node_checks BoxTrial.VBox3424.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3424
/-- archive line 3424: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3424 : BoxMarginAt BoxTrial.VBox3424.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3424.whole_ok BoxTrial.VBox3424.node_checks (by decide +kernel)
theorem marginK_3424 : BoxMarginAt BoxTrial.VBox3424.target (floorOfK 4000 3424 BoxTrial.VBox3424.target) :=
  boxMarginAt_mono marginAt_3424 (by decide +kernel)
open private BoxTrial.VBox3429.whole_ok BoxTrial.VBox3429.node_checks BoxTrial.VBox3429.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3429
/-- archive line 3429: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3429 : BoxMarginAt BoxTrial.VBox3429.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3429.whole_ok BoxTrial.VBox3429.node_checks (by decide +kernel)
theorem marginK_3429 : BoxMarginAt BoxTrial.VBox3429.target (floorOfK 4000 3429 BoxTrial.VBox3429.target) :=
  boxMarginAt_mono marginAt_3429 (by decide +kernel)
open private BoxTrial.VBox3431.whole_ok BoxTrial.VBox3431.node_checks BoxTrial.VBox3431.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3431
/-- archive line 3431: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3431 : BoxMarginAt BoxTrial.VBox3431.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3431.whole_ok BoxTrial.VBox3431.node_checks (by decide +kernel)
theorem marginK_3431 : BoxMarginAt BoxTrial.VBox3431.target (floorOfK 4000 3431 BoxTrial.VBox3431.target) :=
  boxMarginAt_mono marginAt_3431 (by decide +kernel)
open private BoxTrial.VBox3432.whole_ok BoxTrial.VBox3432.node_checks BoxTrial.VBox3432.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3432
/-- archive line 3432: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3432 : BoxMarginAt BoxTrial.VBox3432.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3432.whole_ok BoxTrial.VBox3432.node_checks (by decide +kernel)
theorem marginK_3432 : BoxMarginAt BoxTrial.VBox3432.target (floorOfK 4000 3432 BoxTrial.VBox3432.target) :=
  boxMarginAt_mono marginAt_3432 (by decide +kernel)
open private BoxTrial.VBox3435.whole_ok BoxTrial.VBox3435.node_checks BoxTrial.VBox3435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3435
/-- archive line 3435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3435 : BoxMarginAt BoxTrial.VBox3435.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3435.whole_ok BoxTrial.VBox3435.node_checks (by decide +kernel)
theorem marginK_3435 : BoxMarginAt BoxTrial.VBox3435.target (floorOfK 4000 3435 BoxTrial.VBox3435.target) :=
  boxMarginAt_mono marginAt_3435 (by decide +kernel)
open private BoxTrial.VBox3436.whole_ok BoxTrial.VBox3436.node_checks BoxTrial.VBox3436.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3436
/-- archive line 3436: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3436 : BoxMarginAt BoxTrial.VBox3436.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3436.whole_ok BoxTrial.VBox3436.node_checks (by decide +kernel)
theorem marginK_3436 : BoxMarginAt BoxTrial.VBox3436.target (floorOfK 4000 3436 BoxTrial.VBox3436.target) :=
  boxMarginAt_mono marginAt_3436 (by decide +kernel)
open private BoxTrial.VBox3438.whole_ok BoxTrial.VBox3438.node_checks BoxTrial.VBox3438.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3438
/-- archive line 3438: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3438 : BoxMarginAt BoxTrial.VBox3438.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3438.whole_ok BoxTrial.VBox3438.node_checks (by decide +kernel)
theorem marginK_3438 : BoxMarginAt BoxTrial.VBox3438.target (floorOfK 4000 3438 BoxTrial.VBox3438.target) :=
  boxMarginAt_mono marginAt_3438 (by decide +kernel)
open private BoxTrial.VBox3439.whole_ok BoxTrial.VBox3439.node_checks BoxTrial.VBox3439.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3439
/-- archive line 3439: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3439 : BoxMarginAt BoxTrial.VBox3439.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3439.whole_ok BoxTrial.VBox3439.node_checks (by decide +kernel)
theorem marginK_3439 : BoxMarginAt BoxTrial.VBox3439.target (floorOfK 4000 3439 BoxTrial.VBox3439.target) :=
  boxMarginAt_mono marginAt_3439 (by decide +kernel)
open private BoxTrial.VBox3447.whole_ok BoxTrial.VBox3447.node_checks BoxTrial.VBox3447.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3447
/-- archive line 3447: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3447 : BoxMarginAt BoxTrial.VBox3447.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3447.whole_ok BoxTrial.VBox3447.node_checks (by decide +kernel)
theorem marginK_3447 : BoxMarginAt BoxTrial.VBox3447.target (floorOfK 4000 3447 BoxTrial.VBox3447.target) :=
  boxMarginAt_mono marginAt_3447 (by decide +kernel)
open private BoxTrial.VBox3451.whole_ok BoxTrial.VBox3451.node_checks BoxTrial.VBox3451.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3451
/-- archive line 3451: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3451 : BoxMarginAt BoxTrial.VBox3451.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3451.whole_ok BoxTrial.VBox3451.node_checks (by decide +kernel)
theorem marginK_3451 : BoxMarginAt BoxTrial.VBox3451.target (floorOfK 4000 3451 BoxTrial.VBox3451.target) :=
  boxMarginAt_mono marginAt_3451 (by decide +kernel)
open private BoxTrial.VBox3454.whole_ok BoxTrial.VBox3454.node_checks BoxTrial.VBox3454.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3454
/-- archive line 3454: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3454 : BoxMarginAt BoxTrial.VBox3454.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3454.whole_ok BoxTrial.VBox3454.node_checks (by decide +kernel)
theorem marginK_3454 : BoxMarginAt BoxTrial.VBox3454.target (floorOfK 4000 3454 BoxTrial.VBox3454.target) :=
  boxMarginAt_mono marginAt_3454 (by decide +kernel)
open private BoxTrial.VBox3458.whole_ok BoxTrial.VBox3458.node_checks BoxTrial.VBox3458.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3458
/-- archive line 3458: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3458 : BoxMarginAt BoxTrial.VBox3458.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3458.whole_ok BoxTrial.VBox3458.node_checks (by decide +kernel)
theorem marginK_3458 : BoxMarginAt BoxTrial.VBox3458.target (floorOfK 4000 3458 BoxTrial.VBox3458.target) :=
  boxMarginAt_mono marginAt_3458 (by decide +kernel)
open private BoxTrial.VBox3459.whole_ok BoxTrial.VBox3459.node_checks BoxTrial.VBox3459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3459
/-- archive line 3459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3459 : BoxMarginAt BoxTrial.VBox3459.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3459.whole_ok BoxTrial.VBox3459.node_checks (by decide +kernel)
theorem marginK_3459 : BoxMarginAt BoxTrial.VBox3459.target (floorOfK 4000 3459 BoxTrial.VBox3459.target) :=
  boxMarginAt_mono marginAt_3459 (by decide +kernel)
open private BoxTrial.VBox3461.whole_ok BoxTrial.VBox3461.node_checks BoxTrial.VBox3461.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3461
/-- archive line 3461: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3461 : BoxMarginAt BoxTrial.VBox3461.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3461.whole_ok BoxTrial.VBox3461.node_checks (by decide +kernel)
theorem marginK_3461 : BoxMarginAt BoxTrial.VBox3461.target (floorOfK 4000 3461 BoxTrial.VBox3461.target) :=
  boxMarginAt_mono marginAt_3461 (by decide +kernel)
open private BoxTrial.VBox3462.whole_ok BoxTrial.VBox3462.node_checks BoxTrial.VBox3462.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3462
/-- archive line 3462: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3462 : BoxMarginAt BoxTrial.VBox3462.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3462.whole_ok BoxTrial.VBox3462.node_checks (by decide +kernel)
theorem marginK_3462 : BoxMarginAt BoxTrial.VBox3462.target (floorOfK 4000 3462 BoxTrial.VBox3462.target) :=
  boxMarginAt_mono marginAt_3462 (by decide +kernel)
open private BoxTrial.VBox3465.whole_ok BoxTrial.VBox3465.node_checks BoxTrial.VBox3465.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3465
/-- archive line 3465: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3465 : BoxMarginAt BoxTrial.VBox3465.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3465.whole_ok BoxTrial.VBox3465.node_checks (by decide +kernel)
theorem marginK_3465 : BoxMarginAt BoxTrial.VBox3465.target (floorOfK 4000 3465 BoxTrial.VBox3465.target) :=
  boxMarginAt_mono marginAt_3465 (by decide +kernel)
open private BoxTrial.VBox3466.whole_ok BoxTrial.VBox3466.node_checks BoxTrial.VBox3466.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3466
/-- archive line 3466: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3466 : BoxMarginAt BoxTrial.VBox3466.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox3466.whole_ok BoxTrial.VBox3466.node_checks (by decide +kernel)
theorem marginK_3466 : BoxMarginAt BoxTrial.VBox3466.target (floorOfK 4000 3466 BoxTrial.VBox3466.target) :=
  boxMarginAt_mono marginAt_3466 (by decide +kernel)
open private BoxTrial.VBox3468.whole_ok BoxTrial.VBox3468.node_checks BoxTrial.VBox3468.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3468
/-- archive line 3468: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3468 : BoxMarginAt BoxTrial.VBox3468.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3468.whole_ok BoxTrial.VBox3468.node_checks (by decide +kernel)
theorem marginK_3468 : BoxMarginAt BoxTrial.VBox3468.target (floorOfK 4000 3468 BoxTrial.VBox3468.target) :=
  boxMarginAt_mono marginAt_3468 (by decide +kernel)
open private BoxTrial.VBox3469.whole_ok BoxTrial.VBox3469.node_checks BoxTrial.VBox3469.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3469
/-- archive line 3469: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3469 : BoxMarginAt BoxTrial.VBox3469.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3469.whole_ok BoxTrial.VBox3469.node_checks (by decide +kernel)
theorem marginK_3469 : BoxMarginAt BoxTrial.VBox3469.target (floorOfK 4000 3469 BoxTrial.VBox3469.target) :=
  boxMarginAt_mono marginAt_3469 (by decide +kernel)
open private BoxTrial.VBox3477.whole_ok BoxTrial.VBox3477.node_checks BoxTrial.VBox3477.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3477
/-- archive line 3477: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3477 : BoxMarginAt BoxTrial.VBox3477.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3477.whole_ok BoxTrial.VBox3477.node_checks (by decide +kernel)
theorem marginK_3477 : BoxMarginAt BoxTrial.VBox3477.target (floorOfK 4000 3477 BoxTrial.VBox3477.target) :=
  boxMarginAt_mono marginAt_3477 (by decide +kernel)
open private BoxTrial.VBox3482.whole_ok BoxTrial.VBox3482.node_checks BoxTrial.VBox3482.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3482
/-- archive line 3482: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3482 : BoxMarginAt BoxTrial.VBox3482.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3482.whole_ok BoxTrial.VBox3482.node_checks (by decide +kernel)
theorem marginK_3482 : BoxMarginAt BoxTrial.VBox3482.target (floorOfK 4000 3482 BoxTrial.VBox3482.target) :=
  boxMarginAt_mono marginAt_3482 (by decide +kernel)
open private BoxTrial.VBox3485.whole_ok BoxTrial.VBox3485.node_checks BoxTrial.VBox3485.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3485
/-- archive line 3485: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3485 : BoxMarginAt BoxTrial.VBox3485.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3485.whole_ok BoxTrial.VBox3485.node_checks (by decide +kernel)
theorem marginK_3485 : BoxMarginAt BoxTrial.VBox3485.target (floorOfK 4000 3485 BoxTrial.VBox3485.target) :=
  boxMarginAt_mono marginAt_3485 (by decide +kernel)
open private BoxTrial.VBox3486.whole_ok BoxTrial.VBox3486.node_checks BoxTrial.VBox3486.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3486
/-- archive line 3486: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3486 : BoxMarginAt BoxTrial.VBox3486.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3486.whole_ok BoxTrial.VBox3486.node_checks (by decide +kernel)
theorem marginK_3486 : BoxMarginAt BoxTrial.VBox3486.target (floorOfK 4000 3486 BoxTrial.VBox3486.target) :=
  boxMarginAt_mono marginAt_3486 (by decide +kernel)
open private BoxTrial.VBox3492.whole_ok BoxTrial.VBox3492.node_checks BoxTrial.VBox3492.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3492
/-- archive line 3492: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3492 : BoxMarginAt BoxTrial.VBox3492.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3492.whole_ok BoxTrial.VBox3492.node_checks (by decide +kernel)
theorem marginK_3492 : BoxMarginAt BoxTrial.VBox3492.target (floorOfK 4000 3492 BoxTrial.VBox3492.target) :=
  boxMarginAt_mono marginAt_3492 (by decide +kernel)
open private BoxTrial.VBox3497.whole_ok BoxTrial.VBox3497.node_checks BoxTrial.VBox3497.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3497
/-- archive line 3497: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3497 : BoxMarginAt BoxTrial.VBox3497.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3497.whole_ok BoxTrial.VBox3497.node_checks (by decide +kernel)
theorem marginK_3497 : BoxMarginAt BoxTrial.VBox3497.target (floorOfK 4000 3497 BoxTrial.VBox3497.target) :=
  boxMarginAt_mono marginAt_3497 (by decide +kernel)
open private BoxTrial.VBox3500.whole_ok BoxTrial.VBox3500.node_checks BoxTrial.VBox3500.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3500
/-- archive line 3500: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3500 : BoxMarginAt BoxTrial.VBox3500.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3500.whole_ok BoxTrial.VBox3500.node_checks (by decide +kernel)
theorem marginK_3500 : BoxMarginAt BoxTrial.VBox3500.target (floorOfK 4000 3500 BoxTrial.VBox3500.target) :=
  boxMarginAt_mono marginAt_3500 (by decide +kernel)
open private BoxTrial.VBox3502.whole_ok BoxTrial.VBox3502.node_checks BoxTrial.VBox3502.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3502
/-- archive line 3502: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3502 : BoxMarginAt BoxTrial.VBox3502.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3502.whole_ok BoxTrial.VBox3502.node_checks (by decide +kernel)
theorem marginK_3502 : BoxMarginAt BoxTrial.VBox3502.target (floorOfK 4000 3502 BoxTrial.VBox3502.target) :=
  boxMarginAt_mono marginAt_3502 (by decide +kernel)
open private BoxTrial.VBox3503.whole_ok BoxTrial.VBox3503.node_checks BoxTrial.VBox3503.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3503
/-- archive line 3503: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3503 : BoxMarginAt BoxTrial.VBox3503.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3503.whole_ok BoxTrial.VBox3503.node_checks (by decide +kernel)
theorem marginK_3503 : BoxMarginAt BoxTrial.VBox3503.target (floorOfK 4000 3503 BoxTrial.VBox3503.target) :=
  boxMarginAt_mono marginAt_3503 (by decide +kernel)
open private BoxTrial.VBox3507.whole_ok BoxTrial.VBox3507.node_checks BoxTrial.VBox3507.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3507
/-- archive line 3507: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3507 : BoxMarginAt BoxTrial.VBox3507.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3507.whole_ok BoxTrial.VBox3507.node_checks (by decide +kernel)
theorem marginK_3507 : BoxMarginAt BoxTrial.VBox3507.target (floorOfK 4000 3507 BoxTrial.VBox3507.target) :=
  boxMarginAt_mono marginAt_3507 (by decide +kernel)
open private BoxTrial.VBox3508.whole_ok BoxTrial.VBox3508.node_checks BoxTrial.VBox3508.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3508
/-- archive line 3508: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3508 : BoxMarginAt BoxTrial.VBox3508.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3508.whole_ok BoxTrial.VBox3508.node_checks (by decide +kernel)
theorem marginK_3508 : BoxMarginAt BoxTrial.VBox3508.target (floorOfK 4000 3508 BoxTrial.VBox3508.target) :=
  boxMarginAt_mono marginAt_3508 (by decide +kernel)
open private BoxTrial.VBox3510.whole_ok BoxTrial.VBox3510.node_checks BoxTrial.VBox3510.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3510
/-- archive line 3510: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3510 : BoxMarginAt BoxTrial.VBox3510.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3510.whole_ok BoxTrial.VBox3510.node_checks (by decide +kernel)
theorem marginK_3510 : BoxMarginAt BoxTrial.VBox3510.target (floorOfK 4000 3510 BoxTrial.VBox3510.target) :=
  boxMarginAt_mono marginAt_3510 (by decide +kernel)
open private BoxTrial.VBox3511.whole_ok BoxTrial.VBox3511.node_checks BoxTrial.VBox3511.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3511
/-- archive line 3511: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3511 : BoxMarginAt BoxTrial.VBox3511.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3511.whole_ok BoxTrial.VBox3511.node_checks (by decide +kernel)
theorem marginK_3511 : BoxMarginAt BoxTrial.VBox3511.target (floorOfK 4000 3511 BoxTrial.VBox3511.target) :=
  boxMarginAt_mono marginAt_3511 (by decide +kernel)
open private BoxTrial.VBox3514.whole_ok BoxTrial.VBox3514.node_checks BoxTrial.VBox3514.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3514
/-- archive line 3514: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3514 : BoxMarginAt BoxTrial.VBox3514.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3514.whole_ok BoxTrial.VBox3514.node_checks (by decide +kernel)
theorem marginK_3514 : BoxMarginAt BoxTrial.VBox3514.target (floorOfK 4000 3514 BoxTrial.VBox3514.target) :=
  boxMarginAt_mono marginAt_3514 (by decide +kernel)
open private BoxTrial.VBox3515.whole_ok BoxTrial.VBox3515.node_checks BoxTrial.VBox3515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3515
/-- archive line 3515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3515 : BoxMarginAt BoxTrial.VBox3515.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3515.whole_ok BoxTrial.VBox3515.node_checks (by decide +kernel)
theorem marginK_3515 : BoxMarginAt BoxTrial.VBox3515.target (floorOfK 4000 3515 BoxTrial.VBox3515.target) :=
  boxMarginAt_mono marginAt_3515 (by decide +kernel)
open private BoxTrial.VBox3518.whole_ok BoxTrial.VBox3518.node_checks BoxTrial.VBox3518.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3518
/-- archive line 3518: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3518 : BoxMarginAt BoxTrial.VBox3518.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3518.whole_ok BoxTrial.VBox3518.node_checks (by decide +kernel)
theorem marginK_3518 : BoxMarginAt BoxTrial.VBox3518.target (floorOfK 4000 3518 BoxTrial.VBox3518.target) :=
  boxMarginAt_mono marginAt_3518 (by decide +kernel)
open private BoxTrial.VBox3519.whole_ok BoxTrial.VBox3519.node_checks BoxTrial.VBox3519.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3519
/-- archive line 3519: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3519 : BoxMarginAt BoxTrial.VBox3519.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3519.whole_ok BoxTrial.VBox3519.node_checks (by decide +kernel)
theorem marginK_3519 : BoxMarginAt BoxTrial.VBox3519.target (floorOfK 4000 3519 BoxTrial.VBox3519.target) :=
  boxMarginAt_mono marginAt_3519 (by decide +kernel)
open private BoxTrial.VBox3521.whole_ok BoxTrial.VBox3521.node_checks BoxTrial.VBox3521.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3521
/-- archive line 3521: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3521 : BoxMarginAt BoxTrial.VBox3521.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3521.whole_ok BoxTrial.VBox3521.node_checks (by decide +kernel)
theorem marginK_3521 : BoxMarginAt BoxTrial.VBox3521.target (floorOfK 4000 3521 BoxTrial.VBox3521.target) :=
  boxMarginAt_mono marginAt_3521 (by decide +kernel)
open private BoxTrial.VBox3522.whole_ok BoxTrial.VBox3522.node_checks BoxTrial.VBox3522.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3522
/-- archive line 3522: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3522 : BoxMarginAt BoxTrial.VBox3522.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3522.whole_ok BoxTrial.VBox3522.node_checks (by decide +kernel)
theorem marginK_3522 : BoxMarginAt BoxTrial.VBox3522.target (floorOfK 4000 3522 BoxTrial.VBox3522.target) :=
  boxMarginAt_mono marginAt_3522 (by decide +kernel)
open private BoxTrial.VBox3529.whole_ok BoxTrial.VBox3529.node_checks BoxTrial.VBox3529.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3529
/-- archive line 3529: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3529 : BoxMarginAt BoxTrial.VBox3529.target (6/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox3529.whole_ok BoxTrial.VBox3529.node_checks (by decide +kernel)
theorem marginK_3529 : BoxMarginAt BoxTrial.VBox3529.target (floorOfK 4000 3529 BoxTrial.VBox3529.target) :=
  boxMarginAt_mono marginAt_3529 (by decide +kernel)
open private BoxTrial.VBox3530.whole_ok BoxTrial.VBox3530.node_checks BoxTrial.VBox3530.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3530
/-- archive line 3530: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3530 : BoxMarginAt BoxTrial.VBox3530.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3530.whole_ok BoxTrial.VBox3530.node_checks (by decide +kernel)
theorem marginK_3530 : BoxMarginAt BoxTrial.VBox3530.target (floorOfK 4000 3530 BoxTrial.VBox3530.target) :=
  boxMarginAt_mono marginAt_3530 (by decide +kernel)
end BoxTrial.VAt_c023
