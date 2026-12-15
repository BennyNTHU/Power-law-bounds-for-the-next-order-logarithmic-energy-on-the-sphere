import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14380
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14382
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14383
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14386
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14387
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14389
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14390
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14395
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14396
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14398
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14399
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14402
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14403
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14405
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14406
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14410
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14411
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14413
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14415
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14419
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14420
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14422
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14430
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14434
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14435
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14439
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14443
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14444
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14450
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14451
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14453
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14454
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14457
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14459
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14460
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14462
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14464
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14465
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14469
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14470
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14472
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14473
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14477
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14478
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14480
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14481
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14484
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14485
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14487
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14488
namespace BoxTrial.VAt_c096
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox14380.whole_ok BoxTrial.VBox14380.node_checks BoxTrial.VBox14380.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14380
/-- archive line 14380: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14380 : BoxMarginAt BoxTrial.VBox14380.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14380.whole_ok BoxTrial.VBox14380.node_checks (by decide +kernel)
theorem marginK_14380 : BoxMarginAt BoxTrial.VBox14380.target (floorOfK 4000 14380 BoxTrial.VBox14380.target) :=
  boxMarginAt_mono marginAt_14380 (by decide +kernel)
open private BoxTrial.VBox14382.whole_ok BoxTrial.VBox14382.node_checks BoxTrial.VBox14382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14382
/-- archive line 14382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14382 : BoxMarginAt BoxTrial.VBox14382.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14382.whole_ok BoxTrial.VBox14382.node_checks (by decide +kernel)
theorem marginK_14382 : BoxMarginAt BoxTrial.VBox14382.target (floorOfK 4000 14382 BoxTrial.VBox14382.target) :=
  boxMarginAt_mono marginAt_14382 (by decide +kernel)
open private BoxTrial.VBox14383.whole_ok BoxTrial.VBox14383.node_checks BoxTrial.VBox14383.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14383
/-- archive line 14383: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14383 : BoxMarginAt BoxTrial.VBox14383.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14383.whole_ok BoxTrial.VBox14383.node_checks (by decide +kernel)
theorem marginK_14383 : BoxMarginAt BoxTrial.VBox14383.target (floorOfK 4000 14383 BoxTrial.VBox14383.target) :=
  boxMarginAt_mono marginAt_14383 (by decide +kernel)
open private BoxTrial.VBox14386.whole_ok BoxTrial.VBox14386.node_checks BoxTrial.VBox14386.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14386
/-- archive line 14386: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14386 : BoxMarginAt BoxTrial.VBox14386.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14386.whole_ok BoxTrial.VBox14386.node_checks (by decide +kernel)
theorem marginK_14386 : BoxMarginAt BoxTrial.VBox14386.target (floorOfK 4000 14386 BoxTrial.VBox14386.target) :=
  boxMarginAt_mono marginAt_14386 (by decide +kernel)
open private BoxTrial.VBox14387.whole_ok BoxTrial.VBox14387.node_checks BoxTrial.VBox14387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14387
/-- archive line 14387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14387 : BoxMarginAt BoxTrial.VBox14387.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14387.whole_ok BoxTrial.VBox14387.node_checks (by decide +kernel)
theorem marginK_14387 : BoxMarginAt BoxTrial.VBox14387.target (floorOfK 4000 14387 BoxTrial.VBox14387.target) :=
  boxMarginAt_mono marginAt_14387 (by decide +kernel)
open private BoxTrial.VBox14389.whole_ok BoxTrial.VBox14389.node_checks BoxTrial.VBox14389.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14389
/-- archive line 14389: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14389 : BoxMarginAt BoxTrial.VBox14389.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14389.whole_ok BoxTrial.VBox14389.node_checks (by decide +kernel)
theorem marginK_14389 : BoxMarginAt BoxTrial.VBox14389.target (floorOfK 4000 14389 BoxTrial.VBox14389.target) :=
  boxMarginAt_mono marginAt_14389 (by decide +kernel)
open private BoxTrial.VBox14390.whole_ok BoxTrial.VBox14390.node_checks BoxTrial.VBox14390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14390
/-- archive line 14390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14390 : BoxMarginAt BoxTrial.VBox14390.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14390.whole_ok BoxTrial.VBox14390.node_checks (by decide +kernel)
theorem marginK_14390 : BoxMarginAt BoxTrial.VBox14390.target (floorOfK 4000 14390 BoxTrial.VBox14390.target) :=
  boxMarginAt_mono marginAt_14390 (by decide +kernel)
open private BoxTrial.VBox14395.whole_ok BoxTrial.VBox14395.node_checks BoxTrial.VBox14395.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14395
/-- archive line 14395: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14395 : BoxMarginAt BoxTrial.VBox14395.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14395.whole_ok BoxTrial.VBox14395.node_checks (by decide +kernel)
theorem marginK_14395 : BoxMarginAt BoxTrial.VBox14395.target (floorOfK 4000 14395 BoxTrial.VBox14395.target) :=
  boxMarginAt_mono marginAt_14395 (by decide +kernel)
open private BoxTrial.VBox14396.whole_ok BoxTrial.VBox14396.node_checks BoxTrial.VBox14396.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14396
/-- archive line 14396: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14396 : BoxMarginAt BoxTrial.VBox14396.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14396.whole_ok BoxTrial.VBox14396.node_checks (by decide +kernel)
theorem marginK_14396 : BoxMarginAt BoxTrial.VBox14396.target (floorOfK 4000 14396 BoxTrial.VBox14396.target) :=
  boxMarginAt_mono marginAt_14396 (by decide +kernel)
open private BoxTrial.VBox14398.whole_ok BoxTrial.VBox14398.node_checks BoxTrial.VBox14398.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14398
/-- archive line 14398: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14398 : BoxMarginAt BoxTrial.VBox14398.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14398.whole_ok BoxTrial.VBox14398.node_checks (by decide +kernel)
theorem marginK_14398 : BoxMarginAt BoxTrial.VBox14398.target (floorOfK 4000 14398 BoxTrial.VBox14398.target) :=
  boxMarginAt_mono marginAt_14398 (by decide +kernel)
open private BoxTrial.VBox14399.whole_ok BoxTrial.VBox14399.node_checks BoxTrial.VBox14399.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14399
/-- archive line 14399: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14399 : BoxMarginAt BoxTrial.VBox14399.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14399.whole_ok BoxTrial.VBox14399.node_checks (by decide +kernel)
theorem marginK_14399 : BoxMarginAt BoxTrial.VBox14399.target (floorOfK 4000 14399 BoxTrial.VBox14399.target) :=
  boxMarginAt_mono marginAt_14399 (by decide +kernel)
open private BoxTrial.VBox14402.whole_ok BoxTrial.VBox14402.node_checks BoxTrial.VBox14402.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14402
/-- archive line 14402: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14402 : BoxMarginAt BoxTrial.VBox14402.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14402.whole_ok BoxTrial.VBox14402.node_checks (by decide +kernel)
theorem marginK_14402 : BoxMarginAt BoxTrial.VBox14402.target (floorOfK 4000 14402 BoxTrial.VBox14402.target) :=
  boxMarginAt_mono marginAt_14402 (by decide +kernel)
open private BoxTrial.VBox14403.whole_ok BoxTrial.VBox14403.node_checks BoxTrial.VBox14403.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14403
/-- archive line 14403: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14403 : BoxMarginAt BoxTrial.VBox14403.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14403.whole_ok BoxTrial.VBox14403.node_checks (by decide +kernel)
theorem marginK_14403 : BoxMarginAt BoxTrial.VBox14403.target (floorOfK 4000 14403 BoxTrial.VBox14403.target) :=
  boxMarginAt_mono marginAt_14403 (by decide +kernel)
open private BoxTrial.VBox14405.whole_ok BoxTrial.VBox14405.node_checks BoxTrial.VBox14405.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14405
/-- archive line 14405: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14405 : BoxMarginAt BoxTrial.VBox14405.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14405.whole_ok BoxTrial.VBox14405.node_checks (by decide +kernel)
theorem marginK_14405 : BoxMarginAt BoxTrial.VBox14405.target (floorOfK 4000 14405 BoxTrial.VBox14405.target) :=
  boxMarginAt_mono marginAt_14405 (by decide +kernel)
open private BoxTrial.VBox14406.whole_ok BoxTrial.VBox14406.node_checks BoxTrial.VBox14406.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14406
/-- archive line 14406: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14406 : BoxMarginAt BoxTrial.VBox14406.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14406.whole_ok BoxTrial.VBox14406.node_checks (by decide +kernel)
theorem marginK_14406 : BoxMarginAt BoxTrial.VBox14406.target (floorOfK 4000 14406 BoxTrial.VBox14406.target) :=
  boxMarginAt_mono marginAt_14406 (by decide +kernel)
open private BoxTrial.VBox14410.whole_ok BoxTrial.VBox14410.node_checks BoxTrial.VBox14410.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14410
/-- archive line 14410: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14410 : BoxMarginAt BoxTrial.VBox14410.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14410.whole_ok BoxTrial.VBox14410.node_checks (by decide +kernel)
theorem marginK_14410 : BoxMarginAt BoxTrial.VBox14410.target (floorOfK 4000 14410 BoxTrial.VBox14410.target) :=
  boxMarginAt_mono marginAt_14410 (by decide +kernel)
open private BoxTrial.VBox14411.whole_ok BoxTrial.VBox14411.node_checks BoxTrial.VBox14411.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14411
/-- archive line 14411: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14411 : BoxMarginAt BoxTrial.VBox14411.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14411.whole_ok BoxTrial.VBox14411.node_checks (by decide +kernel)
theorem marginK_14411 : BoxMarginAt BoxTrial.VBox14411.target (floorOfK 4000 14411 BoxTrial.VBox14411.target) :=
  boxMarginAt_mono marginAt_14411 (by decide +kernel)
open private BoxTrial.VBox14413.whole_ok BoxTrial.VBox14413.node_checks BoxTrial.VBox14413.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14413
/-- archive line 14413: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14413 : BoxMarginAt BoxTrial.VBox14413.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14413.whole_ok BoxTrial.VBox14413.node_checks (by decide +kernel)
theorem marginK_14413 : BoxMarginAt BoxTrial.VBox14413.target (floorOfK 4000 14413 BoxTrial.VBox14413.target) :=
  boxMarginAt_mono marginAt_14413 (by decide +kernel)
open private BoxTrial.VBox14415.whole_ok BoxTrial.VBox14415.node_checks BoxTrial.VBox14415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14415
/-- archive line 14415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14415 : BoxMarginAt BoxTrial.VBox14415.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14415.whole_ok BoxTrial.VBox14415.node_checks (by decide +kernel)
theorem marginK_14415 : BoxMarginAt BoxTrial.VBox14415.target (floorOfK 4000 14415 BoxTrial.VBox14415.target) :=
  boxMarginAt_mono marginAt_14415 (by decide +kernel)
open private BoxTrial.VBox14419.whole_ok BoxTrial.VBox14419.node_checks BoxTrial.VBox14419.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14419
/-- archive line 14419: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14419 : BoxMarginAt BoxTrial.VBox14419.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14419.whole_ok BoxTrial.VBox14419.node_checks (by decide +kernel)
theorem marginK_14419 : BoxMarginAt BoxTrial.VBox14419.target (floorOfK 4000 14419 BoxTrial.VBox14419.target) :=
  boxMarginAt_mono marginAt_14419 (by decide +kernel)
open private BoxTrial.VBox14420.whole_ok BoxTrial.VBox14420.node_checks BoxTrial.VBox14420.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14420
/-- archive line 14420: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14420 : BoxMarginAt BoxTrial.VBox14420.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14420.whole_ok BoxTrial.VBox14420.node_checks (by decide +kernel)
theorem marginK_14420 : BoxMarginAt BoxTrial.VBox14420.target (floorOfK 4000 14420 BoxTrial.VBox14420.target) :=
  boxMarginAt_mono marginAt_14420 (by decide +kernel)
open private BoxTrial.VBox14422.whole_ok BoxTrial.VBox14422.node_checks BoxTrial.VBox14422.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14422
/-- archive line 14422: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14422 : BoxMarginAt BoxTrial.VBox14422.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14422.whole_ok BoxTrial.VBox14422.node_checks (by decide +kernel)
theorem marginK_14422 : BoxMarginAt BoxTrial.VBox14422.target (floorOfK 4000 14422 BoxTrial.VBox14422.target) :=
  boxMarginAt_mono marginAt_14422 (by decide +kernel)
open private BoxTrial.VBox14430.whole_ok BoxTrial.VBox14430.node_checks BoxTrial.VBox14430.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14430
/-- archive line 14430: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14430 : BoxMarginAt BoxTrial.VBox14430.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14430.whole_ok BoxTrial.VBox14430.node_checks (by decide +kernel)
theorem marginK_14430 : BoxMarginAt BoxTrial.VBox14430.target (floorOfK 4000 14430 BoxTrial.VBox14430.target) :=
  boxMarginAt_mono marginAt_14430 (by decide +kernel)
open private BoxTrial.VBox14434.whole_ok BoxTrial.VBox14434.node_checks BoxTrial.VBox14434.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14434
/-- archive line 14434: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14434 : BoxMarginAt BoxTrial.VBox14434.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14434.whole_ok BoxTrial.VBox14434.node_checks (by decide +kernel)
theorem marginK_14434 : BoxMarginAt BoxTrial.VBox14434.target (floorOfK 4000 14434 BoxTrial.VBox14434.target) :=
  boxMarginAt_mono marginAt_14434 (by decide +kernel)
open private BoxTrial.VBox14435.whole_ok BoxTrial.VBox14435.node_checks BoxTrial.VBox14435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14435
/-- archive line 14435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14435 : BoxMarginAt BoxTrial.VBox14435.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14435.whole_ok BoxTrial.VBox14435.node_checks (by decide +kernel)
theorem marginK_14435 : BoxMarginAt BoxTrial.VBox14435.target (floorOfK 4000 14435 BoxTrial.VBox14435.target) :=
  boxMarginAt_mono marginAt_14435 (by decide +kernel)
open private BoxTrial.VBox14439.whole_ok BoxTrial.VBox14439.node_checks BoxTrial.VBox14439.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14439
/-- archive line 14439: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14439 : BoxMarginAt BoxTrial.VBox14439.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14439.whole_ok BoxTrial.VBox14439.node_checks (by decide +kernel)
theorem marginK_14439 : BoxMarginAt BoxTrial.VBox14439.target (floorOfK 4000 14439 BoxTrial.VBox14439.target) :=
  boxMarginAt_mono marginAt_14439 (by decide +kernel)
open private BoxTrial.VBox14443.whole_ok BoxTrial.VBox14443.node_checks BoxTrial.VBox14443.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14443
/-- archive line 14443: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14443 : BoxMarginAt BoxTrial.VBox14443.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14443.whole_ok BoxTrial.VBox14443.node_checks (by decide +kernel)
theorem marginK_14443 : BoxMarginAt BoxTrial.VBox14443.target (floorOfK 4000 14443 BoxTrial.VBox14443.target) :=
  boxMarginAt_mono marginAt_14443 (by decide +kernel)
open private BoxTrial.VBox14444.whole_ok BoxTrial.VBox14444.node_checks BoxTrial.VBox14444.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14444
/-- archive line 14444: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14444 : BoxMarginAt BoxTrial.VBox14444.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14444.whole_ok BoxTrial.VBox14444.node_checks (by decide +kernel)
theorem marginK_14444 : BoxMarginAt BoxTrial.VBox14444.target (floorOfK 4000 14444 BoxTrial.VBox14444.target) :=
  boxMarginAt_mono marginAt_14444 (by decide +kernel)
open private BoxTrial.VBox14450.whole_ok BoxTrial.VBox14450.node_checks BoxTrial.VBox14450.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14450
/-- archive line 14450: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14450 : BoxMarginAt BoxTrial.VBox14450.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14450.whole_ok BoxTrial.VBox14450.node_checks (by decide +kernel)
theorem marginK_14450 : BoxMarginAt BoxTrial.VBox14450.target (floorOfK 4000 14450 BoxTrial.VBox14450.target) :=
  boxMarginAt_mono marginAt_14450 (by decide +kernel)
open private BoxTrial.VBox14451.whole_ok BoxTrial.VBox14451.node_checks BoxTrial.VBox14451.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14451
/-- archive line 14451: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14451 : BoxMarginAt BoxTrial.VBox14451.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14451.whole_ok BoxTrial.VBox14451.node_checks (by decide +kernel)
theorem marginK_14451 : BoxMarginAt BoxTrial.VBox14451.target (floorOfK 4000 14451 BoxTrial.VBox14451.target) :=
  boxMarginAt_mono marginAt_14451 (by decide +kernel)
open private BoxTrial.VBox14453.whole_ok BoxTrial.VBox14453.node_checks BoxTrial.VBox14453.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14453
/-- archive line 14453: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14453 : BoxMarginAt BoxTrial.VBox14453.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14453.whole_ok BoxTrial.VBox14453.node_checks (by decide +kernel)
theorem marginK_14453 : BoxMarginAt BoxTrial.VBox14453.target (floorOfK 4000 14453 BoxTrial.VBox14453.target) :=
  boxMarginAt_mono marginAt_14453 (by decide +kernel)
open private BoxTrial.VBox14454.whole_ok BoxTrial.VBox14454.node_checks BoxTrial.VBox14454.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14454
/-- archive line 14454: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14454 : BoxMarginAt BoxTrial.VBox14454.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14454.whole_ok BoxTrial.VBox14454.node_checks (by decide +kernel)
theorem marginK_14454 : BoxMarginAt BoxTrial.VBox14454.target (floorOfK 4000 14454 BoxTrial.VBox14454.target) :=
  boxMarginAt_mono marginAt_14454 (by decide +kernel)
open private BoxTrial.VBox14457.whole_ok BoxTrial.VBox14457.node_checks BoxTrial.VBox14457.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14457
/-- archive line 14457: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14457 : BoxMarginAt BoxTrial.VBox14457.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14457.whole_ok BoxTrial.VBox14457.node_checks (by decide +kernel)
theorem marginK_14457 : BoxMarginAt BoxTrial.VBox14457.target (floorOfK 4000 14457 BoxTrial.VBox14457.target) :=
  boxMarginAt_mono marginAt_14457 (by decide +kernel)
open private BoxTrial.VBox14459.whole_ok BoxTrial.VBox14459.node_checks BoxTrial.VBox14459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14459
/-- archive line 14459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14459 : BoxMarginAt BoxTrial.VBox14459.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14459.whole_ok BoxTrial.VBox14459.node_checks (by decide +kernel)
theorem marginK_14459 : BoxMarginAt BoxTrial.VBox14459.target (floorOfK 4000 14459 BoxTrial.VBox14459.target) :=
  boxMarginAt_mono marginAt_14459 (by decide +kernel)
open private BoxTrial.VBox14460.whole_ok BoxTrial.VBox14460.node_checks BoxTrial.VBox14460.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14460
/-- archive line 14460: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14460 : BoxMarginAt BoxTrial.VBox14460.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14460.whole_ok BoxTrial.VBox14460.node_checks (by decide +kernel)
theorem marginK_14460 : BoxMarginAt BoxTrial.VBox14460.target (floorOfK 4000 14460 BoxTrial.VBox14460.target) :=
  boxMarginAt_mono marginAt_14460 (by decide +kernel)
open private BoxTrial.VBox14462.whole_ok BoxTrial.VBox14462.node_checks BoxTrial.VBox14462.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14462
/-- archive line 14462: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14462 : BoxMarginAt BoxTrial.VBox14462.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14462.whole_ok BoxTrial.VBox14462.node_checks (by decide +kernel)
theorem marginK_14462 : BoxMarginAt BoxTrial.VBox14462.target (floorOfK 4000 14462 BoxTrial.VBox14462.target) :=
  boxMarginAt_mono marginAt_14462 (by decide +kernel)
open private BoxTrial.VBox14464.whole_ok BoxTrial.VBox14464.node_checks BoxTrial.VBox14464.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14464
/-- archive line 14464: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14464 : BoxMarginAt BoxTrial.VBox14464.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14464.whole_ok BoxTrial.VBox14464.node_checks (by decide +kernel)
theorem marginK_14464 : BoxMarginAt BoxTrial.VBox14464.target (floorOfK 4000 14464 BoxTrial.VBox14464.target) :=
  boxMarginAt_mono marginAt_14464 (by decide +kernel)
open private BoxTrial.VBox14465.whole_ok BoxTrial.VBox14465.node_checks BoxTrial.VBox14465.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14465
/-- archive line 14465: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14465 : BoxMarginAt BoxTrial.VBox14465.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14465.whole_ok BoxTrial.VBox14465.node_checks (by decide +kernel)
theorem marginK_14465 : BoxMarginAt BoxTrial.VBox14465.target (floorOfK 4000 14465 BoxTrial.VBox14465.target) :=
  boxMarginAt_mono marginAt_14465 (by decide +kernel)
open private BoxTrial.VBox14469.whole_ok BoxTrial.VBox14469.node_checks BoxTrial.VBox14469.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14469
/-- archive line 14469: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14469 : BoxMarginAt BoxTrial.VBox14469.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14469.whole_ok BoxTrial.VBox14469.node_checks (by decide +kernel)
theorem marginK_14469 : BoxMarginAt BoxTrial.VBox14469.target (floorOfK 4000 14469 BoxTrial.VBox14469.target) :=
  boxMarginAt_mono marginAt_14469 (by decide +kernel)
open private BoxTrial.VBox14470.whole_ok BoxTrial.VBox14470.node_checks BoxTrial.VBox14470.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14470
/-- archive line 14470: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14470 : BoxMarginAt BoxTrial.VBox14470.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14470.whole_ok BoxTrial.VBox14470.node_checks (by decide +kernel)
theorem marginK_14470 : BoxMarginAt BoxTrial.VBox14470.target (floorOfK 4000 14470 BoxTrial.VBox14470.target) :=
  boxMarginAt_mono marginAt_14470 (by decide +kernel)
open private BoxTrial.VBox14472.whole_ok BoxTrial.VBox14472.node_checks BoxTrial.VBox14472.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14472
/-- archive line 14472: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14472 : BoxMarginAt BoxTrial.VBox14472.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14472.whole_ok BoxTrial.VBox14472.node_checks (by decide +kernel)
theorem marginK_14472 : BoxMarginAt BoxTrial.VBox14472.target (floorOfK 4000 14472 BoxTrial.VBox14472.target) :=
  boxMarginAt_mono marginAt_14472 (by decide +kernel)
open private BoxTrial.VBox14473.whole_ok BoxTrial.VBox14473.node_checks BoxTrial.VBox14473.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14473
/-- archive line 14473: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14473 : BoxMarginAt BoxTrial.VBox14473.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14473.whole_ok BoxTrial.VBox14473.node_checks (by decide +kernel)
theorem marginK_14473 : BoxMarginAt BoxTrial.VBox14473.target (floorOfK 4000 14473 BoxTrial.VBox14473.target) :=
  boxMarginAt_mono marginAt_14473 (by decide +kernel)
open private BoxTrial.VBox14477.whole_ok BoxTrial.VBox14477.node_checks BoxTrial.VBox14477.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14477
/-- archive line 14477: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14477 : BoxMarginAt BoxTrial.VBox14477.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14477.whole_ok BoxTrial.VBox14477.node_checks (by decide +kernel)
theorem marginK_14477 : BoxMarginAt BoxTrial.VBox14477.target (floorOfK 4000 14477 BoxTrial.VBox14477.target) :=
  boxMarginAt_mono marginAt_14477 (by decide +kernel)
open private BoxTrial.VBox14478.whole_ok BoxTrial.VBox14478.node_checks BoxTrial.VBox14478.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14478
/-- archive line 14478: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14478 : BoxMarginAt BoxTrial.VBox14478.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14478.whole_ok BoxTrial.VBox14478.node_checks (by decide +kernel)
theorem marginK_14478 : BoxMarginAt BoxTrial.VBox14478.target (floorOfK 4000 14478 BoxTrial.VBox14478.target) :=
  boxMarginAt_mono marginAt_14478 (by decide +kernel)
open private BoxTrial.VBox14480.whole_ok BoxTrial.VBox14480.node_checks BoxTrial.VBox14480.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14480
/-- archive line 14480: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14480 : BoxMarginAt BoxTrial.VBox14480.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14480.whole_ok BoxTrial.VBox14480.node_checks (by decide +kernel)
theorem marginK_14480 : BoxMarginAt BoxTrial.VBox14480.target (floorOfK 4000 14480 BoxTrial.VBox14480.target) :=
  boxMarginAt_mono marginAt_14480 (by decide +kernel)
open private BoxTrial.VBox14481.whole_ok BoxTrial.VBox14481.node_checks BoxTrial.VBox14481.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14481
/-- archive line 14481: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14481 : BoxMarginAt BoxTrial.VBox14481.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14481.whole_ok BoxTrial.VBox14481.node_checks (by decide +kernel)
theorem marginK_14481 : BoxMarginAt BoxTrial.VBox14481.target (floorOfK 4000 14481 BoxTrial.VBox14481.target) :=
  boxMarginAt_mono marginAt_14481 (by decide +kernel)
open private BoxTrial.VBox14484.whole_ok BoxTrial.VBox14484.node_checks BoxTrial.VBox14484.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14484
/-- archive line 14484: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14484 : BoxMarginAt BoxTrial.VBox14484.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14484.whole_ok BoxTrial.VBox14484.node_checks (by decide +kernel)
theorem marginK_14484 : BoxMarginAt BoxTrial.VBox14484.target (floorOfK 4000 14484 BoxTrial.VBox14484.target) :=
  boxMarginAt_mono marginAt_14484 (by decide +kernel)
open private BoxTrial.VBox14485.whole_ok BoxTrial.VBox14485.node_checks BoxTrial.VBox14485.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14485
/-- archive line 14485: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14485 : BoxMarginAt BoxTrial.VBox14485.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14485.whole_ok BoxTrial.VBox14485.node_checks (by decide +kernel)
theorem marginK_14485 : BoxMarginAt BoxTrial.VBox14485.target (floorOfK 4000 14485 BoxTrial.VBox14485.target) :=
  boxMarginAt_mono marginAt_14485 (by decide +kernel)
open private BoxTrial.VBox14487.whole_ok BoxTrial.VBox14487.node_checks BoxTrial.VBox14487.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14487
/-- archive line 14487: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14487 : BoxMarginAt BoxTrial.VBox14487.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14487.whole_ok BoxTrial.VBox14487.node_checks (by decide +kernel)
theorem marginK_14487 : BoxMarginAt BoxTrial.VBox14487.target (floorOfK 4000 14487 BoxTrial.VBox14487.target) :=
  boxMarginAt_mono marginAt_14487 (by decide +kernel)
open private BoxTrial.VBox14488.whole_ok BoxTrial.VBox14488.node_checks BoxTrial.VBox14488.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14488
/-- archive line 14488: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14488 : BoxMarginAt BoxTrial.VBox14488.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14488.whole_ok BoxTrial.VBox14488.node_checks (by decide +kernel)
theorem marginK_14488 : BoxMarginAt BoxTrial.VBox14488.target (floorOfK 4000 14488 BoxTrial.VBox14488.target) :=
  boxMarginAt_mono marginAt_14488 (by decide +kernel)
end BoxTrial.VAt_c096
