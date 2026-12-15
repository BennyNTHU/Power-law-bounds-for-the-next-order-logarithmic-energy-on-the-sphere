import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox420
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox421
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox423
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox424
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox427
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox429
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox430
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox432
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox434
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox435
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox439
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox441
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox442
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox444
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox446
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox447
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox451
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox452
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox454
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox455
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox458
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox459
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox461
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox462
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox468
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox469
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox471
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox472
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox476
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox486
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox487
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox489
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox490
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox493
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox494
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox497
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox498
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox500
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox501
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox507
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox508
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox510
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox511
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox514
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox515
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox518
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox519
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox521
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox522
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox527
namespace BoxTrial.VAt_c002
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox420.whole_ok BoxTrial.VBox420.node_checks BoxTrial.VBox420.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox420
/-- archive line 420: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_420 : BoxMarginAt BoxTrial.VBox420.target (19/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox420.whole_ok BoxTrial.VBox420.node_checks (by decide +kernel)
theorem marginK_420 : BoxMarginAt BoxTrial.VBox420.target (floorOfK 4000 420 BoxTrial.VBox420.target) :=
  boxMarginAt_mono marginAt_420 (by decide +kernel)
open private BoxTrial.VBox421.whole_ok BoxTrial.VBox421.node_checks BoxTrial.VBox421.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox421
/-- archive line 421: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_421 : BoxMarginAt BoxTrial.VBox421.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox421.whole_ok BoxTrial.VBox421.node_checks (by decide +kernel)
theorem marginK_421 : BoxMarginAt BoxTrial.VBox421.target (floorOfK 4000 421 BoxTrial.VBox421.target) :=
  boxMarginAt_mono marginAt_421 (by decide +kernel)
open private BoxTrial.VBox423.whole_ok BoxTrial.VBox423.node_checks BoxTrial.VBox423.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox423
/-- archive line 423: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_423 : BoxMarginAt BoxTrial.VBox423.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox423.whole_ok BoxTrial.VBox423.node_checks (by decide +kernel)
theorem marginK_423 : BoxMarginAt BoxTrial.VBox423.target (floorOfK 4000 423 BoxTrial.VBox423.target) :=
  boxMarginAt_mono marginAt_423 (by decide +kernel)
open private BoxTrial.VBox424.whole_ok BoxTrial.VBox424.node_checks BoxTrial.VBox424.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox424
/-- archive line 424: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_424 : BoxMarginAt BoxTrial.VBox424.target (33/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox424.whole_ok BoxTrial.VBox424.node_checks (by decide +kernel)
theorem marginK_424 : BoxMarginAt BoxTrial.VBox424.target (floorOfK 4000 424 BoxTrial.VBox424.target) :=
  boxMarginAt_mono marginAt_424 (by decide +kernel)
open private BoxTrial.VBox427.whole_ok BoxTrial.VBox427.node_checks BoxTrial.VBox427.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox427
/-- archive line 427: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_427 : BoxMarginAt BoxTrial.VBox427.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox427.whole_ok BoxTrial.VBox427.node_checks (by decide +kernel)
theorem marginK_427 : BoxMarginAt BoxTrial.VBox427.target (floorOfK 4000 427 BoxTrial.VBox427.target) :=
  boxMarginAt_mono marginAt_427 (by decide +kernel)
open private BoxTrial.VBox429.whole_ok BoxTrial.VBox429.node_checks BoxTrial.VBox429.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox429
/-- archive line 429: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_429 : BoxMarginAt BoxTrial.VBox429.target (21/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox429.whole_ok BoxTrial.VBox429.node_checks (by decide +kernel)
theorem marginK_429 : BoxMarginAt BoxTrial.VBox429.target (floorOfK 4000 429 BoxTrial.VBox429.target) :=
  boxMarginAt_mono marginAt_429 (by decide +kernel)
open private BoxTrial.VBox430.whole_ok BoxTrial.VBox430.node_checks BoxTrial.VBox430.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox430
/-- archive line 430: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_430 : BoxMarginAt BoxTrial.VBox430.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox430.whole_ok BoxTrial.VBox430.node_checks (by decide +kernel)
theorem marginK_430 : BoxMarginAt BoxTrial.VBox430.target (floorOfK 4000 430 BoxTrial.VBox430.target) :=
  boxMarginAt_mono marginAt_430 (by decide +kernel)
open private BoxTrial.VBox432.whole_ok BoxTrial.VBox432.node_checks BoxTrial.VBox432.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox432
/-- archive line 432: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_432 : BoxMarginAt BoxTrial.VBox432.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox432.whole_ok BoxTrial.VBox432.node_checks (by decide +kernel)
theorem marginK_432 : BoxMarginAt BoxTrial.VBox432.target (floorOfK 4000 432 BoxTrial.VBox432.target) :=
  boxMarginAt_mono marginAt_432 (by decide +kernel)
open private BoxTrial.VBox434.whole_ok BoxTrial.VBox434.node_checks BoxTrial.VBox434.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox434
/-- archive line 434: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_434 : BoxMarginAt BoxTrial.VBox434.target (17/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox434.whole_ok BoxTrial.VBox434.node_checks (by decide +kernel)
theorem marginK_434 : BoxMarginAt BoxTrial.VBox434.target (floorOfK 4000 434 BoxTrial.VBox434.target) :=
  boxMarginAt_mono marginAt_434 (by decide +kernel)
open private BoxTrial.VBox435.whole_ok BoxTrial.VBox435.node_checks BoxTrial.VBox435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox435
/-- archive line 435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_435 : BoxMarginAt BoxTrial.VBox435.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox435.whole_ok BoxTrial.VBox435.node_checks (by decide +kernel)
theorem marginK_435 : BoxMarginAt BoxTrial.VBox435.target (floorOfK 4000 435 BoxTrial.VBox435.target) :=
  boxMarginAt_mono marginAt_435 (by decide +kernel)
open private BoxTrial.VBox439.whole_ok BoxTrial.VBox439.node_checks BoxTrial.VBox439.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox439
/-- archive line 439: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_439 : BoxMarginAt BoxTrial.VBox439.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox439.whole_ok BoxTrial.VBox439.node_checks (by decide +kernel)
theorem marginK_439 : BoxMarginAt BoxTrial.VBox439.target (floorOfK 4000 439 BoxTrial.VBox439.target) :=
  boxMarginAt_mono marginAt_439 (by decide +kernel)
open private BoxTrial.VBox441.whole_ok BoxTrial.VBox441.node_checks BoxTrial.VBox441.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox441
/-- archive line 441: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_441 : BoxMarginAt BoxTrial.VBox441.target (13/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox441.whole_ok BoxTrial.VBox441.node_checks (by decide +kernel)
theorem marginK_441 : BoxMarginAt BoxTrial.VBox441.target (floorOfK 4000 441 BoxTrial.VBox441.target) :=
  boxMarginAt_mono marginAt_441 (by decide +kernel)
open private BoxTrial.VBox442.whole_ok BoxTrial.VBox442.node_checks BoxTrial.VBox442.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox442
/-- archive line 442: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_442 : BoxMarginAt BoxTrial.VBox442.target (49/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox442.whole_ok BoxTrial.VBox442.node_checks (by decide +kernel)
theorem marginK_442 : BoxMarginAt BoxTrial.VBox442.target (floorOfK 4000 442 BoxTrial.VBox442.target) :=
  boxMarginAt_mono marginAt_442 (by decide +kernel)
open private BoxTrial.VBox444.whole_ok BoxTrial.VBox444.node_checks BoxTrial.VBox444.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox444
/-- archive line 444: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_444 : BoxMarginAt BoxTrial.VBox444.target (9/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox444.whole_ok BoxTrial.VBox444.node_checks (by decide +kernel)
theorem marginK_444 : BoxMarginAt BoxTrial.VBox444.target (floorOfK 4000 444 BoxTrial.VBox444.target) :=
  boxMarginAt_mono marginAt_444 (by decide +kernel)
open private BoxTrial.VBox446.whole_ok BoxTrial.VBox446.node_checks BoxTrial.VBox446.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox446
/-- archive line 446: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_446 : BoxMarginAt BoxTrial.VBox446.target (47/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox446.whole_ok BoxTrial.VBox446.node_checks (by decide +kernel)
theorem marginK_446 : BoxMarginAt BoxTrial.VBox446.target (floorOfK 4000 446 BoxTrial.VBox446.target) :=
  boxMarginAt_mono marginAt_446 (by decide +kernel)
open private BoxTrial.VBox447.whole_ok BoxTrial.VBox447.node_checks BoxTrial.VBox447.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox447
/-- archive line 447: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_447 : BoxMarginAt BoxTrial.VBox447.target (23/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox447.whole_ok BoxTrial.VBox447.node_checks (by decide +kernel)
theorem marginK_447 : BoxMarginAt BoxTrial.VBox447.target (floorOfK 4000 447 BoxTrial.VBox447.target) :=
  boxMarginAt_mono marginAt_447 (by decide +kernel)
open private BoxTrial.VBox451.whole_ok BoxTrial.VBox451.node_checks BoxTrial.VBox451.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox451
/-- archive line 451: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_451 : BoxMarginAt BoxTrial.VBox451.target (47/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox451.whole_ok BoxTrial.VBox451.node_checks (by decide +kernel)
theorem marginK_451 : BoxMarginAt BoxTrial.VBox451.target (floorOfK 4000 451 BoxTrial.VBox451.target) :=
  boxMarginAt_mono marginAt_451 (by decide +kernel)
open private BoxTrial.VBox452.whole_ok BoxTrial.VBox452.node_checks BoxTrial.VBox452.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox452
/-- archive line 452: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_452 : BoxMarginAt BoxTrial.VBox452.target (39/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox452.whole_ok BoxTrial.VBox452.node_checks (by decide +kernel)
theorem marginK_452 : BoxMarginAt BoxTrial.VBox452.target (floorOfK 4000 452 BoxTrial.VBox452.target) :=
  boxMarginAt_mono marginAt_452 (by decide +kernel)
open private BoxTrial.VBox454.whole_ok BoxTrial.VBox454.node_checks BoxTrial.VBox454.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox454
/-- archive line 454: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_454 : BoxMarginAt BoxTrial.VBox454.target (47/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox454.whole_ok BoxTrial.VBox454.node_checks (by decide +kernel)
theorem marginK_454 : BoxMarginAt BoxTrial.VBox454.target (floorOfK 4000 454 BoxTrial.VBox454.target) :=
  boxMarginAt_mono marginAt_454 (by decide +kernel)
open private BoxTrial.VBox455.whole_ok BoxTrial.VBox455.node_checks BoxTrial.VBox455.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox455
/-- archive line 455: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_455 : BoxMarginAt BoxTrial.VBox455.target (11/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox455.whole_ok BoxTrial.VBox455.node_checks (by decide +kernel)
theorem marginK_455 : BoxMarginAt BoxTrial.VBox455.target (floorOfK 4000 455 BoxTrial.VBox455.target) :=
  boxMarginAt_mono marginAt_455 (by decide +kernel)
open private BoxTrial.VBox458.whole_ok BoxTrial.VBox458.node_checks BoxTrial.VBox458.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox458
/-- archive line 458: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_458 : BoxMarginAt BoxTrial.VBox458.target (39/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox458.whole_ok BoxTrial.VBox458.node_checks (by decide +kernel)
theorem marginK_458 : BoxMarginAt BoxTrial.VBox458.target (floorOfK 4000 458 BoxTrial.VBox458.target) :=
  boxMarginAt_mono marginAt_458 (by decide +kernel)
open private BoxTrial.VBox459.whole_ok BoxTrial.VBox459.node_checks BoxTrial.VBox459.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox459
/-- archive line 459: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_459 : BoxMarginAt BoxTrial.VBox459.target (7/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox459.whole_ok BoxTrial.VBox459.node_checks (by decide +kernel)
theorem marginK_459 : BoxMarginAt BoxTrial.VBox459.target (floorOfK 4000 459 BoxTrial.VBox459.target) :=
  boxMarginAt_mono marginAt_459 (by decide +kernel)
open private BoxTrial.VBox461.whole_ok BoxTrial.VBox461.node_checks BoxTrial.VBox461.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox461
/-- archive line 461: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_461 : BoxMarginAt BoxTrial.VBox461.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox461.whole_ok BoxTrial.VBox461.node_checks (by decide +kernel)
theorem marginK_461 : BoxMarginAt BoxTrial.VBox461.target (floorOfK 4000 461 BoxTrial.VBox461.target) :=
  boxMarginAt_mono marginAt_461 (by decide +kernel)
open private BoxTrial.VBox462.whole_ok BoxTrial.VBox462.node_checks BoxTrial.VBox462.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox462
/-- archive line 462: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_462 : BoxMarginAt BoxTrial.VBox462.target (37/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox462.whole_ok BoxTrial.VBox462.node_checks (by decide +kernel)
theorem marginK_462 : BoxMarginAt BoxTrial.VBox462.target (floorOfK 4000 462 BoxTrial.VBox462.target) :=
  boxMarginAt_mono marginAt_462 (by decide +kernel)
open private BoxTrial.VBox468.whole_ok BoxTrial.VBox468.node_checks BoxTrial.VBox468.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox468
/-- archive line 468: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_468 : BoxMarginAt BoxTrial.VBox468.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox468.whole_ok BoxTrial.VBox468.node_checks (by decide +kernel)
theorem marginK_468 : BoxMarginAt BoxTrial.VBox468.target (floorOfK 4000 468 BoxTrial.VBox468.target) :=
  boxMarginAt_mono marginAt_468 (by decide +kernel)
open private BoxTrial.VBox469.whole_ok BoxTrial.VBox469.node_checks BoxTrial.VBox469.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox469
/-- archive line 469: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_469 : BoxMarginAt BoxTrial.VBox469.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox469.whole_ok BoxTrial.VBox469.node_checks (by decide +kernel)
theorem marginK_469 : BoxMarginAt BoxTrial.VBox469.target (floorOfK 4000 469 BoxTrial.VBox469.target) :=
  boxMarginAt_mono marginAt_469 (by decide +kernel)
open private BoxTrial.VBox471.whole_ok BoxTrial.VBox471.node_checks BoxTrial.VBox471.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox471
/-- archive line 471: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_471 : BoxMarginAt BoxTrial.VBox471.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox471.whole_ok BoxTrial.VBox471.node_checks (by decide +kernel)
theorem marginK_471 : BoxMarginAt BoxTrial.VBox471.target (floorOfK 4000 471 BoxTrial.VBox471.target) :=
  boxMarginAt_mono marginAt_471 (by decide +kernel)
open private BoxTrial.VBox472.whole_ok BoxTrial.VBox472.node_checks BoxTrial.VBox472.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox472
/-- archive line 472: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_472 : BoxMarginAt BoxTrial.VBox472.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox472.whole_ok BoxTrial.VBox472.node_checks (by decide +kernel)
theorem marginK_472 : BoxMarginAt BoxTrial.VBox472.target (floorOfK 4000 472 BoxTrial.VBox472.target) :=
  boxMarginAt_mono marginAt_472 (by decide +kernel)
open private BoxTrial.VBox476.whole_ok BoxTrial.VBox476.node_checks BoxTrial.VBox476.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox476
/-- archive line 476: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_476 : BoxMarginAt BoxTrial.VBox476.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox476.whole_ok BoxTrial.VBox476.node_checks (by decide +kernel)
theorem marginK_476 : BoxMarginAt BoxTrial.VBox476.target (floorOfK 4000 476 BoxTrial.VBox476.target) :=
  boxMarginAt_mono marginAt_476 (by decide +kernel)
open private BoxTrial.VBox486.whole_ok BoxTrial.VBox486.node_checks BoxTrial.VBox486.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox486
/-- archive line 486: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_486 : BoxMarginAt BoxTrial.VBox486.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox486.whole_ok BoxTrial.VBox486.node_checks (by decide +kernel)
theorem marginK_486 : BoxMarginAt BoxTrial.VBox486.target (floorOfK 4000 486 BoxTrial.VBox486.target) :=
  boxMarginAt_mono marginAt_486 (by decide +kernel)
open private BoxTrial.VBox487.whole_ok BoxTrial.VBox487.node_checks BoxTrial.VBox487.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox487
/-- archive line 487: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_487 : BoxMarginAt BoxTrial.VBox487.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox487.whole_ok BoxTrial.VBox487.node_checks (by decide +kernel)
theorem marginK_487 : BoxMarginAt BoxTrial.VBox487.target (floorOfK 4000 487 BoxTrial.VBox487.target) :=
  boxMarginAt_mono marginAt_487 (by decide +kernel)
open private BoxTrial.VBox489.whole_ok BoxTrial.VBox489.node_checks BoxTrial.VBox489.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox489
/-- archive line 489: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_489 : BoxMarginAt BoxTrial.VBox489.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox489.whole_ok BoxTrial.VBox489.node_checks (by decide +kernel)
theorem marginK_489 : BoxMarginAt BoxTrial.VBox489.target (floorOfK 4000 489 BoxTrial.VBox489.target) :=
  boxMarginAt_mono marginAt_489 (by decide +kernel)
open private BoxTrial.VBox490.whole_ok BoxTrial.VBox490.node_checks BoxTrial.VBox490.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox490
/-- archive line 490: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_490 : BoxMarginAt BoxTrial.VBox490.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox490.whole_ok BoxTrial.VBox490.node_checks (by decide +kernel)
theorem marginK_490 : BoxMarginAt BoxTrial.VBox490.target (floorOfK 4000 490 BoxTrial.VBox490.target) :=
  boxMarginAt_mono marginAt_490 (by decide +kernel)
open private BoxTrial.VBox493.whole_ok BoxTrial.VBox493.node_checks BoxTrial.VBox493.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox493
/-- archive line 493: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_493 : BoxMarginAt BoxTrial.VBox493.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox493.whole_ok BoxTrial.VBox493.node_checks (by decide +kernel)
theorem marginK_493 : BoxMarginAt BoxTrial.VBox493.target (floorOfK 4000 493 BoxTrial.VBox493.target) :=
  boxMarginAt_mono marginAt_493 (by decide +kernel)
open private BoxTrial.VBox494.whole_ok BoxTrial.VBox494.node_checks BoxTrial.VBox494.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox494
/-- archive line 494: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_494 : BoxMarginAt BoxTrial.VBox494.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox494.whole_ok BoxTrial.VBox494.node_checks (by decide +kernel)
theorem marginK_494 : BoxMarginAt BoxTrial.VBox494.target (floorOfK 4000 494 BoxTrial.VBox494.target) :=
  boxMarginAt_mono marginAt_494 (by decide +kernel)
open private BoxTrial.VBox497.whole_ok BoxTrial.VBox497.node_checks BoxTrial.VBox497.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox497
/-- archive line 497: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_497 : BoxMarginAt BoxTrial.VBox497.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox497.whole_ok BoxTrial.VBox497.node_checks (by decide +kernel)
theorem marginK_497 : BoxMarginAt BoxTrial.VBox497.target (floorOfK 4000 497 BoxTrial.VBox497.target) :=
  boxMarginAt_mono marginAt_497 (by decide +kernel)
open private BoxTrial.VBox498.whole_ok BoxTrial.VBox498.node_checks BoxTrial.VBox498.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox498
/-- archive line 498: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_498 : BoxMarginAt BoxTrial.VBox498.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox498.whole_ok BoxTrial.VBox498.node_checks (by decide +kernel)
theorem marginK_498 : BoxMarginAt BoxTrial.VBox498.target (floorOfK 4000 498 BoxTrial.VBox498.target) :=
  boxMarginAt_mono marginAt_498 (by decide +kernel)
open private BoxTrial.VBox500.whole_ok BoxTrial.VBox500.node_checks BoxTrial.VBox500.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox500
/-- archive line 500: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_500 : BoxMarginAt BoxTrial.VBox500.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox500.whole_ok BoxTrial.VBox500.node_checks (by decide +kernel)
theorem marginK_500 : BoxMarginAt BoxTrial.VBox500.target (floorOfK 4000 500 BoxTrial.VBox500.target) :=
  boxMarginAt_mono marginAt_500 (by decide +kernel)
open private BoxTrial.VBox501.whole_ok BoxTrial.VBox501.node_checks BoxTrial.VBox501.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox501
/-- archive line 501: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_501 : BoxMarginAt BoxTrial.VBox501.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox501.whole_ok BoxTrial.VBox501.node_checks (by decide +kernel)
theorem marginK_501 : BoxMarginAt BoxTrial.VBox501.target (floorOfK 4000 501 BoxTrial.VBox501.target) :=
  boxMarginAt_mono marginAt_501 (by decide +kernel)
open private BoxTrial.VBox507.whole_ok BoxTrial.VBox507.node_checks BoxTrial.VBox507.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox507
/-- archive line 507: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_507 : BoxMarginAt BoxTrial.VBox507.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox507.whole_ok BoxTrial.VBox507.node_checks (by decide +kernel)
theorem marginK_507 : BoxMarginAt BoxTrial.VBox507.target (floorOfK 4000 507 BoxTrial.VBox507.target) :=
  boxMarginAt_mono marginAt_507 (by decide +kernel)
open private BoxTrial.VBox508.whole_ok BoxTrial.VBox508.node_checks BoxTrial.VBox508.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox508
/-- archive line 508: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_508 : BoxMarginAt BoxTrial.VBox508.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox508.whole_ok BoxTrial.VBox508.node_checks (by decide +kernel)
theorem marginK_508 : BoxMarginAt BoxTrial.VBox508.target (floorOfK 4000 508 BoxTrial.VBox508.target) :=
  boxMarginAt_mono marginAt_508 (by decide +kernel)
open private BoxTrial.VBox510.whole_ok BoxTrial.VBox510.node_checks BoxTrial.VBox510.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox510
/-- archive line 510: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_510 : BoxMarginAt BoxTrial.VBox510.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox510.whole_ok BoxTrial.VBox510.node_checks (by decide +kernel)
theorem marginK_510 : BoxMarginAt BoxTrial.VBox510.target (floorOfK 4000 510 BoxTrial.VBox510.target) :=
  boxMarginAt_mono marginAt_510 (by decide +kernel)
open private BoxTrial.VBox511.whole_ok BoxTrial.VBox511.node_checks BoxTrial.VBox511.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox511
/-- archive line 511: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_511 : BoxMarginAt BoxTrial.VBox511.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox511.whole_ok BoxTrial.VBox511.node_checks (by decide +kernel)
theorem marginK_511 : BoxMarginAt BoxTrial.VBox511.target (floorOfK 4000 511 BoxTrial.VBox511.target) :=
  boxMarginAt_mono marginAt_511 (by decide +kernel)
open private BoxTrial.VBox514.whole_ok BoxTrial.VBox514.node_checks BoxTrial.VBox514.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox514
/-- archive line 514: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_514 : BoxMarginAt BoxTrial.VBox514.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox514.whole_ok BoxTrial.VBox514.node_checks (by decide +kernel)
theorem marginK_514 : BoxMarginAt BoxTrial.VBox514.target (floorOfK 4000 514 BoxTrial.VBox514.target) :=
  boxMarginAt_mono marginAt_514 (by decide +kernel)
open private BoxTrial.VBox515.whole_ok BoxTrial.VBox515.node_checks BoxTrial.VBox515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox515
/-- archive line 515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_515 : BoxMarginAt BoxTrial.VBox515.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox515.whole_ok BoxTrial.VBox515.node_checks (by decide +kernel)
theorem marginK_515 : BoxMarginAt BoxTrial.VBox515.target (floorOfK 4000 515 BoxTrial.VBox515.target) :=
  boxMarginAt_mono marginAt_515 (by decide +kernel)
open private BoxTrial.VBox518.whole_ok BoxTrial.VBox518.node_checks BoxTrial.VBox518.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox518
/-- archive line 518: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_518 : BoxMarginAt BoxTrial.VBox518.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox518.whole_ok BoxTrial.VBox518.node_checks (by decide +kernel)
theorem marginK_518 : BoxMarginAt BoxTrial.VBox518.target (floorOfK 4000 518 BoxTrial.VBox518.target) :=
  boxMarginAt_mono marginAt_518 (by decide +kernel)
open private BoxTrial.VBox519.whole_ok BoxTrial.VBox519.node_checks BoxTrial.VBox519.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox519
/-- archive line 519: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_519 : BoxMarginAt BoxTrial.VBox519.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox519.whole_ok BoxTrial.VBox519.node_checks (by decide +kernel)
theorem marginK_519 : BoxMarginAt BoxTrial.VBox519.target (floorOfK 4000 519 BoxTrial.VBox519.target) :=
  boxMarginAt_mono marginAt_519 (by decide +kernel)
open private BoxTrial.VBox521.whole_ok BoxTrial.VBox521.node_checks BoxTrial.VBox521.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox521
/-- archive line 521: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_521 : BoxMarginAt BoxTrial.VBox521.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox521.whole_ok BoxTrial.VBox521.node_checks (by decide +kernel)
theorem marginK_521 : BoxMarginAt BoxTrial.VBox521.target (floorOfK 4000 521 BoxTrial.VBox521.target) :=
  boxMarginAt_mono marginAt_521 (by decide +kernel)
open private BoxTrial.VBox522.whole_ok BoxTrial.VBox522.node_checks BoxTrial.VBox522.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox522
/-- archive line 522: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_522 : BoxMarginAt BoxTrial.VBox522.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox522.whole_ok BoxTrial.VBox522.node_checks (by decide +kernel)
theorem marginK_522 : BoxMarginAt BoxTrial.VBox522.target (floorOfK 4000 522 BoxTrial.VBox522.target) :=
  boxMarginAt_mono marginAt_522 (by decide +kernel)
open private BoxTrial.VBox527.whole_ok BoxTrial.VBox527.node_checks BoxTrial.VBox527.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox527
/-- archive line 527: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_527 : BoxMarginAt BoxTrial.VBox527.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox527.whole_ok BoxTrial.VBox527.node_checks (by decide +kernel)
theorem marginK_527 : BoxMarginAt BoxTrial.VBox527.target (floorOfK 4000 527 BoxTrial.VBox527.target) :=
  boxMarginAt_mono marginAt_527 (by decide +kernel)
end BoxTrial.VAt_c002
