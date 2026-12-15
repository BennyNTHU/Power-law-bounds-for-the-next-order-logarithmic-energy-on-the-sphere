import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7331
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7335
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7348
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7349
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7351
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7352
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7355
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7356
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7358
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7359
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7363
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7364
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7366
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7367
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7371
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7372
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7374
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7375
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7378
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7379
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7381
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7382
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7387
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7388
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7390
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7391
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7394
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7395
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7397
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7398
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7402
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7403
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7405
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7406
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7410
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7411
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7413
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7414
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7417
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7418
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7420
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7421
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7427
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7428
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7430
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7431
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7435
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7436
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7438
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7439
namespace BoxTrial.VAt_c054
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox7331.whole_ok BoxTrial.VBox7331.node_checks BoxTrial.VBox7331.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7331
/-- archive line 7331: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7331 : BoxMarginAt BoxTrial.VBox7331.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7331.whole_ok BoxTrial.VBox7331.node_checks (by decide +kernel)
theorem marginK_7331 : BoxMarginAt BoxTrial.VBox7331.target (floorOfK 4000 7331 BoxTrial.VBox7331.target) :=
  boxMarginAt_mono marginAt_7331 (by decide +kernel)
open private BoxTrial.VBox7335.whole_ok BoxTrial.VBox7335.node_checks BoxTrial.VBox7335.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7335
/-- archive line 7335: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7335 : BoxMarginAt BoxTrial.VBox7335.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7335.whole_ok BoxTrial.VBox7335.node_checks (by decide +kernel)
theorem marginK_7335 : BoxMarginAt BoxTrial.VBox7335.target (floorOfK 4000 7335 BoxTrial.VBox7335.target) :=
  boxMarginAt_mono marginAt_7335 (by decide +kernel)
open private BoxTrial.VBox7348.whole_ok BoxTrial.VBox7348.node_checks BoxTrial.VBox7348.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7348
/-- archive line 7348: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7348 : BoxMarginAt BoxTrial.VBox7348.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7348.whole_ok BoxTrial.VBox7348.node_checks (by decide +kernel)
theorem marginK_7348 : BoxMarginAt BoxTrial.VBox7348.target (floorOfK 4000 7348 BoxTrial.VBox7348.target) :=
  boxMarginAt_mono marginAt_7348 (by decide +kernel)
open private BoxTrial.VBox7349.whole_ok BoxTrial.VBox7349.node_checks BoxTrial.VBox7349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7349
/-- archive line 7349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7349 : BoxMarginAt BoxTrial.VBox7349.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7349.whole_ok BoxTrial.VBox7349.node_checks (by decide +kernel)
theorem marginK_7349 : BoxMarginAt BoxTrial.VBox7349.target (floorOfK 4000 7349 BoxTrial.VBox7349.target) :=
  boxMarginAt_mono marginAt_7349 (by decide +kernel)
open private BoxTrial.VBox7351.whole_ok BoxTrial.VBox7351.node_checks BoxTrial.VBox7351.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7351
/-- archive line 7351: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7351 : BoxMarginAt BoxTrial.VBox7351.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7351.whole_ok BoxTrial.VBox7351.node_checks (by decide +kernel)
theorem marginK_7351 : BoxMarginAt BoxTrial.VBox7351.target (floorOfK 4000 7351 BoxTrial.VBox7351.target) :=
  boxMarginAt_mono marginAt_7351 (by decide +kernel)
open private BoxTrial.VBox7352.whole_ok BoxTrial.VBox7352.node_checks BoxTrial.VBox7352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7352
/-- archive line 7352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7352 : BoxMarginAt BoxTrial.VBox7352.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7352.whole_ok BoxTrial.VBox7352.node_checks (by decide +kernel)
theorem marginK_7352 : BoxMarginAt BoxTrial.VBox7352.target (floorOfK 4000 7352 BoxTrial.VBox7352.target) :=
  boxMarginAt_mono marginAt_7352 (by decide +kernel)
open private BoxTrial.VBox7355.whole_ok BoxTrial.VBox7355.node_checks BoxTrial.VBox7355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7355
/-- archive line 7355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7355 : BoxMarginAt BoxTrial.VBox7355.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7355.whole_ok BoxTrial.VBox7355.node_checks (by decide +kernel)
theorem marginK_7355 : BoxMarginAt BoxTrial.VBox7355.target (floorOfK 4000 7355 BoxTrial.VBox7355.target) :=
  boxMarginAt_mono marginAt_7355 (by decide +kernel)
open private BoxTrial.VBox7356.whole_ok BoxTrial.VBox7356.node_checks BoxTrial.VBox7356.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7356
/-- archive line 7356: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7356 : BoxMarginAt BoxTrial.VBox7356.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7356.whole_ok BoxTrial.VBox7356.node_checks (by decide +kernel)
theorem marginK_7356 : BoxMarginAt BoxTrial.VBox7356.target (floorOfK 4000 7356 BoxTrial.VBox7356.target) :=
  boxMarginAt_mono marginAt_7356 (by decide +kernel)
open private BoxTrial.VBox7358.whole_ok BoxTrial.VBox7358.node_checks BoxTrial.VBox7358.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7358
/-- archive line 7358: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7358 : BoxMarginAt BoxTrial.VBox7358.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7358.whole_ok BoxTrial.VBox7358.node_checks (by decide +kernel)
theorem marginK_7358 : BoxMarginAt BoxTrial.VBox7358.target (floorOfK 4000 7358 BoxTrial.VBox7358.target) :=
  boxMarginAt_mono marginAt_7358 (by decide +kernel)
open private BoxTrial.VBox7359.whole_ok BoxTrial.VBox7359.node_checks BoxTrial.VBox7359.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7359
/-- archive line 7359: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7359 : BoxMarginAt BoxTrial.VBox7359.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7359.whole_ok BoxTrial.VBox7359.node_checks (by decide +kernel)
theorem marginK_7359 : BoxMarginAt BoxTrial.VBox7359.target (floorOfK 4000 7359 BoxTrial.VBox7359.target) :=
  boxMarginAt_mono marginAt_7359 (by decide +kernel)
open private BoxTrial.VBox7363.whole_ok BoxTrial.VBox7363.node_checks BoxTrial.VBox7363.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7363
/-- archive line 7363: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7363 : BoxMarginAt BoxTrial.VBox7363.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7363.whole_ok BoxTrial.VBox7363.node_checks (by decide +kernel)
theorem marginK_7363 : BoxMarginAt BoxTrial.VBox7363.target (floorOfK 4000 7363 BoxTrial.VBox7363.target) :=
  boxMarginAt_mono marginAt_7363 (by decide +kernel)
open private BoxTrial.VBox7364.whole_ok BoxTrial.VBox7364.node_checks BoxTrial.VBox7364.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7364
/-- archive line 7364: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7364 : BoxMarginAt BoxTrial.VBox7364.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7364.whole_ok BoxTrial.VBox7364.node_checks (by decide +kernel)
theorem marginK_7364 : BoxMarginAt BoxTrial.VBox7364.target (floorOfK 4000 7364 BoxTrial.VBox7364.target) :=
  boxMarginAt_mono marginAt_7364 (by decide +kernel)
open private BoxTrial.VBox7366.whole_ok BoxTrial.VBox7366.node_checks BoxTrial.VBox7366.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7366
/-- archive line 7366: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7366 : BoxMarginAt BoxTrial.VBox7366.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7366.whole_ok BoxTrial.VBox7366.node_checks (by decide +kernel)
theorem marginK_7366 : BoxMarginAt BoxTrial.VBox7366.target (floorOfK 4000 7366 BoxTrial.VBox7366.target) :=
  boxMarginAt_mono marginAt_7366 (by decide +kernel)
open private BoxTrial.VBox7367.whole_ok BoxTrial.VBox7367.node_checks BoxTrial.VBox7367.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7367
/-- archive line 7367: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7367 : BoxMarginAt BoxTrial.VBox7367.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7367.whole_ok BoxTrial.VBox7367.node_checks (by decide +kernel)
theorem marginK_7367 : BoxMarginAt BoxTrial.VBox7367.target (floorOfK 4000 7367 BoxTrial.VBox7367.target) :=
  boxMarginAt_mono marginAt_7367 (by decide +kernel)
open private BoxTrial.VBox7371.whole_ok BoxTrial.VBox7371.node_checks BoxTrial.VBox7371.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7371
/-- archive line 7371: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7371 : BoxMarginAt BoxTrial.VBox7371.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7371.whole_ok BoxTrial.VBox7371.node_checks (by decide +kernel)
theorem marginK_7371 : BoxMarginAt BoxTrial.VBox7371.target (floorOfK 4000 7371 BoxTrial.VBox7371.target) :=
  boxMarginAt_mono marginAt_7371 (by decide +kernel)
open private BoxTrial.VBox7372.whole_ok BoxTrial.VBox7372.node_checks BoxTrial.VBox7372.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7372
/-- archive line 7372: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7372 : BoxMarginAt BoxTrial.VBox7372.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox7372.whole_ok BoxTrial.VBox7372.node_checks (by decide +kernel)
theorem marginK_7372 : BoxMarginAt BoxTrial.VBox7372.target (floorOfK 4000 7372 BoxTrial.VBox7372.target) :=
  boxMarginAt_mono marginAt_7372 (by decide +kernel)
open private BoxTrial.VBox7374.whole_ok BoxTrial.VBox7374.node_checks BoxTrial.VBox7374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7374
/-- archive line 7374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7374 : BoxMarginAt BoxTrial.VBox7374.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7374.whole_ok BoxTrial.VBox7374.node_checks (by decide +kernel)
theorem marginK_7374 : BoxMarginAt BoxTrial.VBox7374.target (floorOfK 4000 7374 BoxTrial.VBox7374.target) :=
  boxMarginAt_mono marginAt_7374 (by decide +kernel)
open private BoxTrial.VBox7375.whole_ok BoxTrial.VBox7375.node_checks BoxTrial.VBox7375.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7375
/-- archive line 7375: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7375 : BoxMarginAt BoxTrial.VBox7375.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7375.whole_ok BoxTrial.VBox7375.node_checks (by decide +kernel)
theorem marginK_7375 : BoxMarginAt BoxTrial.VBox7375.target (floorOfK 4000 7375 BoxTrial.VBox7375.target) :=
  boxMarginAt_mono marginAt_7375 (by decide +kernel)
open private BoxTrial.VBox7378.whole_ok BoxTrial.VBox7378.node_checks BoxTrial.VBox7378.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7378
/-- archive line 7378: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7378 : BoxMarginAt BoxTrial.VBox7378.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7378.whole_ok BoxTrial.VBox7378.node_checks (by decide +kernel)
theorem marginK_7378 : BoxMarginAt BoxTrial.VBox7378.target (floorOfK 4000 7378 BoxTrial.VBox7378.target) :=
  boxMarginAt_mono marginAt_7378 (by decide +kernel)
open private BoxTrial.VBox7379.whole_ok BoxTrial.VBox7379.node_checks BoxTrial.VBox7379.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7379
/-- archive line 7379: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7379 : BoxMarginAt BoxTrial.VBox7379.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7379.whole_ok BoxTrial.VBox7379.node_checks (by decide +kernel)
theorem marginK_7379 : BoxMarginAt BoxTrial.VBox7379.target (floorOfK 4000 7379 BoxTrial.VBox7379.target) :=
  boxMarginAt_mono marginAt_7379 (by decide +kernel)
open private BoxTrial.VBox7381.whole_ok BoxTrial.VBox7381.node_checks BoxTrial.VBox7381.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7381
/-- archive line 7381: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7381 : BoxMarginAt BoxTrial.VBox7381.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7381.whole_ok BoxTrial.VBox7381.node_checks (by decide +kernel)
theorem marginK_7381 : BoxMarginAt BoxTrial.VBox7381.target (floorOfK 4000 7381 BoxTrial.VBox7381.target) :=
  boxMarginAt_mono marginAt_7381 (by decide +kernel)
open private BoxTrial.VBox7382.whole_ok BoxTrial.VBox7382.node_checks BoxTrial.VBox7382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7382
/-- archive line 7382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7382 : BoxMarginAt BoxTrial.VBox7382.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7382.whole_ok BoxTrial.VBox7382.node_checks (by decide +kernel)
theorem marginK_7382 : BoxMarginAt BoxTrial.VBox7382.target (floorOfK 4000 7382 BoxTrial.VBox7382.target) :=
  boxMarginAt_mono marginAt_7382 (by decide +kernel)
open private BoxTrial.VBox7387.whole_ok BoxTrial.VBox7387.node_checks BoxTrial.VBox7387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7387
/-- archive line 7387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7387 : BoxMarginAt BoxTrial.VBox7387.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7387.whole_ok BoxTrial.VBox7387.node_checks (by decide +kernel)
theorem marginK_7387 : BoxMarginAt BoxTrial.VBox7387.target (floorOfK 4000 7387 BoxTrial.VBox7387.target) :=
  boxMarginAt_mono marginAt_7387 (by decide +kernel)
open private BoxTrial.VBox7388.whole_ok BoxTrial.VBox7388.node_checks BoxTrial.VBox7388.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7388
/-- archive line 7388: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7388 : BoxMarginAt BoxTrial.VBox7388.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7388.whole_ok BoxTrial.VBox7388.node_checks (by decide +kernel)
theorem marginK_7388 : BoxMarginAt BoxTrial.VBox7388.target (floorOfK 4000 7388 BoxTrial.VBox7388.target) :=
  boxMarginAt_mono marginAt_7388 (by decide +kernel)
open private BoxTrial.VBox7390.whole_ok BoxTrial.VBox7390.node_checks BoxTrial.VBox7390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7390
/-- archive line 7390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7390 : BoxMarginAt BoxTrial.VBox7390.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7390.whole_ok BoxTrial.VBox7390.node_checks (by decide +kernel)
theorem marginK_7390 : BoxMarginAt BoxTrial.VBox7390.target (floorOfK 4000 7390 BoxTrial.VBox7390.target) :=
  boxMarginAt_mono marginAt_7390 (by decide +kernel)
open private BoxTrial.VBox7391.whole_ok BoxTrial.VBox7391.node_checks BoxTrial.VBox7391.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7391
/-- archive line 7391: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7391 : BoxMarginAt BoxTrial.VBox7391.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7391.whole_ok BoxTrial.VBox7391.node_checks (by decide +kernel)
theorem marginK_7391 : BoxMarginAt BoxTrial.VBox7391.target (floorOfK 4000 7391 BoxTrial.VBox7391.target) :=
  boxMarginAt_mono marginAt_7391 (by decide +kernel)
open private BoxTrial.VBox7394.whole_ok BoxTrial.VBox7394.node_checks BoxTrial.VBox7394.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7394
/-- archive line 7394: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7394 : BoxMarginAt BoxTrial.VBox7394.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7394.whole_ok BoxTrial.VBox7394.node_checks (by decide +kernel)
theorem marginK_7394 : BoxMarginAt BoxTrial.VBox7394.target (floorOfK 4000 7394 BoxTrial.VBox7394.target) :=
  boxMarginAt_mono marginAt_7394 (by decide +kernel)
open private BoxTrial.VBox7395.whole_ok BoxTrial.VBox7395.node_checks BoxTrial.VBox7395.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7395
/-- archive line 7395: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7395 : BoxMarginAt BoxTrial.VBox7395.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7395.whole_ok BoxTrial.VBox7395.node_checks (by decide +kernel)
theorem marginK_7395 : BoxMarginAt BoxTrial.VBox7395.target (floorOfK 4000 7395 BoxTrial.VBox7395.target) :=
  boxMarginAt_mono marginAt_7395 (by decide +kernel)
open private BoxTrial.VBox7397.whole_ok BoxTrial.VBox7397.node_checks BoxTrial.VBox7397.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7397
/-- archive line 7397: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7397 : BoxMarginAt BoxTrial.VBox7397.target (9/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7397.whole_ok BoxTrial.VBox7397.node_checks (by decide +kernel)
theorem marginK_7397 : BoxMarginAt BoxTrial.VBox7397.target (floorOfK 4000 7397 BoxTrial.VBox7397.target) :=
  boxMarginAt_mono marginAt_7397 (by decide +kernel)
open private BoxTrial.VBox7398.whole_ok BoxTrial.VBox7398.node_checks BoxTrial.VBox7398.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7398
/-- archive line 7398: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7398 : BoxMarginAt BoxTrial.VBox7398.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7398.whole_ok BoxTrial.VBox7398.node_checks (by decide +kernel)
theorem marginK_7398 : BoxMarginAt BoxTrial.VBox7398.target (floorOfK 4000 7398 BoxTrial.VBox7398.target) :=
  boxMarginAt_mono marginAt_7398 (by decide +kernel)
open private BoxTrial.VBox7402.whole_ok BoxTrial.VBox7402.node_checks BoxTrial.VBox7402.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7402
/-- archive line 7402: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7402 : BoxMarginAt BoxTrial.VBox7402.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7402.whole_ok BoxTrial.VBox7402.node_checks (by decide +kernel)
theorem marginK_7402 : BoxMarginAt BoxTrial.VBox7402.target (floorOfK 4000 7402 BoxTrial.VBox7402.target) :=
  boxMarginAt_mono marginAt_7402 (by decide +kernel)
open private BoxTrial.VBox7403.whole_ok BoxTrial.VBox7403.node_checks BoxTrial.VBox7403.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7403
/-- archive line 7403: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7403 : BoxMarginAt BoxTrial.VBox7403.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7403.whole_ok BoxTrial.VBox7403.node_checks (by decide +kernel)
theorem marginK_7403 : BoxMarginAt BoxTrial.VBox7403.target (floorOfK 4000 7403 BoxTrial.VBox7403.target) :=
  boxMarginAt_mono marginAt_7403 (by decide +kernel)
open private BoxTrial.VBox7405.whole_ok BoxTrial.VBox7405.node_checks BoxTrial.VBox7405.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7405
/-- archive line 7405: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7405 : BoxMarginAt BoxTrial.VBox7405.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7405.whole_ok BoxTrial.VBox7405.node_checks (by decide +kernel)
theorem marginK_7405 : BoxMarginAt BoxTrial.VBox7405.target (floorOfK 4000 7405 BoxTrial.VBox7405.target) :=
  boxMarginAt_mono marginAt_7405 (by decide +kernel)
open private BoxTrial.VBox7406.whole_ok BoxTrial.VBox7406.node_checks BoxTrial.VBox7406.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7406
/-- archive line 7406: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7406 : BoxMarginAt BoxTrial.VBox7406.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7406.whole_ok BoxTrial.VBox7406.node_checks (by decide +kernel)
theorem marginK_7406 : BoxMarginAt BoxTrial.VBox7406.target (floorOfK 4000 7406 BoxTrial.VBox7406.target) :=
  boxMarginAt_mono marginAt_7406 (by decide +kernel)
open private BoxTrial.VBox7410.whole_ok BoxTrial.VBox7410.node_checks BoxTrial.VBox7410.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7410
/-- archive line 7410: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7410 : BoxMarginAt BoxTrial.VBox7410.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7410.whole_ok BoxTrial.VBox7410.node_checks (by decide +kernel)
theorem marginK_7410 : BoxMarginAt BoxTrial.VBox7410.target (floorOfK 4000 7410 BoxTrial.VBox7410.target) :=
  boxMarginAt_mono marginAt_7410 (by decide +kernel)
open private BoxTrial.VBox7411.whole_ok BoxTrial.VBox7411.node_checks BoxTrial.VBox7411.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7411
/-- archive line 7411: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7411 : BoxMarginAt BoxTrial.VBox7411.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7411.whole_ok BoxTrial.VBox7411.node_checks (by decide +kernel)
theorem marginK_7411 : BoxMarginAt BoxTrial.VBox7411.target (floorOfK 4000 7411 BoxTrial.VBox7411.target) :=
  boxMarginAt_mono marginAt_7411 (by decide +kernel)
open private BoxTrial.VBox7413.whole_ok BoxTrial.VBox7413.node_checks BoxTrial.VBox7413.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7413
/-- archive line 7413: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7413 : BoxMarginAt BoxTrial.VBox7413.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7413.whole_ok BoxTrial.VBox7413.node_checks (by decide +kernel)
theorem marginK_7413 : BoxMarginAt BoxTrial.VBox7413.target (floorOfK 4000 7413 BoxTrial.VBox7413.target) :=
  boxMarginAt_mono marginAt_7413 (by decide +kernel)
open private BoxTrial.VBox7414.whole_ok BoxTrial.VBox7414.node_checks BoxTrial.VBox7414.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7414
/-- archive line 7414: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7414 : BoxMarginAt BoxTrial.VBox7414.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7414.whole_ok BoxTrial.VBox7414.node_checks (by decide +kernel)
theorem marginK_7414 : BoxMarginAt BoxTrial.VBox7414.target (floorOfK 4000 7414 BoxTrial.VBox7414.target) :=
  boxMarginAt_mono marginAt_7414 (by decide +kernel)
open private BoxTrial.VBox7417.whole_ok BoxTrial.VBox7417.node_checks BoxTrial.VBox7417.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7417
/-- archive line 7417: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7417 : BoxMarginAt BoxTrial.VBox7417.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7417.whole_ok BoxTrial.VBox7417.node_checks (by decide +kernel)
theorem marginK_7417 : BoxMarginAt BoxTrial.VBox7417.target (floorOfK 4000 7417 BoxTrial.VBox7417.target) :=
  boxMarginAt_mono marginAt_7417 (by decide +kernel)
open private BoxTrial.VBox7418.whole_ok BoxTrial.VBox7418.node_checks BoxTrial.VBox7418.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7418
/-- archive line 7418: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7418 : BoxMarginAt BoxTrial.VBox7418.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7418.whole_ok BoxTrial.VBox7418.node_checks (by decide +kernel)
theorem marginK_7418 : BoxMarginAt BoxTrial.VBox7418.target (floorOfK 4000 7418 BoxTrial.VBox7418.target) :=
  boxMarginAt_mono marginAt_7418 (by decide +kernel)
open private BoxTrial.VBox7420.whole_ok BoxTrial.VBox7420.node_checks BoxTrial.VBox7420.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7420
/-- archive line 7420: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7420 : BoxMarginAt BoxTrial.VBox7420.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7420.whole_ok BoxTrial.VBox7420.node_checks (by decide +kernel)
theorem marginK_7420 : BoxMarginAt BoxTrial.VBox7420.target (floorOfK 4000 7420 BoxTrial.VBox7420.target) :=
  boxMarginAt_mono marginAt_7420 (by decide +kernel)
open private BoxTrial.VBox7421.whole_ok BoxTrial.VBox7421.node_checks BoxTrial.VBox7421.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7421
/-- archive line 7421: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7421 : BoxMarginAt BoxTrial.VBox7421.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7421.whole_ok BoxTrial.VBox7421.node_checks (by decide +kernel)
theorem marginK_7421 : BoxMarginAt BoxTrial.VBox7421.target (floorOfK 4000 7421 BoxTrial.VBox7421.target) :=
  boxMarginAt_mono marginAt_7421 (by decide +kernel)
open private BoxTrial.VBox7427.whole_ok BoxTrial.VBox7427.node_checks BoxTrial.VBox7427.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7427
/-- archive line 7427: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7427 : BoxMarginAt BoxTrial.VBox7427.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7427.whole_ok BoxTrial.VBox7427.node_checks (by decide +kernel)
theorem marginK_7427 : BoxMarginAt BoxTrial.VBox7427.target (floorOfK 4000 7427 BoxTrial.VBox7427.target) :=
  boxMarginAt_mono marginAt_7427 (by decide +kernel)
open private BoxTrial.VBox7428.whole_ok BoxTrial.VBox7428.node_checks BoxTrial.VBox7428.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7428
/-- archive line 7428: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7428 : BoxMarginAt BoxTrial.VBox7428.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7428.whole_ok BoxTrial.VBox7428.node_checks (by decide +kernel)
theorem marginK_7428 : BoxMarginAt BoxTrial.VBox7428.target (floorOfK 4000 7428 BoxTrial.VBox7428.target) :=
  boxMarginAt_mono marginAt_7428 (by decide +kernel)
open private BoxTrial.VBox7430.whole_ok BoxTrial.VBox7430.node_checks BoxTrial.VBox7430.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7430
/-- archive line 7430: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7430 : BoxMarginAt BoxTrial.VBox7430.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7430.whole_ok BoxTrial.VBox7430.node_checks (by decide +kernel)
theorem marginK_7430 : BoxMarginAt BoxTrial.VBox7430.target (floorOfK 4000 7430 BoxTrial.VBox7430.target) :=
  boxMarginAt_mono marginAt_7430 (by decide +kernel)
open private BoxTrial.VBox7431.whole_ok BoxTrial.VBox7431.node_checks BoxTrial.VBox7431.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7431
/-- archive line 7431: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7431 : BoxMarginAt BoxTrial.VBox7431.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7431.whole_ok BoxTrial.VBox7431.node_checks (by decide +kernel)
theorem marginK_7431 : BoxMarginAt BoxTrial.VBox7431.target (floorOfK 4000 7431 BoxTrial.VBox7431.target) :=
  boxMarginAt_mono marginAt_7431 (by decide +kernel)
open private BoxTrial.VBox7435.whole_ok BoxTrial.VBox7435.node_checks BoxTrial.VBox7435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7435
/-- archive line 7435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7435 : BoxMarginAt BoxTrial.VBox7435.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7435.whole_ok BoxTrial.VBox7435.node_checks (by decide +kernel)
theorem marginK_7435 : BoxMarginAt BoxTrial.VBox7435.target (floorOfK 4000 7435 BoxTrial.VBox7435.target) :=
  boxMarginAt_mono marginAt_7435 (by decide +kernel)
open private BoxTrial.VBox7436.whole_ok BoxTrial.VBox7436.node_checks BoxTrial.VBox7436.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7436
/-- archive line 7436: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7436 : BoxMarginAt BoxTrial.VBox7436.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7436.whole_ok BoxTrial.VBox7436.node_checks (by decide +kernel)
theorem marginK_7436 : BoxMarginAt BoxTrial.VBox7436.target (floorOfK 4000 7436 BoxTrial.VBox7436.target) :=
  boxMarginAt_mono marginAt_7436 (by decide +kernel)
open private BoxTrial.VBox7438.whole_ok BoxTrial.VBox7438.node_checks BoxTrial.VBox7438.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7438
/-- archive line 7438: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7438 : BoxMarginAt BoxTrial.VBox7438.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7438.whole_ok BoxTrial.VBox7438.node_checks (by decide +kernel)
theorem marginK_7438 : BoxMarginAt BoxTrial.VBox7438.target (floorOfK 4000 7438 BoxTrial.VBox7438.target) :=
  boxMarginAt_mono marginAt_7438 (by decide +kernel)
open private BoxTrial.VBox7439.whole_ok BoxTrial.VBox7439.node_checks BoxTrial.VBox7439.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7439
/-- archive line 7439: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7439 : BoxMarginAt BoxTrial.VBox7439.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7439.whole_ok BoxTrial.VBox7439.node_checks (by decide +kernel)
theorem marginK_7439 : BoxMarginAt BoxTrial.VBox7439.target (floorOfK 4000 7439 BoxTrial.VBox7439.target) :=
  boxMarginAt_mono marginAt_7439 (by decide +kernel)
end BoxTrial.VAt_c054
