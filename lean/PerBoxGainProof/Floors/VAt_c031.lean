import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4381
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4382
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4384
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4385
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4388
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4389
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4391
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4392
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4396
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4401
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4408
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4410
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4411
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4414
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4415
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4417
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4418
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4422
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4423
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4425
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4429
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4430
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4432
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4438
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4439
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4441
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4445
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4446
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4448
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4459
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4463
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4464
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4467
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4471
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4472
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4474
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4476
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4478
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4482
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4483
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4486
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4487
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4490
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4493
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4508
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4517
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4518
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4522
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4523
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4526
namespace BoxTrial.VAt_c031
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox4381.whole_ok BoxTrial.VBox4381.node_checks BoxTrial.VBox4381.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4381
/-- archive line 4381: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4381 : BoxMarginAt BoxTrial.VBox4381.target (6/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4381.whole_ok BoxTrial.VBox4381.node_checks (by decide +kernel)
theorem marginK_4381 : BoxMarginAt BoxTrial.VBox4381.target (floorOfK 4000 4381 BoxTrial.VBox4381.target) :=
  boxMarginAt_mono marginAt_4381 (by decide +kernel)
open private BoxTrial.VBox4382.whole_ok BoxTrial.VBox4382.node_checks BoxTrial.VBox4382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4382
/-- archive line 4382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4382 : BoxMarginAt BoxTrial.VBox4382.target (99/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4382.whole_ok BoxTrial.VBox4382.node_checks (by decide +kernel)
theorem marginK_4382 : BoxMarginAt BoxTrial.VBox4382.target (floorOfK 4000 4382 BoxTrial.VBox4382.target) :=
  boxMarginAt_mono marginAt_4382 (by decide +kernel)
open private BoxTrial.VBox4384.whole_ok BoxTrial.VBox4384.node_checks BoxTrial.VBox4384.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4384
/-- archive line 4384: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4384 : BoxMarginAt BoxTrial.VBox4384.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4384.whole_ok BoxTrial.VBox4384.node_checks (by decide +kernel)
theorem marginK_4384 : BoxMarginAt BoxTrial.VBox4384.target (floorOfK 4000 4384 BoxTrial.VBox4384.target) :=
  boxMarginAt_mono marginAt_4384 (by decide +kernel)
open private BoxTrial.VBox4385.whole_ok BoxTrial.VBox4385.node_checks BoxTrial.VBox4385.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4385
/-- archive line 4385: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4385 : BoxMarginAt BoxTrial.VBox4385.target (23/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4385.whole_ok BoxTrial.VBox4385.node_checks (by decide +kernel)
theorem marginK_4385 : BoxMarginAt BoxTrial.VBox4385.target (floorOfK 4000 4385 BoxTrial.VBox4385.target) :=
  boxMarginAt_mono marginAt_4385 (by decide +kernel)
open private BoxTrial.VBox4388.whole_ok BoxTrial.VBox4388.node_checks BoxTrial.VBox4388.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4388
/-- archive line 4388: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4388 : BoxMarginAt BoxTrial.VBox4388.target (41/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4388.whole_ok BoxTrial.VBox4388.node_checks (by decide +kernel)
theorem marginK_4388 : BoxMarginAt BoxTrial.VBox4388.target (floorOfK 4000 4388 BoxTrial.VBox4388.target) :=
  boxMarginAt_mono marginAt_4388 (by decide +kernel)
open private BoxTrial.VBox4389.whole_ok BoxTrial.VBox4389.node_checks BoxTrial.VBox4389.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4389
/-- archive line 4389: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4389 : BoxMarginAt BoxTrial.VBox4389.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4389.whole_ok BoxTrial.VBox4389.node_checks (by decide +kernel)
theorem marginK_4389 : BoxMarginAt BoxTrial.VBox4389.target (floorOfK 4000 4389 BoxTrial.VBox4389.target) :=
  boxMarginAt_mono marginAt_4389 (by decide +kernel)
open private BoxTrial.VBox4391.whole_ok BoxTrial.VBox4391.node_checks BoxTrial.VBox4391.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4391
/-- archive line 4391: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4391 : BoxMarginAt BoxTrial.VBox4391.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox4391.whole_ok BoxTrial.VBox4391.node_checks (by decide +kernel)
theorem marginK_4391 : BoxMarginAt BoxTrial.VBox4391.target (floorOfK 4000 4391 BoxTrial.VBox4391.target) :=
  boxMarginAt_mono marginAt_4391 (by decide +kernel)
open private BoxTrial.VBox4392.whole_ok BoxTrial.VBox4392.node_checks BoxTrial.VBox4392.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4392
/-- archive line 4392: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4392 : BoxMarginAt BoxTrial.VBox4392.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4392.whole_ok BoxTrial.VBox4392.node_checks (by decide +kernel)
theorem marginK_4392 : BoxMarginAt BoxTrial.VBox4392.target (floorOfK 4000 4392 BoxTrial.VBox4392.target) :=
  boxMarginAt_mono marginAt_4392 (by decide +kernel)
open private BoxTrial.VBox4396.whole_ok BoxTrial.VBox4396.node_checks BoxTrial.VBox4396.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4396
/-- archive line 4396: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4396 : BoxMarginAt BoxTrial.VBox4396.target (79/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4396.whole_ok BoxTrial.VBox4396.node_checks (by decide +kernel)
theorem marginK_4396 : BoxMarginAt BoxTrial.VBox4396.target (floorOfK 4000 4396 BoxTrial.VBox4396.target) :=
  boxMarginAt_mono marginAt_4396 (by decide +kernel)
open private BoxTrial.VBox4401.whole_ok BoxTrial.VBox4401.node_checks BoxTrial.VBox4401.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4401
/-- archive line 4401: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4401 : BoxMarginAt BoxTrial.VBox4401.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4401.whole_ok BoxTrial.VBox4401.node_checks (by decide +kernel)
theorem marginK_4401 : BoxMarginAt BoxTrial.VBox4401.target (floorOfK 4000 4401 BoxTrial.VBox4401.target) :=
  boxMarginAt_mono marginAt_4401 (by decide +kernel)
open private BoxTrial.VBox4408.whole_ok BoxTrial.VBox4408.node_checks BoxTrial.VBox4408.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4408
/-- archive line 4408: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4408 : BoxMarginAt BoxTrial.VBox4408.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4408.whole_ok BoxTrial.VBox4408.node_checks (by decide +kernel)
theorem marginK_4408 : BoxMarginAt BoxTrial.VBox4408.target (floorOfK 4000 4408 BoxTrial.VBox4408.target) :=
  boxMarginAt_mono marginAt_4408 (by decide +kernel)
open private BoxTrial.VBox4410.whole_ok BoxTrial.VBox4410.node_checks BoxTrial.VBox4410.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4410
/-- archive line 4410: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4410 : BoxMarginAt BoxTrial.VBox4410.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4410.whole_ok BoxTrial.VBox4410.node_checks (by decide +kernel)
theorem marginK_4410 : BoxMarginAt BoxTrial.VBox4410.target (floorOfK 4000 4410 BoxTrial.VBox4410.target) :=
  boxMarginAt_mono marginAt_4410 (by decide +kernel)
open private BoxTrial.VBox4411.whole_ok BoxTrial.VBox4411.node_checks BoxTrial.VBox4411.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4411
/-- archive line 4411: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4411 : BoxMarginAt BoxTrial.VBox4411.target (3/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4411.whole_ok BoxTrial.VBox4411.node_checks (by decide +kernel)
theorem marginK_4411 : BoxMarginAt BoxTrial.VBox4411.target (floorOfK 4000 4411 BoxTrial.VBox4411.target) :=
  boxMarginAt_mono marginAt_4411 (by decide +kernel)
open private BoxTrial.VBox4414.whole_ok BoxTrial.VBox4414.node_checks BoxTrial.VBox4414.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4414
/-- archive line 4414: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4414 : BoxMarginAt BoxTrial.VBox4414.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4414.whole_ok BoxTrial.VBox4414.node_checks (by decide +kernel)
theorem marginK_4414 : BoxMarginAt BoxTrial.VBox4414.target (floorOfK 4000 4414 BoxTrial.VBox4414.target) :=
  boxMarginAt_mono marginAt_4414 (by decide +kernel)
open private BoxTrial.VBox4415.whole_ok BoxTrial.VBox4415.node_checks BoxTrial.VBox4415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4415
/-- archive line 4415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4415 : BoxMarginAt BoxTrial.VBox4415.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4415.whole_ok BoxTrial.VBox4415.node_checks (by decide +kernel)
theorem marginK_4415 : BoxMarginAt BoxTrial.VBox4415.target (floorOfK 4000 4415 BoxTrial.VBox4415.target) :=
  boxMarginAt_mono marginAt_4415 (by decide +kernel)
open private BoxTrial.VBox4417.whole_ok BoxTrial.VBox4417.node_checks BoxTrial.VBox4417.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4417
/-- archive line 4417: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4417 : BoxMarginAt BoxTrial.VBox4417.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4417.whole_ok BoxTrial.VBox4417.node_checks (by decide +kernel)
theorem marginK_4417 : BoxMarginAt BoxTrial.VBox4417.target (floorOfK 4000 4417 BoxTrial.VBox4417.target) :=
  boxMarginAt_mono marginAt_4417 (by decide +kernel)
open private BoxTrial.VBox4418.whole_ok BoxTrial.VBox4418.node_checks BoxTrial.VBox4418.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4418
/-- archive line 4418: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4418 : BoxMarginAt BoxTrial.VBox4418.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox4418.whole_ok BoxTrial.VBox4418.node_checks (by decide +kernel)
theorem marginK_4418 : BoxMarginAt BoxTrial.VBox4418.target (floorOfK 4000 4418 BoxTrial.VBox4418.target) :=
  boxMarginAt_mono marginAt_4418 (by decide +kernel)
open private BoxTrial.VBox4422.whole_ok BoxTrial.VBox4422.node_checks BoxTrial.VBox4422.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4422
/-- archive line 4422: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4422 : BoxMarginAt BoxTrial.VBox4422.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4422.whole_ok BoxTrial.VBox4422.node_checks (by decide +kernel)
theorem marginK_4422 : BoxMarginAt BoxTrial.VBox4422.target (floorOfK 4000 4422 BoxTrial.VBox4422.target) :=
  boxMarginAt_mono marginAt_4422 (by decide +kernel)
open private BoxTrial.VBox4423.whole_ok BoxTrial.VBox4423.node_checks BoxTrial.VBox4423.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4423
/-- archive line 4423: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4423 : BoxMarginAt BoxTrial.VBox4423.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4423.whole_ok BoxTrial.VBox4423.node_checks (by decide +kernel)
theorem marginK_4423 : BoxMarginAt BoxTrial.VBox4423.target (floorOfK 4000 4423 BoxTrial.VBox4423.target) :=
  boxMarginAt_mono marginAt_4423 (by decide +kernel)
open private BoxTrial.VBox4425.whole_ok BoxTrial.VBox4425.node_checks BoxTrial.VBox4425.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4425
/-- archive line 4425: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4425 : BoxMarginAt BoxTrial.VBox4425.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4425.whole_ok BoxTrial.VBox4425.node_checks (by decide +kernel)
theorem marginK_4425 : BoxMarginAt BoxTrial.VBox4425.target (floorOfK 4000 4425 BoxTrial.VBox4425.target) :=
  boxMarginAt_mono marginAt_4425 (by decide +kernel)
open private BoxTrial.VBox4429.whole_ok BoxTrial.VBox4429.node_checks BoxTrial.VBox4429.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4429
/-- archive line 4429: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4429 : BoxMarginAt BoxTrial.VBox4429.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4429.whole_ok BoxTrial.VBox4429.node_checks (by decide +kernel)
theorem marginK_4429 : BoxMarginAt BoxTrial.VBox4429.target (floorOfK 4000 4429 BoxTrial.VBox4429.target) :=
  boxMarginAt_mono marginAt_4429 (by decide +kernel)
open private BoxTrial.VBox4430.whole_ok BoxTrial.VBox4430.node_checks BoxTrial.VBox4430.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4430
/-- archive line 4430: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4430 : BoxMarginAt BoxTrial.VBox4430.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4430.whole_ok BoxTrial.VBox4430.node_checks (by decide +kernel)
theorem marginK_4430 : BoxMarginAt BoxTrial.VBox4430.target (floorOfK 4000 4430 BoxTrial.VBox4430.target) :=
  boxMarginAt_mono marginAt_4430 (by decide +kernel)
open private BoxTrial.VBox4432.whole_ok BoxTrial.VBox4432.node_checks BoxTrial.VBox4432.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4432
/-- archive line 4432: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4432 : BoxMarginAt BoxTrial.VBox4432.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4432.whole_ok BoxTrial.VBox4432.node_checks (by decide +kernel)
theorem marginK_4432 : BoxMarginAt BoxTrial.VBox4432.target (floorOfK 4000 4432 BoxTrial.VBox4432.target) :=
  boxMarginAt_mono marginAt_4432 (by decide +kernel)
open private BoxTrial.VBox4438.whole_ok BoxTrial.VBox4438.node_checks BoxTrial.VBox4438.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4438
/-- archive line 4438: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4438 : BoxMarginAt BoxTrial.VBox4438.target (69/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4438.whole_ok BoxTrial.VBox4438.node_checks (by decide +kernel)
theorem marginK_4438 : BoxMarginAt BoxTrial.VBox4438.target (floorOfK 4000 4438 BoxTrial.VBox4438.target) :=
  boxMarginAt_mono marginAt_4438 (by decide +kernel)
open private BoxTrial.VBox4439.whole_ok BoxTrial.VBox4439.node_checks BoxTrial.VBox4439.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4439
/-- archive line 4439: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4439 : BoxMarginAt BoxTrial.VBox4439.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4439.whole_ok BoxTrial.VBox4439.node_checks (by decide +kernel)
theorem marginK_4439 : BoxMarginAt BoxTrial.VBox4439.target (floorOfK 4000 4439 BoxTrial.VBox4439.target) :=
  boxMarginAt_mono marginAt_4439 (by decide +kernel)
open private BoxTrial.VBox4441.whole_ok BoxTrial.VBox4441.node_checks BoxTrial.VBox4441.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4441
/-- archive line 4441: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4441 : BoxMarginAt BoxTrial.VBox4441.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4441.whole_ok BoxTrial.VBox4441.node_checks (by decide +kernel)
theorem marginK_4441 : BoxMarginAt BoxTrial.VBox4441.target (floorOfK 4000 4441 BoxTrial.VBox4441.target) :=
  boxMarginAt_mono marginAt_4441 (by decide +kernel)
open private BoxTrial.VBox4445.whole_ok BoxTrial.VBox4445.node_checks BoxTrial.VBox4445.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4445
/-- archive line 4445: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4445 : BoxMarginAt BoxTrial.VBox4445.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4445.whole_ok BoxTrial.VBox4445.node_checks (by decide +kernel)
theorem marginK_4445 : BoxMarginAt BoxTrial.VBox4445.target (floorOfK 4000 4445 BoxTrial.VBox4445.target) :=
  boxMarginAt_mono marginAt_4445 (by decide +kernel)
open private BoxTrial.VBox4446.whole_ok BoxTrial.VBox4446.node_checks BoxTrial.VBox4446.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4446
/-- archive line 4446: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4446 : BoxMarginAt BoxTrial.VBox4446.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4446.whole_ok BoxTrial.VBox4446.node_checks (by decide +kernel)
theorem marginK_4446 : BoxMarginAt BoxTrial.VBox4446.target (floorOfK 4000 4446 BoxTrial.VBox4446.target) :=
  boxMarginAt_mono marginAt_4446 (by decide +kernel)
open private BoxTrial.VBox4448.whole_ok BoxTrial.VBox4448.node_checks BoxTrial.VBox4448.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4448
/-- archive line 4448: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4448 : BoxMarginAt BoxTrial.VBox4448.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4448.whole_ok BoxTrial.VBox4448.node_checks (by decide +kernel)
theorem marginK_4448 : BoxMarginAt BoxTrial.VBox4448.target (floorOfK 4000 4448 BoxTrial.VBox4448.target) :=
  boxMarginAt_mono marginAt_4448 (by decide +kernel)
open private BoxTrial.VBox4459.whole_ok BoxTrial.VBox4459.node_checks BoxTrial.VBox4459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4459
/-- archive line 4459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4459 : BoxMarginAt BoxTrial.VBox4459.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4459.whole_ok BoxTrial.VBox4459.node_checks (by decide +kernel)
theorem marginK_4459 : BoxMarginAt BoxTrial.VBox4459.target (floorOfK 4000 4459 BoxTrial.VBox4459.target) :=
  boxMarginAt_mono marginAt_4459 (by decide +kernel)
open private BoxTrial.VBox4463.whole_ok BoxTrial.VBox4463.node_checks BoxTrial.VBox4463.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4463
/-- archive line 4463: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4463 : BoxMarginAt BoxTrial.VBox4463.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4463.whole_ok BoxTrial.VBox4463.node_checks (by decide +kernel)
theorem marginK_4463 : BoxMarginAt BoxTrial.VBox4463.target (floorOfK 4000 4463 BoxTrial.VBox4463.target) :=
  boxMarginAt_mono marginAt_4463 (by decide +kernel)
open private BoxTrial.VBox4464.whole_ok BoxTrial.VBox4464.node_checks BoxTrial.VBox4464.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4464
/-- archive line 4464: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4464 : BoxMarginAt BoxTrial.VBox4464.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4464.whole_ok BoxTrial.VBox4464.node_checks (by decide +kernel)
theorem marginK_4464 : BoxMarginAt BoxTrial.VBox4464.target (floorOfK 4000 4464 BoxTrial.VBox4464.target) :=
  boxMarginAt_mono marginAt_4464 (by decide +kernel)
open private BoxTrial.VBox4467.whole_ok BoxTrial.VBox4467.node_checks BoxTrial.VBox4467.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4467
/-- archive line 4467: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4467 : BoxMarginAt BoxTrial.VBox4467.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4467.whole_ok BoxTrial.VBox4467.node_checks (by decide +kernel)
theorem marginK_4467 : BoxMarginAt BoxTrial.VBox4467.target (floorOfK 4000 4467 BoxTrial.VBox4467.target) :=
  boxMarginAt_mono marginAt_4467 (by decide +kernel)
open private BoxTrial.VBox4471.whole_ok BoxTrial.VBox4471.node_checks BoxTrial.VBox4471.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4471
/-- archive line 4471: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4471 : BoxMarginAt BoxTrial.VBox4471.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4471.whole_ok BoxTrial.VBox4471.node_checks (by decide +kernel)
theorem marginK_4471 : BoxMarginAt BoxTrial.VBox4471.target (floorOfK 4000 4471 BoxTrial.VBox4471.target) :=
  boxMarginAt_mono marginAt_4471 (by decide +kernel)
open private BoxTrial.VBox4472.whole_ok BoxTrial.VBox4472.node_checks BoxTrial.VBox4472.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4472
/-- archive line 4472: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4472 : BoxMarginAt BoxTrial.VBox4472.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4472.whole_ok BoxTrial.VBox4472.node_checks (by decide +kernel)
theorem marginK_4472 : BoxMarginAt BoxTrial.VBox4472.target (floorOfK 4000 4472 BoxTrial.VBox4472.target) :=
  boxMarginAt_mono marginAt_4472 (by decide +kernel)
open private BoxTrial.VBox4474.whole_ok BoxTrial.VBox4474.node_checks BoxTrial.VBox4474.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4474
/-- archive line 4474: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4474 : BoxMarginAt BoxTrial.VBox4474.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4474.whole_ok BoxTrial.VBox4474.node_checks (by decide +kernel)
theorem marginK_4474 : BoxMarginAt BoxTrial.VBox4474.target (floorOfK 4000 4474 BoxTrial.VBox4474.target) :=
  boxMarginAt_mono marginAt_4474 (by decide +kernel)
open private BoxTrial.VBox4476.whole_ok BoxTrial.VBox4476.node_checks BoxTrial.VBox4476.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4476
/-- archive line 4476: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4476 : BoxMarginAt BoxTrial.VBox4476.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4476.whole_ok BoxTrial.VBox4476.node_checks (by decide +kernel)
theorem marginK_4476 : BoxMarginAt BoxTrial.VBox4476.target (floorOfK 4000 4476 BoxTrial.VBox4476.target) :=
  boxMarginAt_mono marginAt_4476 (by decide +kernel)
open private BoxTrial.VBox4478.whole_ok BoxTrial.VBox4478.node_checks BoxTrial.VBox4478.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4478
/-- archive line 4478: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4478 : BoxMarginAt BoxTrial.VBox4478.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4478.whole_ok BoxTrial.VBox4478.node_checks (by decide +kernel)
theorem marginK_4478 : BoxMarginAt BoxTrial.VBox4478.target (floorOfK 4000 4478 BoxTrial.VBox4478.target) :=
  boxMarginAt_mono marginAt_4478 (by decide +kernel)
open private BoxTrial.VBox4482.whole_ok BoxTrial.VBox4482.node_checks BoxTrial.VBox4482.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4482
/-- archive line 4482: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4482 : BoxMarginAt BoxTrial.VBox4482.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4482.whole_ok BoxTrial.VBox4482.node_checks (by decide +kernel)
theorem marginK_4482 : BoxMarginAt BoxTrial.VBox4482.target (floorOfK 4000 4482 BoxTrial.VBox4482.target) :=
  boxMarginAt_mono marginAt_4482 (by decide +kernel)
open private BoxTrial.VBox4483.whole_ok BoxTrial.VBox4483.node_checks BoxTrial.VBox4483.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4483
/-- archive line 4483: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4483 : BoxMarginAt BoxTrial.VBox4483.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4483.whole_ok BoxTrial.VBox4483.node_checks (by decide +kernel)
theorem marginK_4483 : BoxMarginAt BoxTrial.VBox4483.target (floorOfK 4000 4483 BoxTrial.VBox4483.target) :=
  boxMarginAt_mono marginAt_4483 (by decide +kernel)
open private BoxTrial.VBox4486.whole_ok BoxTrial.VBox4486.node_checks BoxTrial.VBox4486.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4486
/-- archive line 4486: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4486 : BoxMarginAt BoxTrial.VBox4486.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4486.whole_ok BoxTrial.VBox4486.node_checks (by decide +kernel)
theorem marginK_4486 : BoxMarginAt BoxTrial.VBox4486.target (floorOfK 4000 4486 BoxTrial.VBox4486.target) :=
  boxMarginAt_mono marginAt_4486 (by decide +kernel)
open private BoxTrial.VBox4487.whole_ok BoxTrial.VBox4487.node_checks BoxTrial.VBox4487.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4487
/-- archive line 4487: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4487 : BoxMarginAt BoxTrial.VBox4487.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4487.whole_ok BoxTrial.VBox4487.node_checks (by decide +kernel)
theorem marginK_4487 : BoxMarginAt BoxTrial.VBox4487.target (floorOfK 4000 4487 BoxTrial.VBox4487.target) :=
  boxMarginAt_mono marginAt_4487 (by decide +kernel)
open private BoxTrial.VBox4490.whole_ok BoxTrial.VBox4490.node_checks BoxTrial.VBox4490.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4490
/-- archive line 4490: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4490 : BoxMarginAt BoxTrial.VBox4490.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4490.whole_ok BoxTrial.VBox4490.node_checks (by decide +kernel)
theorem marginK_4490 : BoxMarginAt BoxTrial.VBox4490.target (floorOfK 4000 4490 BoxTrial.VBox4490.target) :=
  boxMarginAt_mono marginAt_4490 (by decide +kernel)
open private BoxTrial.VBox4493.whole_ok BoxTrial.VBox4493.node_checks BoxTrial.VBox4493.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4493
/-- archive line 4493: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4493 : BoxMarginAt BoxTrial.VBox4493.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4493.whole_ok BoxTrial.VBox4493.node_checks (by decide +kernel)
theorem marginK_4493 : BoxMarginAt BoxTrial.VBox4493.target (floorOfK 4000 4493 BoxTrial.VBox4493.target) :=
  boxMarginAt_mono marginAt_4493 (by decide +kernel)
open private BoxTrial.VBox4508.whole_ok BoxTrial.VBox4508.node_checks BoxTrial.VBox4508.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4508
/-- archive line 4508: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4508 : BoxMarginAt BoxTrial.VBox4508.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4508.whole_ok BoxTrial.VBox4508.node_checks (by decide +kernel)
theorem marginK_4508 : BoxMarginAt BoxTrial.VBox4508.target (floorOfK 4000 4508 BoxTrial.VBox4508.target) :=
  boxMarginAt_mono marginAt_4508 (by decide +kernel)
open private BoxTrial.VBox4517.whole_ok BoxTrial.VBox4517.node_checks BoxTrial.VBox4517.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4517
/-- archive line 4517: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4517 : BoxMarginAt BoxTrial.VBox4517.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4517.whole_ok BoxTrial.VBox4517.node_checks (by decide +kernel)
theorem marginK_4517 : BoxMarginAt BoxTrial.VBox4517.target (floorOfK 4000 4517 BoxTrial.VBox4517.target) :=
  boxMarginAt_mono marginAt_4517 (by decide +kernel)
open private BoxTrial.VBox4518.whole_ok BoxTrial.VBox4518.node_checks BoxTrial.VBox4518.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4518
/-- archive line 4518: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4518 : BoxMarginAt BoxTrial.VBox4518.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4518.whole_ok BoxTrial.VBox4518.node_checks (by decide +kernel)
theorem marginK_4518 : BoxMarginAt BoxTrial.VBox4518.target (floorOfK 4000 4518 BoxTrial.VBox4518.target) :=
  boxMarginAt_mono marginAt_4518 (by decide +kernel)
open private BoxTrial.VBox4522.whole_ok BoxTrial.VBox4522.node_checks BoxTrial.VBox4522.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4522
/-- archive line 4522: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4522 : BoxMarginAt BoxTrial.VBox4522.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4522.whole_ok BoxTrial.VBox4522.node_checks (by decide +kernel)
theorem marginK_4522 : BoxMarginAt BoxTrial.VBox4522.target (floorOfK 4000 4522 BoxTrial.VBox4522.target) :=
  boxMarginAt_mono marginAt_4522 (by decide +kernel)
open private BoxTrial.VBox4523.whole_ok BoxTrial.VBox4523.node_checks BoxTrial.VBox4523.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4523
/-- archive line 4523: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4523 : BoxMarginAt BoxTrial.VBox4523.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4523.whole_ok BoxTrial.VBox4523.node_checks (by decide +kernel)
theorem marginK_4523 : BoxMarginAt BoxTrial.VBox4523.target (floorOfK 4000 4523 BoxTrial.VBox4523.target) :=
  boxMarginAt_mono marginAt_4523 (by decide +kernel)
open private BoxTrial.VBox4526.whole_ok BoxTrial.VBox4526.node_checks BoxTrial.VBox4526.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4526
/-- archive line 4526: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4526 : BoxMarginAt BoxTrial.VBox4526.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4526.whole_ok BoxTrial.VBox4526.node_checks (by decide +kernel)
theorem marginK_4526 : BoxMarginAt BoxTrial.VBox4526.target (floorOfK 4000 4526 BoxTrial.VBox4526.target) :=
  boxMarginAt_mono marginAt_4526 (by decide +kernel)
end BoxTrial.VAt_c031
