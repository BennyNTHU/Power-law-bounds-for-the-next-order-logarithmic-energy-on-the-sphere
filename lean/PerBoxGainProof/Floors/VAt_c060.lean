import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8349
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8352
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8353
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8355
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8357
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8358
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8363
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8364
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8366
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8367
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8370
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8371
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8373
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8374
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8378
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8381
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8382
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8384
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8385
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8388
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8389
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8392
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8393
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8395
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8396
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8400
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8401
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8404
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8405
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8407
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8408
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8411
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8412
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8415
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8416
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8418
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8419
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8427
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8428
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8430
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8431
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8434
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8435
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8437
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8438
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8442
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8443
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8445
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8447
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8448
namespace BoxTrial.VAt_c060
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox8349.whole_ok BoxTrial.VBox8349.node_checks BoxTrial.VBox8349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8349
/-- archive line 8349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8349 : BoxMarginAt BoxTrial.VBox8349.target (71/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8349.whole_ok BoxTrial.VBox8349.node_checks (by decide +kernel)
theorem marginK_8349 : BoxMarginAt BoxTrial.VBox8349.target (floorOfK 4000 8349 BoxTrial.VBox8349.target) :=
  boxMarginAt_mono marginAt_8349 (by decide +kernel)
open private BoxTrial.VBox8352.whole_ok BoxTrial.VBox8352.node_checks BoxTrial.VBox8352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8352
/-- archive line 8352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8352 : BoxMarginAt BoxTrial.VBox8352.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8352.whole_ok BoxTrial.VBox8352.node_checks (by decide +kernel)
theorem marginK_8352 : BoxMarginAt BoxTrial.VBox8352.target (floorOfK 4000 8352 BoxTrial.VBox8352.target) :=
  boxMarginAt_mono marginAt_8352 (by decide +kernel)
open private BoxTrial.VBox8353.whole_ok BoxTrial.VBox8353.node_checks BoxTrial.VBox8353.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8353
/-- archive line 8353: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8353 : BoxMarginAt BoxTrial.VBox8353.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8353.whole_ok BoxTrial.VBox8353.node_checks (by decide +kernel)
theorem marginK_8353 : BoxMarginAt BoxTrial.VBox8353.target (floorOfK 4000 8353 BoxTrial.VBox8353.target) :=
  boxMarginAt_mono marginAt_8353 (by decide +kernel)
open private BoxTrial.VBox8355.whole_ok BoxTrial.VBox8355.node_checks BoxTrial.VBox8355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8355
/-- archive line 8355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8355 : BoxMarginAt BoxTrial.VBox8355.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8355.whole_ok BoxTrial.VBox8355.node_checks (by decide +kernel)
theorem marginK_8355 : BoxMarginAt BoxTrial.VBox8355.target (floorOfK 4000 8355 BoxTrial.VBox8355.target) :=
  boxMarginAt_mono marginAt_8355 (by decide +kernel)
open private BoxTrial.VBox8357.whole_ok BoxTrial.VBox8357.node_checks BoxTrial.VBox8357.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8357
/-- archive line 8357: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8357 : BoxMarginAt BoxTrial.VBox8357.target (19/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8357.whole_ok BoxTrial.VBox8357.node_checks (by decide +kernel)
theorem marginK_8357 : BoxMarginAt BoxTrial.VBox8357.target (floorOfK 4000 8357 BoxTrial.VBox8357.target) :=
  boxMarginAt_mono marginAt_8357 (by decide +kernel)
open private BoxTrial.VBox8358.whole_ok BoxTrial.VBox8358.node_checks BoxTrial.VBox8358.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8358
/-- archive line 8358: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8358 : BoxMarginAt BoxTrial.VBox8358.target (19/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8358.whole_ok BoxTrial.VBox8358.node_checks (by decide +kernel)
theorem marginK_8358 : BoxMarginAt BoxTrial.VBox8358.target (floorOfK 4000 8358 BoxTrial.VBox8358.target) :=
  boxMarginAt_mono marginAt_8358 (by decide +kernel)
open private BoxTrial.VBox8363.whole_ok BoxTrial.VBox8363.node_checks BoxTrial.VBox8363.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8363
/-- archive line 8363: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8363 : BoxMarginAt BoxTrial.VBox8363.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox8363.whole_ok BoxTrial.VBox8363.node_checks (by decide +kernel)
theorem marginK_8363 : BoxMarginAt BoxTrial.VBox8363.target (floorOfK 4000 8363 BoxTrial.VBox8363.target) :=
  boxMarginAt_mono marginAt_8363 (by decide +kernel)
open private BoxTrial.VBox8364.whole_ok BoxTrial.VBox8364.node_checks BoxTrial.VBox8364.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8364
/-- archive line 8364: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8364 : BoxMarginAt BoxTrial.VBox8364.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8364.whole_ok BoxTrial.VBox8364.node_checks (by decide +kernel)
theorem marginK_8364 : BoxMarginAt BoxTrial.VBox8364.target (floorOfK 4000 8364 BoxTrial.VBox8364.target) :=
  boxMarginAt_mono marginAt_8364 (by decide +kernel)
open private BoxTrial.VBox8366.whole_ok BoxTrial.VBox8366.node_checks BoxTrial.VBox8366.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8366
/-- archive line 8366: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8366 : BoxMarginAt BoxTrial.VBox8366.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8366.whole_ok BoxTrial.VBox8366.node_checks (by decide +kernel)
theorem marginK_8366 : BoxMarginAt BoxTrial.VBox8366.target (floorOfK 4000 8366 BoxTrial.VBox8366.target) :=
  boxMarginAt_mono marginAt_8366 (by decide +kernel)
open private BoxTrial.VBox8367.whole_ok BoxTrial.VBox8367.node_checks BoxTrial.VBox8367.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8367
/-- archive line 8367: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8367 : BoxMarginAt BoxTrial.VBox8367.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8367.whole_ok BoxTrial.VBox8367.node_checks (by decide +kernel)
theorem marginK_8367 : BoxMarginAt BoxTrial.VBox8367.target (floorOfK 4000 8367 BoxTrial.VBox8367.target) :=
  boxMarginAt_mono marginAt_8367 (by decide +kernel)
open private BoxTrial.VBox8370.whole_ok BoxTrial.VBox8370.node_checks BoxTrial.VBox8370.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8370
/-- archive line 8370: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8370 : BoxMarginAt BoxTrial.VBox8370.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8370.whole_ok BoxTrial.VBox8370.node_checks (by decide +kernel)
theorem marginK_8370 : BoxMarginAt BoxTrial.VBox8370.target (floorOfK 4000 8370 BoxTrial.VBox8370.target) :=
  boxMarginAt_mono marginAt_8370 (by decide +kernel)
open private BoxTrial.VBox8371.whole_ok BoxTrial.VBox8371.node_checks BoxTrial.VBox8371.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8371
/-- archive line 8371: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8371 : BoxMarginAt BoxTrial.VBox8371.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8371.whole_ok BoxTrial.VBox8371.node_checks (by decide +kernel)
theorem marginK_8371 : BoxMarginAt BoxTrial.VBox8371.target (floorOfK 4000 8371 BoxTrial.VBox8371.target) :=
  boxMarginAt_mono marginAt_8371 (by decide +kernel)
open private BoxTrial.VBox8373.whole_ok BoxTrial.VBox8373.node_checks BoxTrial.VBox8373.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8373
/-- archive line 8373: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8373 : BoxMarginAt BoxTrial.VBox8373.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8373.whole_ok BoxTrial.VBox8373.node_checks (by decide +kernel)
theorem marginK_8373 : BoxMarginAt BoxTrial.VBox8373.target (floorOfK 4000 8373 BoxTrial.VBox8373.target) :=
  boxMarginAt_mono marginAt_8373 (by decide +kernel)
open private BoxTrial.VBox8374.whole_ok BoxTrial.VBox8374.node_checks BoxTrial.VBox8374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8374
/-- archive line 8374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8374 : BoxMarginAt BoxTrial.VBox8374.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8374.whole_ok BoxTrial.VBox8374.node_checks (by decide +kernel)
theorem marginK_8374 : BoxMarginAt BoxTrial.VBox8374.target (floorOfK 4000 8374 BoxTrial.VBox8374.target) :=
  boxMarginAt_mono marginAt_8374 (by decide +kernel)
open private BoxTrial.VBox8378.whole_ok BoxTrial.VBox8378.node_checks BoxTrial.VBox8378.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8378
/-- archive line 8378: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8378 : BoxMarginAt BoxTrial.VBox8378.target (71/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8378.whole_ok BoxTrial.VBox8378.node_checks (by decide +kernel)
theorem marginK_8378 : BoxMarginAt BoxTrial.VBox8378.target (floorOfK 4000 8378 BoxTrial.VBox8378.target) :=
  boxMarginAt_mono marginAt_8378 (by decide +kernel)
open private BoxTrial.VBox8381.whole_ok BoxTrial.VBox8381.node_checks BoxTrial.VBox8381.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8381
/-- archive line 8381: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8381 : BoxMarginAt BoxTrial.VBox8381.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8381.whole_ok BoxTrial.VBox8381.node_checks (by decide +kernel)
theorem marginK_8381 : BoxMarginAt BoxTrial.VBox8381.target (floorOfK 4000 8381 BoxTrial.VBox8381.target) :=
  boxMarginAt_mono marginAt_8381 (by decide +kernel)
open private BoxTrial.VBox8382.whole_ok BoxTrial.VBox8382.node_checks BoxTrial.VBox8382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8382
/-- archive line 8382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8382 : BoxMarginAt BoxTrial.VBox8382.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8382.whole_ok BoxTrial.VBox8382.node_checks (by decide +kernel)
theorem marginK_8382 : BoxMarginAt BoxTrial.VBox8382.target (floorOfK 4000 8382 BoxTrial.VBox8382.target) :=
  boxMarginAt_mono marginAt_8382 (by decide +kernel)
open private BoxTrial.VBox8384.whole_ok BoxTrial.VBox8384.node_checks BoxTrial.VBox8384.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8384
/-- archive line 8384: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8384 : BoxMarginAt BoxTrial.VBox8384.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8384.whole_ok BoxTrial.VBox8384.node_checks (by decide +kernel)
theorem marginK_8384 : BoxMarginAt BoxTrial.VBox8384.target (floorOfK 4000 8384 BoxTrial.VBox8384.target) :=
  boxMarginAt_mono marginAt_8384 (by decide +kernel)
open private BoxTrial.VBox8385.whole_ok BoxTrial.VBox8385.node_checks BoxTrial.VBox8385.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8385
/-- archive line 8385: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8385 : BoxMarginAt BoxTrial.VBox8385.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8385.whole_ok BoxTrial.VBox8385.node_checks (by decide +kernel)
theorem marginK_8385 : BoxMarginAt BoxTrial.VBox8385.target (floorOfK 4000 8385 BoxTrial.VBox8385.target) :=
  boxMarginAt_mono marginAt_8385 (by decide +kernel)
open private BoxTrial.VBox8388.whole_ok BoxTrial.VBox8388.node_checks BoxTrial.VBox8388.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8388
/-- archive line 8388: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8388 : BoxMarginAt BoxTrial.VBox8388.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8388.whole_ok BoxTrial.VBox8388.node_checks (by decide +kernel)
theorem marginK_8388 : BoxMarginAt BoxTrial.VBox8388.target (floorOfK 4000 8388 BoxTrial.VBox8388.target) :=
  boxMarginAt_mono marginAt_8388 (by decide +kernel)
open private BoxTrial.VBox8389.whole_ok BoxTrial.VBox8389.node_checks BoxTrial.VBox8389.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8389
/-- archive line 8389: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8389 : BoxMarginAt BoxTrial.VBox8389.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8389.whole_ok BoxTrial.VBox8389.node_checks (by decide +kernel)
theorem marginK_8389 : BoxMarginAt BoxTrial.VBox8389.target (floorOfK 4000 8389 BoxTrial.VBox8389.target) :=
  boxMarginAt_mono marginAt_8389 (by decide +kernel)
open private BoxTrial.VBox8392.whole_ok BoxTrial.VBox8392.node_checks BoxTrial.VBox8392.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8392
/-- archive line 8392: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8392 : BoxMarginAt BoxTrial.VBox8392.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8392.whole_ok BoxTrial.VBox8392.node_checks (by decide +kernel)
theorem marginK_8392 : BoxMarginAt BoxTrial.VBox8392.target (floorOfK 4000 8392 BoxTrial.VBox8392.target) :=
  boxMarginAt_mono marginAt_8392 (by decide +kernel)
open private BoxTrial.VBox8393.whole_ok BoxTrial.VBox8393.node_checks BoxTrial.VBox8393.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8393
/-- archive line 8393: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8393 : BoxMarginAt BoxTrial.VBox8393.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8393.whole_ok BoxTrial.VBox8393.node_checks (by decide +kernel)
theorem marginK_8393 : BoxMarginAt BoxTrial.VBox8393.target (floorOfK 4000 8393 BoxTrial.VBox8393.target) :=
  boxMarginAt_mono marginAt_8393 (by decide +kernel)
open private BoxTrial.VBox8395.whole_ok BoxTrial.VBox8395.node_checks BoxTrial.VBox8395.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8395
/-- archive line 8395: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8395 : BoxMarginAt BoxTrial.VBox8395.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8395.whole_ok BoxTrial.VBox8395.node_checks (by decide +kernel)
theorem marginK_8395 : BoxMarginAt BoxTrial.VBox8395.target (floorOfK 4000 8395 BoxTrial.VBox8395.target) :=
  boxMarginAt_mono marginAt_8395 (by decide +kernel)
open private BoxTrial.VBox8396.whole_ok BoxTrial.VBox8396.node_checks BoxTrial.VBox8396.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8396
/-- archive line 8396: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8396 : BoxMarginAt BoxTrial.VBox8396.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8396.whole_ok BoxTrial.VBox8396.node_checks (by decide +kernel)
theorem marginK_8396 : BoxMarginAt BoxTrial.VBox8396.target (floorOfK 4000 8396 BoxTrial.VBox8396.target) :=
  boxMarginAt_mono marginAt_8396 (by decide +kernel)
open private BoxTrial.VBox8400.whole_ok BoxTrial.VBox8400.node_checks BoxTrial.VBox8400.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8400
/-- archive line 8400: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8400 : BoxMarginAt BoxTrial.VBox8400.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8400.whole_ok BoxTrial.VBox8400.node_checks (by decide +kernel)
theorem marginK_8400 : BoxMarginAt BoxTrial.VBox8400.target (floorOfK 4000 8400 BoxTrial.VBox8400.target) :=
  boxMarginAt_mono marginAt_8400 (by decide +kernel)
open private BoxTrial.VBox8401.whole_ok BoxTrial.VBox8401.node_checks BoxTrial.VBox8401.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8401
/-- archive line 8401: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8401 : BoxMarginAt BoxTrial.VBox8401.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8401.whole_ok BoxTrial.VBox8401.node_checks (by decide +kernel)
theorem marginK_8401 : BoxMarginAt BoxTrial.VBox8401.target (floorOfK 4000 8401 BoxTrial.VBox8401.target) :=
  boxMarginAt_mono marginAt_8401 (by decide +kernel)
open private BoxTrial.VBox8404.whole_ok BoxTrial.VBox8404.node_checks BoxTrial.VBox8404.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8404
/-- archive line 8404: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8404 : BoxMarginAt BoxTrial.VBox8404.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8404.whole_ok BoxTrial.VBox8404.node_checks (by decide +kernel)
theorem marginK_8404 : BoxMarginAt BoxTrial.VBox8404.target (floorOfK 4000 8404 BoxTrial.VBox8404.target) :=
  boxMarginAt_mono marginAt_8404 (by decide +kernel)
open private BoxTrial.VBox8405.whole_ok BoxTrial.VBox8405.node_checks BoxTrial.VBox8405.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8405
/-- archive line 8405: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8405 : BoxMarginAt BoxTrial.VBox8405.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8405.whole_ok BoxTrial.VBox8405.node_checks (by decide +kernel)
theorem marginK_8405 : BoxMarginAt BoxTrial.VBox8405.target (floorOfK 4000 8405 BoxTrial.VBox8405.target) :=
  boxMarginAt_mono marginAt_8405 (by decide +kernel)
open private BoxTrial.VBox8407.whole_ok BoxTrial.VBox8407.node_checks BoxTrial.VBox8407.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8407
/-- archive line 8407: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8407 : BoxMarginAt BoxTrial.VBox8407.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8407.whole_ok BoxTrial.VBox8407.node_checks (by decide +kernel)
theorem marginK_8407 : BoxMarginAt BoxTrial.VBox8407.target (floorOfK 4000 8407 BoxTrial.VBox8407.target) :=
  boxMarginAt_mono marginAt_8407 (by decide +kernel)
open private BoxTrial.VBox8408.whole_ok BoxTrial.VBox8408.node_checks BoxTrial.VBox8408.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8408
/-- archive line 8408: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8408 : BoxMarginAt BoxTrial.VBox8408.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8408.whole_ok BoxTrial.VBox8408.node_checks (by decide +kernel)
theorem marginK_8408 : BoxMarginAt BoxTrial.VBox8408.target (floorOfK 4000 8408 BoxTrial.VBox8408.target) :=
  boxMarginAt_mono marginAt_8408 (by decide +kernel)
open private BoxTrial.VBox8411.whole_ok BoxTrial.VBox8411.node_checks BoxTrial.VBox8411.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8411
/-- archive line 8411: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8411 : BoxMarginAt BoxTrial.VBox8411.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8411.whole_ok BoxTrial.VBox8411.node_checks (by decide +kernel)
theorem marginK_8411 : BoxMarginAt BoxTrial.VBox8411.target (floorOfK 4000 8411 BoxTrial.VBox8411.target) :=
  boxMarginAt_mono marginAt_8411 (by decide +kernel)
open private BoxTrial.VBox8412.whole_ok BoxTrial.VBox8412.node_checks BoxTrial.VBox8412.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8412
/-- archive line 8412: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8412 : BoxMarginAt BoxTrial.VBox8412.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8412.whole_ok BoxTrial.VBox8412.node_checks (by decide +kernel)
theorem marginK_8412 : BoxMarginAt BoxTrial.VBox8412.target (floorOfK 4000 8412 BoxTrial.VBox8412.target) :=
  boxMarginAt_mono marginAt_8412 (by decide +kernel)
open private BoxTrial.VBox8415.whole_ok BoxTrial.VBox8415.node_checks BoxTrial.VBox8415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8415
/-- archive line 8415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8415 : BoxMarginAt BoxTrial.VBox8415.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8415.whole_ok BoxTrial.VBox8415.node_checks (by decide +kernel)
theorem marginK_8415 : BoxMarginAt BoxTrial.VBox8415.target (floorOfK 4000 8415 BoxTrial.VBox8415.target) :=
  boxMarginAt_mono marginAt_8415 (by decide +kernel)
open private BoxTrial.VBox8416.whole_ok BoxTrial.VBox8416.node_checks BoxTrial.VBox8416.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8416
/-- archive line 8416: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8416 : BoxMarginAt BoxTrial.VBox8416.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8416.whole_ok BoxTrial.VBox8416.node_checks (by decide +kernel)
theorem marginK_8416 : BoxMarginAt BoxTrial.VBox8416.target (floorOfK 4000 8416 BoxTrial.VBox8416.target) :=
  boxMarginAt_mono marginAt_8416 (by decide +kernel)
open private BoxTrial.VBox8418.whole_ok BoxTrial.VBox8418.node_checks BoxTrial.VBox8418.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8418
/-- archive line 8418: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8418 : BoxMarginAt BoxTrial.VBox8418.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8418.whole_ok BoxTrial.VBox8418.node_checks (by decide +kernel)
theorem marginK_8418 : BoxMarginAt BoxTrial.VBox8418.target (floorOfK 4000 8418 BoxTrial.VBox8418.target) :=
  boxMarginAt_mono marginAt_8418 (by decide +kernel)
open private BoxTrial.VBox8419.whole_ok BoxTrial.VBox8419.node_checks BoxTrial.VBox8419.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8419
/-- archive line 8419: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8419 : BoxMarginAt BoxTrial.VBox8419.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8419.whole_ok BoxTrial.VBox8419.node_checks (by decide +kernel)
theorem marginK_8419 : BoxMarginAt BoxTrial.VBox8419.target (floorOfK 4000 8419 BoxTrial.VBox8419.target) :=
  boxMarginAt_mono marginAt_8419 (by decide +kernel)
open private BoxTrial.VBox8427.whole_ok BoxTrial.VBox8427.node_checks BoxTrial.VBox8427.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8427
/-- archive line 8427: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8427 : BoxMarginAt BoxTrial.VBox8427.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8427.whole_ok BoxTrial.VBox8427.node_checks (by decide +kernel)
theorem marginK_8427 : BoxMarginAt BoxTrial.VBox8427.target (floorOfK 4000 8427 BoxTrial.VBox8427.target) :=
  boxMarginAt_mono marginAt_8427 (by decide +kernel)
open private BoxTrial.VBox8428.whole_ok BoxTrial.VBox8428.node_checks BoxTrial.VBox8428.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8428
/-- archive line 8428: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8428 : BoxMarginAt BoxTrial.VBox8428.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8428.whole_ok BoxTrial.VBox8428.node_checks (by decide +kernel)
theorem marginK_8428 : BoxMarginAt BoxTrial.VBox8428.target (floorOfK 4000 8428 BoxTrial.VBox8428.target) :=
  boxMarginAt_mono marginAt_8428 (by decide +kernel)
open private BoxTrial.VBox8430.whole_ok BoxTrial.VBox8430.node_checks BoxTrial.VBox8430.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8430
/-- archive line 8430: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8430 : BoxMarginAt BoxTrial.VBox8430.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8430.whole_ok BoxTrial.VBox8430.node_checks (by decide +kernel)
theorem marginK_8430 : BoxMarginAt BoxTrial.VBox8430.target (floorOfK 4000 8430 BoxTrial.VBox8430.target) :=
  boxMarginAt_mono marginAt_8430 (by decide +kernel)
open private BoxTrial.VBox8431.whole_ok BoxTrial.VBox8431.node_checks BoxTrial.VBox8431.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8431
/-- archive line 8431: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8431 : BoxMarginAt BoxTrial.VBox8431.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8431.whole_ok BoxTrial.VBox8431.node_checks (by decide +kernel)
theorem marginK_8431 : BoxMarginAt BoxTrial.VBox8431.target (floorOfK 4000 8431 BoxTrial.VBox8431.target) :=
  boxMarginAt_mono marginAt_8431 (by decide +kernel)
open private BoxTrial.VBox8434.whole_ok BoxTrial.VBox8434.node_checks BoxTrial.VBox8434.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8434
/-- archive line 8434: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8434 : BoxMarginAt BoxTrial.VBox8434.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8434.whole_ok BoxTrial.VBox8434.node_checks (by decide +kernel)
theorem marginK_8434 : BoxMarginAt BoxTrial.VBox8434.target (floorOfK 4000 8434 BoxTrial.VBox8434.target) :=
  boxMarginAt_mono marginAt_8434 (by decide +kernel)
open private BoxTrial.VBox8435.whole_ok BoxTrial.VBox8435.node_checks BoxTrial.VBox8435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8435
/-- archive line 8435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8435 : BoxMarginAt BoxTrial.VBox8435.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8435.whole_ok BoxTrial.VBox8435.node_checks (by decide +kernel)
theorem marginK_8435 : BoxMarginAt BoxTrial.VBox8435.target (floorOfK 4000 8435 BoxTrial.VBox8435.target) :=
  boxMarginAt_mono marginAt_8435 (by decide +kernel)
open private BoxTrial.VBox8437.whole_ok BoxTrial.VBox8437.node_checks BoxTrial.VBox8437.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8437
/-- archive line 8437: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8437 : BoxMarginAt BoxTrial.VBox8437.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8437.whole_ok BoxTrial.VBox8437.node_checks (by decide +kernel)
theorem marginK_8437 : BoxMarginAt BoxTrial.VBox8437.target (floorOfK 4000 8437 BoxTrial.VBox8437.target) :=
  boxMarginAt_mono marginAt_8437 (by decide +kernel)
open private BoxTrial.VBox8438.whole_ok BoxTrial.VBox8438.node_checks BoxTrial.VBox8438.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8438
/-- archive line 8438: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8438 : BoxMarginAt BoxTrial.VBox8438.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8438.whole_ok BoxTrial.VBox8438.node_checks (by decide +kernel)
theorem marginK_8438 : BoxMarginAt BoxTrial.VBox8438.target (floorOfK 4000 8438 BoxTrial.VBox8438.target) :=
  boxMarginAt_mono marginAt_8438 (by decide +kernel)
open private BoxTrial.VBox8442.whole_ok BoxTrial.VBox8442.node_checks BoxTrial.VBox8442.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8442
/-- archive line 8442: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8442 : BoxMarginAt BoxTrial.VBox8442.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8442.whole_ok BoxTrial.VBox8442.node_checks (by decide +kernel)
theorem marginK_8442 : BoxMarginAt BoxTrial.VBox8442.target (floorOfK 4000 8442 BoxTrial.VBox8442.target) :=
  boxMarginAt_mono marginAt_8442 (by decide +kernel)
open private BoxTrial.VBox8443.whole_ok BoxTrial.VBox8443.node_checks BoxTrial.VBox8443.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8443
/-- archive line 8443: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8443 : BoxMarginAt BoxTrial.VBox8443.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8443.whole_ok BoxTrial.VBox8443.node_checks (by decide +kernel)
theorem marginK_8443 : BoxMarginAt BoxTrial.VBox8443.target (floorOfK 4000 8443 BoxTrial.VBox8443.target) :=
  boxMarginAt_mono marginAt_8443 (by decide +kernel)
open private BoxTrial.VBox8445.whole_ok BoxTrial.VBox8445.node_checks BoxTrial.VBox8445.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8445
/-- archive line 8445: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8445 : BoxMarginAt BoxTrial.VBox8445.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8445.whole_ok BoxTrial.VBox8445.node_checks (by decide +kernel)
theorem marginK_8445 : BoxMarginAt BoxTrial.VBox8445.target (floorOfK 4000 8445 BoxTrial.VBox8445.target) :=
  boxMarginAt_mono marginAt_8445 (by decide +kernel)
open private BoxTrial.VBox8447.whole_ok BoxTrial.VBox8447.node_checks BoxTrial.VBox8447.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8447
/-- archive line 8447: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8447 : BoxMarginAt BoxTrial.VBox8447.target (7/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8447.whole_ok BoxTrial.VBox8447.node_checks (by decide +kernel)
theorem marginK_8447 : BoxMarginAt BoxTrial.VBox8447.target (floorOfK 4000 8447 BoxTrial.VBox8447.target) :=
  boxMarginAt_mono marginAt_8447 (by decide +kernel)
open private BoxTrial.VBox8448.whole_ok BoxTrial.VBox8448.node_checks BoxTrial.VBox8448.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8448
/-- archive line 8448: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8448 : BoxMarginAt BoxTrial.VBox8448.target (13/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8448.whole_ok BoxTrial.VBox8448.node_checks (by decide +kernel)
theorem marginK_8448 : BoxMarginAt BoxTrial.VBox8448.target (floorOfK 4000 8448 BoxTrial.VBox8448.target) :=
  boxMarginAt_mono marginAt_8448 (by decide +kernel)
end BoxTrial.VAt_c060
