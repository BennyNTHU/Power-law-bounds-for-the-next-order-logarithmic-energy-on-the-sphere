import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7442
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7443
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7445
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7446
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7450
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7451
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7453
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7455
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7456
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7460
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7461
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7463
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7464
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7467
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7468
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7470
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7471
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7476
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7477
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7479
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7481
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7482
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7486
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7487
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7489
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7490
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7493
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7494
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7496
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7497
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7501
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7503
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7504
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7506
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7508
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7509
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7513
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7514
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7516
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7517
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7520
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7521
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7523
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7525
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7526
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7536
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7541
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7542
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7550
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7551
namespace BoxTrial.VAt_c055
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox7442.whole_ok BoxTrial.VBox7442.node_checks BoxTrial.VBox7442.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7442
/-- archive line 7442: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7442 : BoxMarginAt BoxTrial.VBox7442.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7442.whole_ok BoxTrial.VBox7442.node_checks (by decide +kernel)
theorem marginK_7442 : BoxMarginAt BoxTrial.VBox7442.target (floorOfK 4000 7442 BoxTrial.VBox7442.target) :=
  boxMarginAt_mono marginAt_7442 (by decide +kernel)
open private BoxTrial.VBox7443.whole_ok BoxTrial.VBox7443.node_checks BoxTrial.VBox7443.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7443
/-- archive line 7443: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7443 : BoxMarginAt BoxTrial.VBox7443.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7443.whole_ok BoxTrial.VBox7443.node_checks (by decide +kernel)
theorem marginK_7443 : BoxMarginAt BoxTrial.VBox7443.target (floorOfK 4000 7443 BoxTrial.VBox7443.target) :=
  boxMarginAt_mono marginAt_7443 (by decide +kernel)
open private BoxTrial.VBox7445.whole_ok BoxTrial.VBox7445.node_checks BoxTrial.VBox7445.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7445
/-- archive line 7445: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7445 : BoxMarginAt BoxTrial.VBox7445.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7445.whole_ok BoxTrial.VBox7445.node_checks (by decide +kernel)
theorem marginK_7445 : BoxMarginAt BoxTrial.VBox7445.target (floorOfK 4000 7445 BoxTrial.VBox7445.target) :=
  boxMarginAt_mono marginAt_7445 (by decide +kernel)
open private BoxTrial.VBox7446.whole_ok BoxTrial.VBox7446.node_checks BoxTrial.VBox7446.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7446
/-- archive line 7446: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7446 : BoxMarginAt BoxTrial.VBox7446.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox7446.whole_ok BoxTrial.VBox7446.node_checks (by decide +kernel)
theorem marginK_7446 : BoxMarginAt BoxTrial.VBox7446.target (floorOfK 4000 7446 BoxTrial.VBox7446.target) :=
  boxMarginAt_mono marginAt_7446 (by decide +kernel)
open private BoxTrial.VBox7450.whole_ok BoxTrial.VBox7450.node_checks BoxTrial.VBox7450.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7450
/-- archive line 7450: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7450 : BoxMarginAt BoxTrial.VBox7450.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7450.whole_ok BoxTrial.VBox7450.node_checks (by decide +kernel)
theorem marginK_7450 : BoxMarginAt BoxTrial.VBox7450.target (floorOfK 4000 7450 BoxTrial.VBox7450.target) :=
  boxMarginAt_mono marginAt_7450 (by decide +kernel)
open private BoxTrial.VBox7451.whole_ok BoxTrial.VBox7451.node_checks BoxTrial.VBox7451.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7451
/-- archive line 7451: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7451 : BoxMarginAt BoxTrial.VBox7451.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7451.whole_ok BoxTrial.VBox7451.node_checks (by decide +kernel)
theorem marginK_7451 : BoxMarginAt BoxTrial.VBox7451.target (floorOfK 4000 7451 BoxTrial.VBox7451.target) :=
  boxMarginAt_mono marginAt_7451 (by decide +kernel)
open private BoxTrial.VBox7453.whole_ok BoxTrial.VBox7453.node_checks BoxTrial.VBox7453.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7453
/-- archive line 7453: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7453 : BoxMarginAt BoxTrial.VBox7453.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7453.whole_ok BoxTrial.VBox7453.node_checks (by decide +kernel)
theorem marginK_7453 : BoxMarginAt BoxTrial.VBox7453.target (floorOfK 4000 7453 BoxTrial.VBox7453.target) :=
  boxMarginAt_mono marginAt_7453 (by decide +kernel)
open private BoxTrial.VBox7455.whole_ok BoxTrial.VBox7455.node_checks BoxTrial.VBox7455.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7455
/-- archive line 7455: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7455 : BoxMarginAt BoxTrial.VBox7455.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7455.whole_ok BoxTrial.VBox7455.node_checks (by decide +kernel)
theorem marginK_7455 : BoxMarginAt BoxTrial.VBox7455.target (floorOfK 4000 7455 BoxTrial.VBox7455.target) :=
  boxMarginAt_mono marginAt_7455 (by decide +kernel)
open private BoxTrial.VBox7456.whole_ok BoxTrial.VBox7456.node_checks BoxTrial.VBox7456.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7456
/-- archive line 7456: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7456 : BoxMarginAt BoxTrial.VBox7456.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7456.whole_ok BoxTrial.VBox7456.node_checks (by decide +kernel)
theorem marginK_7456 : BoxMarginAt BoxTrial.VBox7456.target (floorOfK 4000 7456 BoxTrial.VBox7456.target) :=
  boxMarginAt_mono marginAt_7456 (by decide +kernel)
open private BoxTrial.VBox7460.whole_ok BoxTrial.VBox7460.node_checks BoxTrial.VBox7460.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7460
/-- archive line 7460: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7460 : BoxMarginAt BoxTrial.VBox7460.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7460.whole_ok BoxTrial.VBox7460.node_checks (by decide +kernel)
theorem marginK_7460 : BoxMarginAt BoxTrial.VBox7460.target (floorOfK 4000 7460 BoxTrial.VBox7460.target) :=
  boxMarginAt_mono marginAt_7460 (by decide +kernel)
open private BoxTrial.VBox7461.whole_ok BoxTrial.VBox7461.node_checks BoxTrial.VBox7461.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7461
/-- archive line 7461: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7461 : BoxMarginAt BoxTrial.VBox7461.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7461.whole_ok BoxTrial.VBox7461.node_checks (by decide +kernel)
theorem marginK_7461 : BoxMarginAt BoxTrial.VBox7461.target (floorOfK 4000 7461 BoxTrial.VBox7461.target) :=
  boxMarginAt_mono marginAt_7461 (by decide +kernel)
open private BoxTrial.VBox7463.whole_ok BoxTrial.VBox7463.node_checks BoxTrial.VBox7463.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7463
/-- archive line 7463: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7463 : BoxMarginAt BoxTrial.VBox7463.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7463.whole_ok BoxTrial.VBox7463.node_checks (by decide +kernel)
theorem marginK_7463 : BoxMarginAt BoxTrial.VBox7463.target (floorOfK 4000 7463 BoxTrial.VBox7463.target) :=
  boxMarginAt_mono marginAt_7463 (by decide +kernel)
open private BoxTrial.VBox7464.whole_ok BoxTrial.VBox7464.node_checks BoxTrial.VBox7464.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7464
/-- archive line 7464: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7464 : BoxMarginAt BoxTrial.VBox7464.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7464.whole_ok BoxTrial.VBox7464.node_checks (by decide +kernel)
theorem marginK_7464 : BoxMarginAt BoxTrial.VBox7464.target (floorOfK 4000 7464 BoxTrial.VBox7464.target) :=
  boxMarginAt_mono marginAt_7464 (by decide +kernel)
open private BoxTrial.VBox7467.whole_ok BoxTrial.VBox7467.node_checks BoxTrial.VBox7467.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7467
/-- archive line 7467: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7467 : BoxMarginAt BoxTrial.VBox7467.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7467.whole_ok BoxTrial.VBox7467.node_checks (by decide +kernel)
theorem marginK_7467 : BoxMarginAt BoxTrial.VBox7467.target (floorOfK 4000 7467 BoxTrial.VBox7467.target) :=
  boxMarginAt_mono marginAt_7467 (by decide +kernel)
open private BoxTrial.VBox7468.whole_ok BoxTrial.VBox7468.node_checks BoxTrial.VBox7468.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7468
/-- archive line 7468: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7468 : BoxMarginAt BoxTrial.VBox7468.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7468.whole_ok BoxTrial.VBox7468.node_checks (by decide +kernel)
theorem marginK_7468 : BoxMarginAt BoxTrial.VBox7468.target (floorOfK 4000 7468 BoxTrial.VBox7468.target) :=
  boxMarginAt_mono marginAt_7468 (by decide +kernel)
open private BoxTrial.VBox7470.whole_ok BoxTrial.VBox7470.node_checks BoxTrial.VBox7470.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7470
/-- archive line 7470: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7470 : BoxMarginAt BoxTrial.VBox7470.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7470.whole_ok BoxTrial.VBox7470.node_checks (by decide +kernel)
theorem marginK_7470 : BoxMarginAt BoxTrial.VBox7470.target (floorOfK 4000 7470 BoxTrial.VBox7470.target) :=
  boxMarginAt_mono marginAt_7470 (by decide +kernel)
open private BoxTrial.VBox7471.whole_ok BoxTrial.VBox7471.node_checks BoxTrial.VBox7471.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7471
/-- archive line 7471: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7471 : BoxMarginAt BoxTrial.VBox7471.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7471.whole_ok BoxTrial.VBox7471.node_checks (by decide +kernel)
theorem marginK_7471 : BoxMarginAt BoxTrial.VBox7471.target (floorOfK 4000 7471 BoxTrial.VBox7471.target) :=
  boxMarginAt_mono marginAt_7471 (by decide +kernel)
open private BoxTrial.VBox7476.whole_ok BoxTrial.VBox7476.node_checks BoxTrial.VBox7476.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7476
/-- archive line 7476: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7476 : BoxMarginAt BoxTrial.VBox7476.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7476.whole_ok BoxTrial.VBox7476.node_checks (by decide +kernel)
theorem marginK_7476 : BoxMarginAt BoxTrial.VBox7476.target (floorOfK 4000 7476 BoxTrial.VBox7476.target) :=
  boxMarginAt_mono marginAt_7476 (by decide +kernel)
open private BoxTrial.VBox7477.whole_ok BoxTrial.VBox7477.node_checks BoxTrial.VBox7477.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7477
/-- archive line 7477: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7477 : BoxMarginAt BoxTrial.VBox7477.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7477.whole_ok BoxTrial.VBox7477.node_checks (by decide +kernel)
theorem marginK_7477 : BoxMarginAt BoxTrial.VBox7477.target (floorOfK 4000 7477 BoxTrial.VBox7477.target) :=
  boxMarginAt_mono marginAt_7477 (by decide +kernel)
open private BoxTrial.VBox7479.whole_ok BoxTrial.VBox7479.node_checks BoxTrial.VBox7479.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7479
/-- archive line 7479: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7479 : BoxMarginAt BoxTrial.VBox7479.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7479.whole_ok BoxTrial.VBox7479.node_checks (by decide +kernel)
theorem marginK_7479 : BoxMarginAt BoxTrial.VBox7479.target (floorOfK 4000 7479 BoxTrial.VBox7479.target) :=
  boxMarginAt_mono marginAt_7479 (by decide +kernel)
open private BoxTrial.VBox7481.whole_ok BoxTrial.VBox7481.node_checks BoxTrial.VBox7481.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7481
/-- archive line 7481: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7481 : BoxMarginAt BoxTrial.VBox7481.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7481.whole_ok BoxTrial.VBox7481.node_checks (by decide +kernel)
theorem marginK_7481 : BoxMarginAt BoxTrial.VBox7481.target (floorOfK 4000 7481 BoxTrial.VBox7481.target) :=
  boxMarginAt_mono marginAt_7481 (by decide +kernel)
open private BoxTrial.VBox7482.whole_ok BoxTrial.VBox7482.node_checks BoxTrial.VBox7482.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7482
/-- archive line 7482: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7482 : BoxMarginAt BoxTrial.VBox7482.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7482.whole_ok BoxTrial.VBox7482.node_checks (by decide +kernel)
theorem marginK_7482 : BoxMarginAt BoxTrial.VBox7482.target (floorOfK 4000 7482 BoxTrial.VBox7482.target) :=
  boxMarginAt_mono marginAt_7482 (by decide +kernel)
open private BoxTrial.VBox7486.whole_ok BoxTrial.VBox7486.node_checks BoxTrial.VBox7486.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7486
/-- archive line 7486: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7486 : BoxMarginAt BoxTrial.VBox7486.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7486.whole_ok BoxTrial.VBox7486.node_checks (by decide +kernel)
theorem marginK_7486 : BoxMarginAt BoxTrial.VBox7486.target (floorOfK 4000 7486 BoxTrial.VBox7486.target) :=
  boxMarginAt_mono marginAt_7486 (by decide +kernel)
open private BoxTrial.VBox7487.whole_ok BoxTrial.VBox7487.node_checks BoxTrial.VBox7487.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7487
/-- archive line 7487: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7487 : BoxMarginAt BoxTrial.VBox7487.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7487.whole_ok BoxTrial.VBox7487.node_checks (by decide +kernel)
theorem marginK_7487 : BoxMarginAt BoxTrial.VBox7487.target (floorOfK 4000 7487 BoxTrial.VBox7487.target) :=
  boxMarginAt_mono marginAt_7487 (by decide +kernel)
open private BoxTrial.VBox7489.whole_ok BoxTrial.VBox7489.node_checks BoxTrial.VBox7489.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7489
/-- archive line 7489: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7489 : BoxMarginAt BoxTrial.VBox7489.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7489.whole_ok BoxTrial.VBox7489.node_checks (by decide +kernel)
theorem marginK_7489 : BoxMarginAt BoxTrial.VBox7489.target (floorOfK 4000 7489 BoxTrial.VBox7489.target) :=
  boxMarginAt_mono marginAt_7489 (by decide +kernel)
open private BoxTrial.VBox7490.whole_ok BoxTrial.VBox7490.node_checks BoxTrial.VBox7490.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7490
/-- archive line 7490: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7490 : BoxMarginAt BoxTrial.VBox7490.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7490.whole_ok BoxTrial.VBox7490.node_checks (by decide +kernel)
theorem marginK_7490 : BoxMarginAt BoxTrial.VBox7490.target (floorOfK 4000 7490 BoxTrial.VBox7490.target) :=
  boxMarginAt_mono marginAt_7490 (by decide +kernel)
open private BoxTrial.VBox7493.whole_ok BoxTrial.VBox7493.node_checks BoxTrial.VBox7493.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7493
/-- archive line 7493: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7493 : BoxMarginAt BoxTrial.VBox7493.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7493.whole_ok BoxTrial.VBox7493.node_checks (by decide +kernel)
theorem marginK_7493 : BoxMarginAt BoxTrial.VBox7493.target (floorOfK 4000 7493 BoxTrial.VBox7493.target) :=
  boxMarginAt_mono marginAt_7493 (by decide +kernel)
open private BoxTrial.VBox7494.whole_ok BoxTrial.VBox7494.node_checks BoxTrial.VBox7494.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7494
/-- archive line 7494: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7494 : BoxMarginAt BoxTrial.VBox7494.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7494.whole_ok BoxTrial.VBox7494.node_checks (by decide +kernel)
theorem marginK_7494 : BoxMarginAt BoxTrial.VBox7494.target (floorOfK 4000 7494 BoxTrial.VBox7494.target) :=
  boxMarginAt_mono marginAt_7494 (by decide +kernel)
open private BoxTrial.VBox7496.whole_ok BoxTrial.VBox7496.node_checks BoxTrial.VBox7496.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7496
/-- archive line 7496: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7496 : BoxMarginAt BoxTrial.VBox7496.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7496.whole_ok BoxTrial.VBox7496.node_checks (by decide +kernel)
theorem marginK_7496 : BoxMarginAt BoxTrial.VBox7496.target (floorOfK 4000 7496 BoxTrial.VBox7496.target) :=
  boxMarginAt_mono marginAt_7496 (by decide +kernel)
open private BoxTrial.VBox7497.whole_ok BoxTrial.VBox7497.node_checks BoxTrial.VBox7497.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7497
/-- archive line 7497: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7497 : BoxMarginAt BoxTrial.VBox7497.target (9/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7497.whole_ok BoxTrial.VBox7497.node_checks (by decide +kernel)
theorem marginK_7497 : BoxMarginAt BoxTrial.VBox7497.target (floorOfK 4000 7497 BoxTrial.VBox7497.target) :=
  boxMarginAt_mono marginAt_7497 (by decide +kernel)
open private BoxTrial.VBox7501.whole_ok BoxTrial.VBox7501.node_checks BoxTrial.VBox7501.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7501
/-- archive line 7501: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7501 : BoxMarginAt BoxTrial.VBox7501.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7501.whole_ok BoxTrial.VBox7501.node_checks (by decide +kernel)
theorem marginK_7501 : BoxMarginAt BoxTrial.VBox7501.target (floorOfK 4000 7501 BoxTrial.VBox7501.target) :=
  boxMarginAt_mono marginAt_7501 (by decide +kernel)
open private BoxTrial.VBox7503.whole_ok BoxTrial.VBox7503.node_checks BoxTrial.VBox7503.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7503
/-- archive line 7503: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7503 : BoxMarginAt BoxTrial.VBox7503.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7503.whole_ok BoxTrial.VBox7503.node_checks (by decide +kernel)
theorem marginK_7503 : BoxMarginAt BoxTrial.VBox7503.target (floorOfK 4000 7503 BoxTrial.VBox7503.target) :=
  boxMarginAt_mono marginAt_7503 (by decide +kernel)
open private BoxTrial.VBox7504.whole_ok BoxTrial.VBox7504.node_checks BoxTrial.VBox7504.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7504
/-- archive line 7504: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7504 : BoxMarginAt BoxTrial.VBox7504.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7504.whole_ok BoxTrial.VBox7504.node_checks (by decide +kernel)
theorem marginK_7504 : BoxMarginAt BoxTrial.VBox7504.target (floorOfK 4000 7504 BoxTrial.VBox7504.target) :=
  boxMarginAt_mono marginAt_7504 (by decide +kernel)
open private BoxTrial.VBox7506.whole_ok BoxTrial.VBox7506.node_checks BoxTrial.VBox7506.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7506
/-- archive line 7506: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7506 : BoxMarginAt BoxTrial.VBox7506.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7506.whole_ok BoxTrial.VBox7506.node_checks (by decide +kernel)
theorem marginK_7506 : BoxMarginAt BoxTrial.VBox7506.target (floorOfK 4000 7506 BoxTrial.VBox7506.target) :=
  boxMarginAt_mono marginAt_7506 (by decide +kernel)
open private BoxTrial.VBox7508.whole_ok BoxTrial.VBox7508.node_checks BoxTrial.VBox7508.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7508
/-- archive line 7508: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7508 : BoxMarginAt BoxTrial.VBox7508.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7508.whole_ok BoxTrial.VBox7508.node_checks (by decide +kernel)
theorem marginK_7508 : BoxMarginAt BoxTrial.VBox7508.target (floorOfK 4000 7508 BoxTrial.VBox7508.target) :=
  boxMarginAt_mono marginAt_7508 (by decide +kernel)
open private BoxTrial.VBox7509.whole_ok BoxTrial.VBox7509.node_checks BoxTrial.VBox7509.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7509
/-- archive line 7509: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7509 : BoxMarginAt BoxTrial.VBox7509.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7509.whole_ok BoxTrial.VBox7509.node_checks (by decide +kernel)
theorem marginK_7509 : BoxMarginAt BoxTrial.VBox7509.target (floorOfK 4000 7509 BoxTrial.VBox7509.target) :=
  boxMarginAt_mono marginAt_7509 (by decide +kernel)
open private BoxTrial.VBox7513.whole_ok BoxTrial.VBox7513.node_checks BoxTrial.VBox7513.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7513
/-- archive line 7513: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7513 : BoxMarginAt BoxTrial.VBox7513.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7513.whole_ok BoxTrial.VBox7513.node_checks (by decide +kernel)
theorem marginK_7513 : BoxMarginAt BoxTrial.VBox7513.target (floorOfK 4000 7513 BoxTrial.VBox7513.target) :=
  boxMarginAt_mono marginAt_7513 (by decide +kernel)
open private BoxTrial.VBox7514.whole_ok BoxTrial.VBox7514.node_checks BoxTrial.VBox7514.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7514
/-- archive line 7514: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7514 : BoxMarginAt BoxTrial.VBox7514.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7514.whole_ok BoxTrial.VBox7514.node_checks (by decide +kernel)
theorem marginK_7514 : BoxMarginAt BoxTrial.VBox7514.target (floorOfK 4000 7514 BoxTrial.VBox7514.target) :=
  boxMarginAt_mono marginAt_7514 (by decide +kernel)
open private BoxTrial.VBox7516.whole_ok BoxTrial.VBox7516.node_checks BoxTrial.VBox7516.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7516
/-- archive line 7516: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7516 : BoxMarginAt BoxTrial.VBox7516.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7516.whole_ok BoxTrial.VBox7516.node_checks (by decide +kernel)
theorem marginK_7516 : BoxMarginAt BoxTrial.VBox7516.target (floorOfK 4000 7516 BoxTrial.VBox7516.target) :=
  boxMarginAt_mono marginAt_7516 (by decide +kernel)
open private BoxTrial.VBox7517.whole_ok BoxTrial.VBox7517.node_checks BoxTrial.VBox7517.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7517
/-- archive line 7517: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7517 : BoxMarginAt BoxTrial.VBox7517.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7517.whole_ok BoxTrial.VBox7517.node_checks (by decide +kernel)
theorem marginK_7517 : BoxMarginAt BoxTrial.VBox7517.target (floorOfK 4000 7517 BoxTrial.VBox7517.target) :=
  boxMarginAt_mono marginAt_7517 (by decide +kernel)
open private BoxTrial.VBox7520.whole_ok BoxTrial.VBox7520.node_checks BoxTrial.VBox7520.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7520
/-- archive line 7520: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7520 : BoxMarginAt BoxTrial.VBox7520.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7520.whole_ok BoxTrial.VBox7520.node_checks (by decide +kernel)
theorem marginK_7520 : BoxMarginAt BoxTrial.VBox7520.target (floorOfK 4000 7520 BoxTrial.VBox7520.target) :=
  boxMarginAt_mono marginAt_7520 (by decide +kernel)
open private BoxTrial.VBox7521.whole_ok BoxTrial.VBox7521.node_checks BoxTrial.VBox7521.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7521
/-- archive line 7521: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7521 : BoxMarginAt BoxTrial.VBox7521.target (13/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7521.whole_ok BoxTrial.VBox7521.node_checks (by decide +kernel)
theorem marginK_7521 : BoxMarginAt BoxTrial.VBox7521.target (floorOfK 4000 7521 BoxTrial.VBox7521.target) :=
  boxMarginAt_mono marginAt_7521 (by decide +kernel)
open private BoxTrial.VBox7523.whole_ok BoxTrial.VBox7523.node_checks BoxTrial.VBox7523.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7523
/-- archive line 7523: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7523 : BoxMarginAt BoxTrial.VBox7523.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7523.whole_ok BoxTrial.VBox7523.node_checks (by decide +kernel)
theorem marginK_7523 : BoxMarginAt BoxTrial.VBox7523.target (floorOfK 4000 7523 BoxTrial.VBox7523.target) :=
  boxMarginAt_mono marginAt_7523 (by decide +kernel)
open private BoxTrial.VBox7525.whole_ok BoxTrial.VBox7525.node_checks BoxTrial.VBox7525.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7525
/-- archive line 7525: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7525 : BoxMarginAt BoxTrial.VBox7525.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7525.whole_ok BoxTrial.VBox7525.node_checks (by decide +kernel)
theorem marginK_7525 : BoxMarginAt BoxTrial.VBox7525.target (floorOfK 4000 7525 BoxTrial.VBox7525.target) :=
  boxMarginAt_mono marginAt_7525 (by decide +kernel)
open private BoxTrial.VBox7526.whole_ok BoxTrial.VBox7526.node_checks BoxTrial.VBox7526.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7526
/-- archive line 7526: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7526 : BoxMarginAt BoxTrial.VBox7526.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7526.whole_ok BoxTrial.VBox7526.node_checks (by decide +kernel)
theorem marginK_7526 : BoxMarginAt BoxTrial.VBox7526.target (floorOfK 4000 7526 BoxTrial.VBox7526.target) :=
  boxMarginAt_mono marginAt_7526 (by decide +kernel)
open private BoxTrial.VBox7536.whole_ok BoxTrial.VBox7536.node_checks BoxTrial.VBox7536.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7536
/-- archive line 7536: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7536 : BoxMarginAt BoxTrial.VBox7536.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7536.whole_ok BoxTrial.VBox7536.node_checks (by decide +kernel)
theorem marginK_7536 : BoxMarginAt BoxTrial.VBox7536.target (floorOfK 4000 7536 BoxTrial.VBox7536.target) :=
  boxMarginAt_mono marginAt_7536 (by decide +kernel)
open private BoxTrial.VBox7541.whole_ok BoxTrial.VBox7541.node_checks BoxTrial.VBox7541.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7541
/-- archive line 7541: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7541 : BoxMarginAt BoxTrial.VBox7541.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7541.whole_ok BoxTrial.VBox7541.node_checks (by decide +kernel)
theorem marginK_7541 : BoxMarginAt BoxTrial.VBox7541.target (floorOfK 4000 7541 BoxTrial.VBox7541.target) :=
  boxMarginAt_mono marginAt_7541 (by decide +kernel)
open private BoxTrial.VBox7542.whole_ok BoxTrial.VBox7542.node_checks BoxTrial.VBox7542.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7542
/-- archive line 7542: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7542 : BoxMarginAt BoxTrial.VBox7542.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7542.whole_ok BoxTrial.VBox7542.node_checks (by decide +kernel)
theorem marginK_7542 : BoxMarginAt BoxTrial.VBox7542.target (floorOfK 4000 7542 BoxTrial.VBox7542.target) :=
  boxMarginAt_mono marginAt_7542 (by decide +kernel)
open private BoxTrial.VBox7550.whole_ok BoxTrial.VBox7550.node_checks BoxTrial.VBox7550.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7550
/-- archive line 7550: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7550 : BoxMarginAt BoxTrial.VBox7550.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7550.whole_ok BoxTrial.VBox7550.node_checks (by decide +kernel)
theorem marginK_7550 : BoxMarginAt BoxTrial.VBox7550.target (floorOfK 4000 7550 BoxTrial.VBox7550.target) :=
  boxMarginAt_mono marginAt_7550 (by decide +kernel)
open private BoxTrial.VBox7551.whole_ok BoxTrial.VBox7551.node_checks BoxTrial.VBox7551.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7551
/-- archive line 7551: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7551 : BoxMarginAt BoxTrial.VBox7551.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7551.whole_ok BoxTrial.VBox7551.node_checks (by decide +kernel)
theorem marginK_7551 : BoxMarginAt BoxTrial.VBox7551.target (floorOfK 4000 7551 BoxTrial.VBox7551.target) :=
  boxMarginAt_mono marginAt_7551 (by decide +kernel)
end BoxTrial.VAt_c055
