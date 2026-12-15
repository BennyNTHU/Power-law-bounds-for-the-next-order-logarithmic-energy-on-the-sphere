import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9403
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9406
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9407
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9409
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9410
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9413
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9415
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9416
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9423
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9426
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9436
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9437
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9439
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9441
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9442
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9445
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9446
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9449
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9450
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9452
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9453
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9457
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9459
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9460
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9463
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9465
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9471
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9472
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9474
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9479
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9488
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9490
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9491
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9494
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9495
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9497
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9502
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9503
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9505
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9512
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9513
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9515
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9516
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9519
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9525
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9536
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9552
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9555
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9573
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9576
namespace BoxTrial.VAt_c068
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox9403.whole_ok BoxTrial.VBox9403.node_checks BoxTrial.VBox9403.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9403
/-- archive line 9403: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9403 : BoxMarginAt BoxTrial.VBox9403.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9403.whole_ok BoxTrial.VBox9403.node_checks (by decide +kernel)
theorem marginK_9403 : BoxMarginAt BoxTrial.VBox9403.target (floorOfK 4000 9403 BoxTrial.VBox9403.target) :=
  boxMarginAt_mono marginAt_9403 (by decide +kernel)
open private BoxTrial.VBox9406.whole_ok BoxTrial.VBox9406.node_checks BoxTrial.VBox9406.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9406
/-- archive line 9406: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9406 : BoxMarginAt BoxTrial.VBox9406.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9406.whole_ok BoxTrial.VBox9406.node_checks (by decide +kernel)
theorem marginK_9406 : BoxMarginAt BoxTrial.VBox9406.target (floorOfK 4000 9406 BoxTrial.VBox9406.target) :=
  boxMarginAt_mono marginAt_9406 (by decide +kernel)
open private BoxTrial.VBox9407.whole_ok BoxTrial.VBox9407.node_checks BoxTrial.VBox9407.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9407
/-- archive line 9407: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9407 : BoxMarginAt BoxTrial.VBox9407.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9407.whole_ok BoxTrial.VBox9407.node_checks (by decide +kernel)
theorem marginK_9407 : BoxMarginAt BoxTrial.VBox9407.target (floorOfK 4000 9407 BoxTrial.VBox9407.target) :=
  boxMarginAt_mono marginAt_9407 (by decide +kernel)
open private BoxTrial.VBox9409.whole_ok BoxTrial.VBox9409.node_checks BoxTrial.VBox9409.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9409
/-- archive line 9409: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9409 : BoxMarginAt BoxTrial.VBox9409.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9409.whole_ok BoxTrial.VBox9409.node_checks (by decide +kernel)
theorem marginK_9409 : BoxMarginAt BoxTrial.VBox9409.target (floorOfK 4000 9409 BoxTrial.VBox9409.target) :=
  boxMarginAt_mono marginAt_9409 (by decide +kernel)
open private BoxTrial.VBox9410.whole_ok BoxTrial.VBox9410.node_checks BoxTrial.VBox9410.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9410
/-- archive line 9410: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9410 : BoxMarginAt BoxTrial.VBox9410.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9410.whole_ok BoxTrial.VBox9410.node_checks (by decide +kernel)
theorem marginK_9410 : BoxMarginAt BoxTrial.VBox9410.target (floorOfK 4000 9410 BoxTrial.VBox9410.target) :=
  boxMarginAt_mono marginAt_9410 (by decide +kernel)
open private BoxTrial.VBox9413.whole_ok BoxTrial.VBox9413.node_checks BoxTrial.VBox9413.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9413
/-- archive line 9413: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9413 : BoxMarginAt BoxTrial.VBox9413.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9413.whole_ok BoxTrial.VBox9413.node_checks (by decide +kernel)
theorem marginK_9413 : BoxMarginAt BoxTrial.VBox9413.target (floorOfK 4000 9413 BoxTrial.VBox9413.target) :=
  boxMarginAt_mono marginAt_9413 (by decide +kernel)
open private BoxTrial.VBox9415.whole_ok BoxTrial.VBox9415.node_checks BoxTrial.VBox9415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9415
/-- archive line 9415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9415 : BoxMarginAt BoxTrial.VBox9415.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9415.whole_ok BoxTrial.VBox9415.node_checks (by decide +kernel)
theorem marginK_9415 : BoxMarginAt BoxTrial.VBox9415.target (floorOfK 4000 9415 BoxTrial.VBox9415.target) :=
  boxMarginAt_mono marginAt_9415 (by decide +kernel)
open private BoxTrial.VBox9416.whole_ok BoxTrial.VBox9416.node_checks BoxTrial.VBox9416.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9416
/-- archive line 9416: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9416 : BoxMarginAt BoxTrial.VBox9416.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9416.whole_ok BoxTrial.VBox9416.node_checks (by decide +kernel)
theorem marginK_9416 : BoxMarginAt BoxTrial.VBox9416.target (floorOfK 4000 9416 BoxTrial.VBox9416.target) :=
  boxMarginAt_mono marginAt_9416 (by decide +kernel)
open private BoxTrial.VBox9423.whole_ok BoxTrial.VBox9423.node_checks BoxTrial.VBox9423.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9423
/-- archive line 9423: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9423 : BoxMarginAt BoxTrial.VBox9423.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9423.whole_ok BoxTrial.VBox9423.node_checks (by decide +kernel)
theorem marginK_9423 : BoxMarginAt BoxTrial.VBox9423.target (floorOfK 4000 9423 BoxTrial.VBox9423.target) :=
  boxMarginAt_mono marginAt_9423 (by decide +kernel)
open private BoxTrial.VBox9426.whole_ok BoxTrial.VBox9426.node_checks BoxTrial.VBox9426.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9426
/-- archive line 9426: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9426 : BoxMarginAt BoxTrial.VBox9426.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9426.whole_ok BoxTrial.VBox9426.node_checks (by decide +kernel)
theorem marginK_9426 : BoxMarginAt BoxTrial.VBox9426.target (floorOfK 4000 9426 BoxTrial.VBox9426.target) :=
  boxMarginAt_mono marginAt_9426 (by decide +kernel)
open private BoxTrial.VBox9436.whole_ok BoxTrial.VBox9436.node_checks BoxTrial.VBox9436.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9436
/-- archive line 9436: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9436 : BoxMarginAt BoxTrial.VBox9436.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9436.whole_ok BoxTrial.VBox9436.node_checks (by decide +kernel)
theorem marginK_9436 : BoxMarginAt BoxTrial.VBox9436.target (floorOfK 4000 9436 BoxTrial.VBox9436.target) :=
  boxMarginAt_mono marginAt_9436 (by decide +kernel)
open private BoxTrial.VBox9437.whole_ok BoxTrial.VBox9437.node_checks BoxTrial.VBox9437.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9437
/-- archive line 9437: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9437 : BoxMarginAt BoxTrial.VBox9437.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9437.whole_ok BoxTrial.VBox9437.node_checks (by decide +kernel)
theorem marginK_9437 : BoxMarginAt BoxTrial.VBox9437.target (floorOfK 4000 9437 BoxTrial.VBox9437.target) :=
  boxMarginAt_mono marginAt_9437 (by decide +kernel)
open private BoxTrial.VBox9439.whole_ok BoxTrial.VBox9439.node_checks BoxTrial.VBox9439.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9439
/-- archive line 9439: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9439 : BoxMarginAt BoxTrial.VBox9439.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9439.whole_ok BoxTrial.VBox9439.node_checks (by decide +kernel)
theorem marginK_9439 : BoxMarginAt BoxTrial.VBox9439.target (floorOfK 4000 9439 BoxTrial.VBox9439.target) :=
  boxMarginAt_mono marginAt_9439 (by decide +kernel)
open private BoxTrial.VBox9441.whole_ok BoxTrial.VBox9441.node_checks BoxTrial.VBox9441.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9441
/-- archive line 9441: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9441 : BoxMarginAt BoxTrial.VBox9441.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9441.whole_ok BoxTrial.VBox9441.node_checks (by decide +kernel)
theorem marginK_9441 : BoxMarginAt BoxTrial.VBox9441.target (floorOfK 4000 9441 BoxTrial.VBox9441.target) :=
  boxMarginAt_mono marginAt_9441 (by decide +kernel)
open private BoxTrial.VBox9442.whole_ok BoxTrial.VBox9442.node_checks BoxTrial.VBox9442.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9442
/-- archive line 9442: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9442 : BoxMarginAt BoxTrial.VBox9442.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9442.whole_ok BoxTrial.VBox9442.node_checks (by decide +kernel)
theorem marginK_9442 : BoxMarginAt BoxTrial.VBox9442.target (floorOfK 4000 9442 BoxTrial.VBox9442.target) :=
  boxMarginAt_mono marginAt_9442 (by decide +kernel)
open private BoxTrial.VBox9445.whole_ok BoxTrial.VBox9445.node_checks BoxTrial.VBox9445.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9445
/-- archive line 9445: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9445 : BoxMarginAt BoxTrial.VBox9445.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9445.whole_ok BoxTrial.VBox9445.node_checks (by decide +kernel)
theorem marginK_9445 : BoxMarginAt BoxTrial.VBox9445.target (floorOfK 4000 9445 BoxTrial.VBox9445.target) :=
  boxMarginAt_mono marginAt_9445 (by decide +kernel)
open private BoxTrial.VBox9446.whole_ok BoxTrial.VBox9446.node_checks BoxTrial.VBox9446.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9446
/-- archive line 9446: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9446 : BoxMarginAt BoxTrial.VBox9446.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9446.whole_ok BoxTrial.VBox9446.node_checks (by decide +kernel)
theorem marginK_9446 : BoxMarginAt BoxTrial.VBox9446.target (floorOfK 4000 9446 BoxTrial.VBox9446.target) :=
  boxMarginAt_mono marginAt_9446 (by decide +kernel)
open private BoxTrial.VBox9449.whole_ok BoxTrial.VBox9449.node_checks BoxTrial.VBox9449.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9449
/-- archive line 9449: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9449 : BoxMarginAt BoxTrial.VBox9449.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9449.whole_ok BoxTrial.VBox9449.node_checks (by decide +kernel)
theorem marginK_9449 : BoxMarginAt BoxTrial.VBox9449.target (floorOfK 4000 9449 BoxTrial.VBox9449.target) :=
  boxMarginAt_mono marginAt_9449 (by decide +kernel)
open private BoxTrial.VBox9450.whole_ok BoxTrial.VBox9450.node_checks BoxTrial.VBox9450.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9450
/-- archive line 9450: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9450 : BoxMarginAt BoxTrial.VBox9450.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9450.whole_ok BoxTrial.VBox9450.node_checks (by decide +kernel)
theorem marginK_9450 : BoxMarginAt BoxTrial.VBox9450.target (floorOfK 4000 9450 BoxTrial.VBox9450.target) :=
  boxMarginAt_mono marginAt_9450 (by decide +kernel)
open private BoxTrial.VBox9452.whole_ok BoxTrial.VBox9452.node_checks BoxTrial.VBox9452.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9452
/-- archive line 9452: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9452 : BoxMarginAt BoxTrial.VBox9452.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9452.whole_ok BoxTrial.VBox9452.node_checks (by decide +kernel)
theorem marginK_9452 : BoxMarginAt BoxTrial.VBox9452.target (floorOfK 4000 9452 BoxTrial.VBox9452.target) :=
  boxMarginAt_mono marginAt_9452 (by decide +kernel)
open private BoxTrial.VBox9453.whole_ok BoxTrial.VBox9453.node_checks BoxTrial.VBox9453.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9453
/-- archive line 9453: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9453 : BoxMarginAt BoxTrial.VBox9453.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9453.whole_ok BoxTrial.VBox9453.node_checks (by decide +kernel)
theorem marginK_9453 : BoxMarginAt BoxTrial.VBox9453.target (floorOfK 4000 9453 BoxTrial.VBox9453.target) :=
  boxMarginAt_mono marginAt_9453 (by decide +kernel)
open private BoxTrial.VBox9457.whole_ok BoxTrial.VBox9457.node_checks BoxTrial.VBox9457.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9457
/-- archive line 9457: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9457 : BoxMarginAt BoxTrial.VBox9457.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9457.whole_ok BoxTrial.VBox9457.node_checks (by decide +kernel)
theorem marginK_9457 : BoxMarginAt BoxTrial.VBox9457.target (floorOfK 4000 9457 BoxTrial.VBox9457.target) :=
  boxMarginAt_mono marginAt_9457 (by decide +kernel)
open private BoxTrial.VBox9459.whole_ok BoxTrial.VBox9459.node_checks BoxTrial.VBox9459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9459
/-- archive line 9459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9459 : BoxMarginAt BoxTrial.VBox9459.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9459.whole_ok BoxTrial.VBox9459.node_checks (by decide +kernel)
theorem marginK_9459 : BoxMarginAt BoxTrial.VBox9459.target (floorOfK 4000 9459 BoxTrial.VBox9459.target) :=
  boxMarginAt_mono marginAt_9459 (by decide +kernel)
open private BoxTrial.VBox9460.whole_ok BoxTrial.VBox9460.node_checks BoxTrial.VBox9460.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9460
/-- archive line 9460: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9460 : BoxMarginAt BoxTrial.VBox9460.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9460.whole_ok BoxTrial.VBox9460.node_checks (by decide +kernel)
theorem marginK_9460 : BoxMarginAt BoxTrial.VBox9460.target (floorOfK 4000 9460 BoxTrial.VBox9460.target) :=
  boxMarginAt_mono marginAt_9460 (by decide +kernel)
open private BoxTrial.VBox9463.whole_ok BoxTrial.VBox9463.node_checks BoxTrial.VBox9463.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9463
/-- archive line 9463: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9463 : BoxMarginAt BoxTrial.VBox9463.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9463.whole_ok BoxTrial.VBox9463.node_checks (by decide +kernel)
theorem marginK_9463 : BoxMarginAt BoxTrial.VBox9463.target (floorOfK 4000 9463 BoxTrial.VBox9463.target) :=
  boxMarginAt_mono marginAt_9463 (by decide +kernel)
open private BoxTrial.VBox9465.whole_ok BoxTrial.VBox9465.node_checks BoxTrial.VBox9465.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9465
/-- archive line 9465: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9465 : BoxMarginAt BoxTrial.VBox9465.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9465.whole_ok BoxTrial.VBox9465.node_checks (by decide +kernel)
theorem marginK_9465 : BoxMarginAt BoxTrial.VBox9465.target (floorOfK 4000 9465 BoxTrial.VBox9465.target) :=
  boxMarginAt_mono marginAt_9465 (by decide +kernel)
open private BoxTrial.VBox9471.whole_ok BoxTrial.VBox9471.node_checks BoxTrial.VBox9471.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9471
/-- archive line 9471: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9471 : BoxMarginAt BoxTrial.VBox9471.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9471.whole_ok BoxTrial.VBox9471.node_checks (by decide +kernel)
theorem marginK_9471 : BoxMarginAt BoxTrial.VBox9471.target (floorOfK 4000 9471 BoxTrial.VBox9471.target) :=
  boxMarginAt_mono marginAt_9471 (by decide +kernel)
open private BoxTrial.VBox9472.whole_ok BoxTrial.VBox9472.node_checks BoxTrial.VBox9472.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9472
/-- archive line 9472: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9472 : BoxMarginAt BoxTrial.VBox9472.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9472.whole_ok BoxTrial.VBox9472.node_checks (by decide +kernel)
theorem marginK_9472 : BoxMarginAt BoxTrial.VBox9472.target (floorOfK 4000 9472 BoxTrial.VBox9472.target) :=
  boxMarginAt_mono marginAt_9472 (by decide +kernel)
open private BoxTrial.VBox9474.whole_ok BoxTrial.VBox9474.node_checks BoxTrial.VBox9474.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9474
/-- archive line 9474: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9474 : BoxMarginAt BoxTrial.VBox9474.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9474.whole_ok BoxTrial.VBox9474.node_checks (by decide +kernel)
theorem marginK_9474 : BoxMarginAt BoxTrial.VBox9474.target (floorOfK 4000 9474 BoxTrial.VBox9474.target) :=
  boxMarginAt_mono marginAt_9474 (by decide +kernel)
open private BoxTrial.VBox9479.whole_ok BoxTrial.VBox9479.node_checks BoxTrial.VBox9479.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9479
/-- archive line 9479: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9479 : BoxMarginAt BoxTrial.VBox9479.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9479.whole_ok BoxTrial.VBox9479.node_checks (by decide +kernel)
theorem marginK_9479 : BoxMarginAt BoxTrial.VBox9479.target (floorOfK 4000 9479 BoxTrial.VBox9479.target) :=
  boxMarginAt_mono marginAt_9479 (by decide +kernel)
open private BoxTrial.VBox9488.whole_ok BoxTrial.VBox9488.node_checks BoxTrial.VBox9488.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9488
/-- archive line 9488: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9488 : BoxMarginAt BoxTrial.VBox9488.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9488.whole_ok BoxTrial.VBox9488.node_checks (by decide +kernel)
theorem marginK_9488 : BoxMarginAt BoxTrial.VBox9488.target (floorOfK 4000 9488 BoxTrial.VBox9488.target) :=
  boxMarginAt_mono marginAt_9488 (by decide +kernel)
open private BoxTrial.VBox9490.whole_ok BoxTrial.VBox9490.node_checks BoxTrial.VBox9490.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9490
/-- archive line 9490: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9490 : BoxMarginAt BoxTrial.VBox9490.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9490.whole_ok BoxTrial.VBox9490.node_checks (by decide +kernel)
theorem marginK_9490 : BoxMarginAt BoxTrial.VBox9490.target (floorOfK 4000 9490 BoxTrial.VBox9490.target) :=
  boxMarginAt_mono marginAt_9490 (by decide +kernel)
open private BoxTrial.VBox9491.whole_ok BoxTrial.VBox9491.node_checks BoxTrial.VBox9491.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9491
/-- archive line 9491: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9491 : BoxMarginAt BoxTrial.VBox9491.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9491.whole_ok BoxTrial.VBox9491.node_checks (by decide +kernel)
theorem marginK_9491 : BoxMarginAt BoxTrial.VBox9491.target (floorOfK 4000 9491 BoxTrial.VBox9491.target) :=
  boxMarginAt_mono marginAt_9491 (by decide +kernel)
open private BoxTrial.VBox9494.whole_ok BoxTrial.VBox9494.node_checks BoxTrial.VBox9494.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9494
/-- archive line 9494: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9494 : BoxMarginAt BoxTrial.VBox9494.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9494.whole_ok BoxTrial.VBox9494.node_checks (by decide +kernel)
theorem marginK_9494 : BoxMarginAt BoxTrial.VBox9494.target (floorOfK 4000 9494 BoxTrial.VBox9494.target) :=
  boxMarginAt_mono marginAt_9494 (by decide +kernel)
open private BoxTrial.VBox9495.whole_ok BoxTrial.VBox9495.node_checks BoxTrial.VBox9495.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9495
/-- archive line 9495: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9495 : BoxMarginAt BoxTrial.VBox9495.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9495.whole_ok BoxTrial.VBox9495.node_checks (by decide +kernel)
theorem marginK_9495 : BoxMarginAt BoxTrial.VBox9495.target (floorOfK 4000 9495 BoxTrial.VBox9495.target) :=
  boxMarginAt_mono marginAt_9495 (by decide +kernel)
open private BoxTrial.VBox9497.whole_ok BoxTrial.VBox9497.node_checks BoxTrial.VBox9497.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9497
/-- archive line 9497: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9497 : BoxMarginAt BoxTrial.VBox9497.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9497.whole_ok BoxTrial.VBox9497.node_checks (by decide +kernel)
theorem marginK_9497 : BoxMarginAt BoxTrial.VBox9497.target (floorOfK 4000 9497 BoxTrial.VBox9497.target) :=
  boxMarginAt_mono marginAt_9497 (by decide +kernel)
open private BoxTrial.VBox9502.whole_ok BoxTrial.VBox9502.node_checks BoxTrial.VBox9502.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9502
/-- archive line 9502: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9502 : BoxMarginAt BoxTrial.VBox9502.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9502.whole_ok BoxTrial.VBox9502.node_checks (by decide +kernel)
theorem marginK_9502 : BoxMarginAt BoxTrial.VBox9502.target (floorOfK 4000 9502 BoxTrial.VBox9502.target) :=
  boxMarginAt_mono marginAt_9502 (by decide +kernel)
open private BoxTrial.VBox9503.whole_ok BoxTrial.VBox9503.node_checks BoxTrial.VBox9503.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9503
/-- archive line 9503: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9503 : BoxMarginAt BoxTrial.VBox9503.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9503.whole_ok BoxTrial.VBox9503.node_checks (by decide +kernel)
theorem marginK_9503 : BoxMarginAt BoxTrial.VBox9503.target (floorOfK 4000 9503 BoxTrial.VBox9503.target) :=
  boxMarginAt_mono marginAt_9503 (by decide +kernel)
open private BoxTrial.VBox9505.whole_ok BoxTrial.VBox9505.node_checks BoxTrial.VBox9505.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9505
/-- archive line 9505: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9505 : BoxMarginAt BoxTrial.VBox9505.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9505.whole_ok BoxTrial.VBox9505.node_checks (by decide +kernel)
theorem marginK_9505 : BoxMarginAt BoxTrial.VBox9505.target (floorOfK 4000 9505 BoxTrial.VBox9505.target) :=
  boxMarginAt_mono marginAt_9505 (by decide +kernel)
open private BoxTrial.VBox9512.whole_ok BoxTrial.VBox9512.node_checks BoxTrial.VBox9512.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9512
/-- archive line 9512: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9512 : BoxMarginAt BoxTrial.VBox9512.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9512.whole_ok BoxTrial.VBox9512.node_checks (by decide +kernel)
theorem marginK_9512 : BoxMarginAt BoxTrial.VBox9512.target (floorOfK 4000 9512 BoxTrial.VBox9512.target) :=
  boxMarginAt_mono marginAt_9512 (by decide +kernel)
open private BoxTrial.VBox9513.whole_ok BoxTrial.VBox9513.node_checks BoxTrial.VBox9513.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9513
/-- archive line 9513: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9513 : BoxMarginAt BoxTrial.VBox9513.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9513.whole_ok BoxTrial.VBox9513.node_checks (by decide +kernel)
theorem marginK_9513 : BoxMarginAt BoxTrial.VBox9513.target (floorOfK 4000 9513 BoxTrial.VBox9513.target) :=
  boxMarginAt_mono marginAt_9513 (by decide +kernel)
open private BoxTrial.VBox9515.whole_ok BoxTrial.VBox9515.node_checks BoxTrial.VBox9515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9515
/-- archive line 9515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9515 : BoxMarginAt BoxTrial.VBox9515.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9515.whole_ok BoxTrial.VBox9515.node_checks (by decide +kernel)
theorem marginK_9515 : BoxMarginAt BoxTrial.VBox9515.target (floorOfK 4000 9515 BoxTrial.VBox9515.target) :=
  boxMarginAt_mono marginAt_9515 (by decide +kernel)
open private BoxTrial.VBox9516.whole_ok BoxTrial.VBox9516.node_checks BoxTrial.VBox9516.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9516
/-- archive line 9516: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9516 : BoxMarginAt BoxTrial.VBox9516.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9516.whole_ok BoxTrial.VBox9516.node_checks (by decide +kernel)
theorem marginK_9516 : BoxMarginAt BoxTrial.VBox9516.target (floorOfK 4000 9516 BoxTrial.VBox9516.target) :=
  boxMarginAt_mono marginAt_9516 (by decide +kernel)
open private BoxTrial.VBox9519.whole_ok BoxTrial.VBox9519.node_checks BoxTrial.VBox9519.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9519
/-- archive line 9519: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9519 : BoxMarginAt BoxTrial.VBox9519.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9519.whole_ok BoxTrial.VBox9519.node_checks (by decide +kernel)
theorem marginK_9519 : BoxMarginAt BoxTrial.VBox9519.target (floorOfK 4000 9519 BoxTrial.VBox9519.target) :=
  boxMarginAt_mono marginAt_9519 (by decide +kernel)
open private BoxTrial.VBox9525.whole_ok BoxTrial.VBox9525.node_checks BoxTrial.VBox9525.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9525
/-- archive line 9525: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9525 : BoxMarginAt BoxTrial.VBox9525.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9525.whole_ok BoxTrial.VBox9525.node_checks (by decide +kernel)
theorem marginK_9525 : BoxMarginAt BoxTrial.VBox9525.target (floorOfK 4000 9525 BoxTrial.VBox9525.target) :=
  boxMarginAt_mono marginAt_9525 (by decide +kernel)
open private BoxTrial.VBox9536.whole_ok BoxTrial.VBox9536.node_checks BoxTrial.VBox9536.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9536
/-- archive line 9536: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9536 : BoxMarginAt BoxTrial.VBox9536.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9536.whole_ok BoxTrial.VBox9536.node_checks (by decide +kernel)
theorem marginK_9536 : BoxMarginAt BoxTrial.VBox9536.target (floorOfK 4000 9536 BoxTrial.VBox9536.target) :=
  boxMarginAt_mono marginAt_9536 (by decide +kernel)
open private BoxTrial.VBox9552.whole_ok BoxTrial.VBox9552.node_checks BoxTrial.VBox9552.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9552
/-- archive line 9552: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9552 : BoxMarginAt BoxTrial.VBox9552.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9552.whole_ok BoxTrial.VBox9552.node_checks (by decide +kernel)
theorem marginK_9552 : BoxMarginAt BoxTrial.VBox9552.target (floorOfK 4000 9552 BoxTrial.VBox9552.target) :=
  boxMarginAt_mono marginAt_9552 (by decide +kernel)
open private BoxTrial.VBox9555.whole_ok BoxTrial.VBox9555.node_checks BoxTrial.VBox9555.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9555
/-- archive line 9555: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9555 : BoxMarginAt BoxTrial.VBox9555.target (41/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9555.whole_ok BoxTrial.VBox9555.node_checks (by decide +kernel)
theorem marginK_9555 : BoxMarginAt BoxTrial.VBox9555.target (floorOfK 4000 9555 BoxTrial.VBox9555.target) :=
  boxMarginAt_mono marginAt_9555 (by decide +kernel)
open private BoxTrial.VBox9573.whole_ok BoxTrial.VBox9573.node_checks BoxTrial.VBox9573.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9573
/-- archive line 9573: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9573 : BoxMarginAt BoxTrial.VBox9573.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9573.whole_ok BoxTrial.VBox9573.node_checks (by decide +kernel)
theorem marginK_9573 : BoxMarginAt BoxTrial.VBox9573.target (floorOfK 4000 9573 BoxTrial.VBox9573.target) :=
  boxMarginAt_mono marginAt_9573 (by decide +kernel)
open private BoxTrial.VBox9576.whole_ok BoxTrial.VBox9576.node_checks BoxTrial.VBox9576.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9576
/-- archive line 9576: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9576 : BoxMarginAt BoxTrial.VBox9576.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9576.whole_ok BoxTrial.VBox9576.node_checks (by decide +kernel)
theorem marginK_9576 : BoxMarginAt BoxTrial.VBox9576.target (floorOfK 4000 9576 BoxTrial.VBox9576.target) :=
  boxMarginAt_mono marginAt_9576 (by decide +kernel)
end BoxTrial.VAt_c068
