import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox307
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox310
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox311
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox314
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox315
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox317
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox318
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox321
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox323
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox325
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox326
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox329
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox330
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox333
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox334
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox336
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox337
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox342
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox346
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox347
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox351
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox355
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox359
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox360
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox363
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox366
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox367
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox373
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox374
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox376
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox377
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox380
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox382
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox383
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox385
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox387
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox388
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox392
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox395
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox397
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox399
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox400
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox404
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox405
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox407
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox408
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox411
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox412
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox414
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox415
namespace BoxTrial.VAt_c001
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox307.whole_ok BoxTrial.VBox307.node_checks BoxTrial.VBox307.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox307
/-- archive line 307: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_307 : BoxMarginAt BoxTrial.VBox307.target (17/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox307.whole_ok BoxTrial.VBox307.node_checks (by decide +kernel)
theorem marginK_307 : BoxMarginAt BoxTrial.VBox307.target (floorOfK 4000 307 BoxTrial.VBox307.target) :=
  boxMarginAt_mono marginAt_307 (by decide +kernel)
open private BoxTrial.VBox310.whole_ok BoxTrial.VBox310.node_checks BoxTrial.VBox310.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox310
/-- archive line 310: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_310 : BoxMarginAt BoxTrial.VBox310.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox310.whole_ok BoxTrial.VBox310.node_checks (by decide +kernel)
theorem marginK_310 : BoxMarginAt BoxTrial.VBox310.target (floorOfK 4000 310 BoxTrial.VBox310.target) :=
  boxMarginAt_mono marginAt_310 (by decide +kernel)
open private BoxTrial.VBox311.whole_ok BoxTrial.VBox311.node_checks BoxTrial.VBox311.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox311
/-- archive line 311: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_311 : BoxMarginAt BoxTrial.VBox311.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox311.whole_ok BoxTrial.VBox311.node_checks (by decide +kernel)
theorem marginK_311 : BoxMarginAt BoxTrial.VBox311.target (floorOfK 4000 311 BoxTrial.VBox311.target) :=
  boxMarginAt_mono marginAt_311 (by decide +kernel)
open private BoxTrial.VBox314.whole_ok BoxTrial.VBox314.node_checks BoxTrial.VBox314.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox314
/-- archive line 314: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_314 : BoxMarginAt BoxTrial.VBox314.target (29/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox314.whole_ok BoxTrial.VBox314.node_checks (by decide +kernel)
theorem marginK_314 : BoxMarginAt BoxTrial.VBox314.target (floorOfK 4000 314 BoxTrial.VBox314.target) :=
  boxMarginAt_mono marginAt_314 (by decide +kernel)
open private BoxTrial.VBox315.whole_ok BoxTrial.VBox315.node_checks BoxTrial.VBox315.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox315
/-- archive line 315: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_315 : BoxMarginAt BoxTrial.VBox315.target (4/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox315.whole_ok BoxTrial.VBox315.node_checks (by decide +kernel)
theorem marginK_315 : BoxMarginAt BoxTrial.VBox315.target (floorOfK 4000 315 BoxTrial.VBox315.target) :=
  boxMarginAt_mono marginAt_315 (by decide +kernel)
open private BoxTrial.VBox317.whole_ok BoxTrial.VBox317.node_checks BoxTrial.VBox317.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox317
/-- archive line 317: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_317 : BoxMarginAt BoxTrial.VBox317.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox317.whole_ok BoxTrial.VBox317.node_checks (by decide +kernel)
theorem marginK_317 : BoxMarginAt BoxTrial.VBox317.target (floorOfK 4000 317 BoxTrial.VBox317.target) :=
  boxMarginAt_mono marginAt_317 (by decide +kernel)
open private BoxTrial.VBox318.whole_ok BoxTrial.VBox318.node_checks BoxTrial.VBox318.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox318
/-- archive line 318: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_318 : BoxMarginAt BoxTrial.VBox318.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox318.whole_ok BoxTrial.VBox318.node_checks (by decide +kernel)
theorem marginK_318 : BoxMarginAt BoxTrial.VBox318.target (floorOfK 4000 318 BoxTrial.VBox318.target) :=
  boxMarginAt_mono marginAt_318 (by decide +kernel)
open private BoxTrial.VBox321.whole_ok BoxTrial.VBox321.node_checks BoxTrial.VBox321.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox321
/-- archive line 321: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_321 : BoxMarginAt BoxTrial.VBox321.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox321.whole_ok BoxTrial.VBox321.node_checks (by decide +kernel)
theorem marginK_321 : BoxMarginAt BoxTrial.VBox321.target (floorOfK 4000 321 BoxTrial.VBox321.target) :=
  boxMarginAt_mono marginAt_321 (by decide +kernel)
open private BoxTrial.VBox323.whole_ok BoxTrial.VBox323.node_checks BoxTrial.VBox323.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox323
/-- archive line 323: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_323 : BoxMarginAt BoxTrial.VBox323.target (7/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox323.whole_ok BoxTrial.VBox323.node_checks (by decide +kernel)
theorem marginK_323 : BoxMarginAt BoxTrial.VBox323.target (floorOfK 4000 323 BoxTrial.VBox323.target) :=
  boxMarginAt_mono marginAt_323 (by decide +kernel)
open private BoxTrial.VBox325.whole_ok BoxTrial.VBox325.node_checks BoxTrial.VBox325.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox325
/-- archive line 325: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_325 : BoxMarginAt BoxTrial.VBox325.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox325.whole_ok BoxTrial.VBox325.node_checks (by decide +kernel)
theorem marginK_325 : BoxMarginAt BoxTrial.VBox325.target (floorOfK 4000 325 BoxTrial.VBox325.target) :=
  boxMarginAt_mono marginAt_325 (by decide +kernel)
open private BoxTrial.VBox326.whole_ok BoxTrial.VBox326.node_checks BoxTrial.VBox326.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox326
/-- archive line 326: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_326 : BoxMarginAt BoxTrial.VBox326.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox326.whole_ok BoxTrial.VBox326.node_checks (by decide +kernel)
theorem marginK_326 : BoxMarginAt BoxTrial.VBox326.target (floorOfK 4000 326 BoxTrial.VBox326.target) :=
  boxMarginAt_mono marginAt_326 (by decide +kernel)
open private BoxTrial.VBox329.whole_ok BoxTrial.VBox329.node_checks BoxTrial.VBox329.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox329
/-- archive line 329: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_329 : BoxMarginAt BoxTrial.VBox329.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox329.whole_ok BoxTrial.VBox329.node_checks (by decide +kernel)
theorem marginK_329 : BoxMarginAt BoxTrial.VBox329.target (floorOfK 4000 329 BoxTrial.VBox329.target) :=
  boxMarginAt_mono marginAt_329 (by decide +kernel)
open private BoxTrial.VBox330.whole_ok BoxTrial.VBox330.node_checks BoxTrial.VBox330.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox330
/-- archive line 330: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_330 : BoxMarginAt BoxTrial.VBox330.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox330.whole_ok BoxTrial.VBox330.node_checks (by decide +kernel)
theorem marginK_330 : BoxMarginAt BoxTrial.VBox330.target (floorOfK 4000 330 BoxTrial.VBox330.target) :=
  boxMarginAt_mono marginAt_330 (by decide +kernel)
open private BoxTrial.VBox333.whole_ok BoxTrial.VBox333.node_checks BoxTrial.VBox333.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox333
/-- archive line 333: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_333 : BoxMarginAt BoxTrial.VBox333.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox333.whole_ok BoxTrial.VBox333.node_checks (by decide +kernel)
theorem marginK_333 : BoxMarginAt BoxTrial.VBox333.target (floorOfK 4000 333 BoxTrial.VBox333.target) :=
  boxMarginAt_mono marginAt_333 (by decide +kernel)
open private BoxTrial.VBox334.whole_ok BoxTrial.VBox334.node_checks BoxTrial.VBox334.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox334
/-- archive line 334: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_334 : BoxMarginAt BoxTrial.VBox334.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox334.whole_ok BoxTrial.VBox334.node_checks (by decide +kernel)
theorem marginK_334 : BoxMarginAt BoxTrial.VBox334.target (floorOfK 4000 334 BoxTrial.VBox334.target) :=
  boxMarginAt_mono marginAt_334 (by decide +kernel)
open private BoxTrial.VBox336.whole_ok BoxTrial.VBox336.node_checks BoxTrial.VBox336.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox336
/-- archive line 336: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_336 : BoxMarginAt BoxTrial.VBox336.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox336.whole_ok BoxTrial.VBox336.node_checks (by decide +kernel)
theorem marginK_336 : BoxMarginAt BoxTrial.VBox336.target (floorOfK 4000 336 BoxTrial.VBox336.target) :=
  boxMarginAt_mono marginAt_336 (by decide +kernel)
open private BoxTrial.VBox337.whole_ok BoxTrial.VBox337.node_checks BoxTrial.VBox337.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox337
/-- archive line 337: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_337 : BoxMarginAt BoxTrial.VBox337.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox337.whole_ok BoxTrial.VBox337.node_checks (by decide +kernel)
theorem marginK_337 : BoxMarginAt BoxTrial.VBox337.target (floorOfK 4000 337 BoxTrial.VBox337.target) :=
  boxMarginAt_mono marginAt_337 (by decide +kernel)
open private BoxTrial.VBox342.whole_ok BoxTrial.VBox342.node_checks BoxTrial.VBox342.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox342
/-- archive line 342: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_342 : BoxMarginAt BoxTrial.VBox342.target (17/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox342.whole_ok BoxTrial.VBox342.node_checks (by decide +kernel)
theorem marginK_342 : BoxMarginAt BoxTrial.VBox342.target (floorOfK 4000 342 BoxTrial.VBox342.target) :=
  boxMarginAt_mono marginAt_342 (by decide +kernel)
open private BoxTrial.VBox346.whole_ok BoxTrial.VBox346.node_checks BoxTrial.VBox346.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox346
/-- archive line 346: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_346 : BoxMarginAt BoxTrial.VBox346.target (41/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox346.whole_ok BoxTrial.VBox346.node_checks (by decide +kernel)
theorem marginK_346 : BoxMarginAt BoxTrial.VBox346.target (floorOfK 4000 346 BoxTrial.VBox346.target) :=
  boxMarginAt_mono marginAt_346 (by decide +kernel)
open private BoxTrial.VBox347.whole_ok BoxTrial.VBox347.node_checks BoxTrial.VBox347.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox347
/-- archive line 347: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_347 : BoxMarginAt BoxTrial.VBox347.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox347.whole_ok BoxTrial.VBox347.node_checks (by decide +kernel)
theorem marginK_347 : BoxMarginAt BoxTrial.VBox347.target (floorOfK 4000 347 BoxTrial.VBox347.target) :=
  boxMarginAt_mono marginAt_347 (by decide +kernel)
open private BoxTrial.VBox351.whole_ok BoxTrial.VBox351.node_checks BoxTrial.VBox351.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox351
/-- archive line 351: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_351 : BoxMarginAt BoxTrial.VBox351.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox351.whole_ok BoxTrial.VBox351.node_checks (by decide +kernel)
theorem marginK_351 : BoxMarginAt BoxTrial.VBox351.target (floorOfK 4000 351 BoxTrial.VBox351.target) :=
  boxMarginAt_mono marginAt_351 (by decide +kernel)
open private BoxTrial.VBox355.whole_ok BoxTrial.VBox355.node_checks BoxTrial.VBox355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox355
/-- archive line 355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_355 : BoxMarginAt BoxTrial.VBox355.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox355.whole_ok BoxTrial.VBox355.node_checks (by decide +kernel)
theorem marginK_355 : BoxMarginAt BoxTrial.VBox355.target (floorOfK 4000 355 BoxTrial.VBox355.target) :=
  boxMarginAt_mono marginAt_355 (by decide +kernel)
open private BoxTrial.VBox359.whole_ok BoxTrial.VBox359.node_checks BoxTrial.VBox359.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox359
/-- archive line 359: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_359 : BoxMarginAt BoxTrial.VBox359.target (9/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox359.whole_ok BoxTrial.VBox359.node_checks (by decide +kernel)
theorem marginK_359 : BoxMarginAt BoxTrial.VBox359.target (floorOfK 4000 359 BoxTrial.VBox359.target) :=
  boxMarginAt_mono marginAt_359 (by decide +kernel)
open private BoxTrial.VBox360.whole_ok BoxTrial.VBox360.node_checks BoxTrial.VBox360.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox360
/-- archive line 360: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_360 : BoxMarginAt BoxTrial.VBox360.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox360.whole_ok BoxTrial.VBox360.node_checks (by decide +kernel)
theorem marginK_360 : BoxMarginAt BoxTrial.VBox360.target (floorOfK 4000 360 BoxTrial.VBox360.target) :=
  boxMarginAt_mono marginAt_360 (by decide +kernel)
open private BoxTrial.VBox363.whole_ok BoxTrial.VBox363.node_checks BoxTrial.VBox363.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox363
/-- archive line 363: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_363 : BoxMarginAt BoxTrial.VBox363.target (9/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox363.whole_ok BoxTrial.VBox363.node_checks (by decide +kernel)
theorem marginK_363 : BoxMarginAt BoxTrial.VBox363.target (floorOfK 4000 363 BoxTrial.VBox363.target) :=
  boxMarginAt_mono marginAt_363 (by decide +kernel)
open private BoxTrial.VBox366.whole_ok BoxTrial.VBox366.node_checks BoxTrial.VBox366.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox366
/-- archive line 366: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_366 : BoxMarginAt BoxTrial.VBox366.target (21/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox366.whole_ok BoxTrial.VBox366.node_checks (by decide +kernel)
theorem marginK_366 : BoxMarginAt BoxTrial.VBox366.target (floorOfK 4000 366 BoxTrial.VBox366.target) :=
  boxMarginAt_mono marginAt_366 (by decide +kernel)
open private BoxTrial.VBox367.whole_ok BoxTrial.VBox367.node_checks BoxTrial.VBox367.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox367
/-- archive line 367: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_367 : BoxMarginAt BoxTrial.VBox367.target (1/25 : ℚ) :=
  valueMarginAt BoxTrial.VBox367.whole_ok BoxTrial.VBox367.node_checks (by decide +kernel)
theorem marginK_367 : BoxMarginAt BoxTrial.VBox367.target (floorOfK 4000 367 BoxTrial.VBox367.target) :=
  boxMarginAt_mono marginAt_367 (by decide +kernel)
open private BoxTrial.VBox373.whole_ok BoxTrial.VBox373.node_checks BoxTrial.VBox373.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox373
/-- archive line 373: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_373 : BoxMarginAt BoxTrial.VBox373.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox373.whole_ok BoxTrial.VBox373.node_checks (by decide +kernel)
theorem marginK_373 : BoxMarginAt BoxTrial.VBox373.target (floorOfK 4000 373 BoxTrial.VBox373.target) :=
  boxMarginAt_mono marginAt_373 (by decide +kernel)
open private BoxTrial.VBox374.whole_ok BoxTrial.VBox374.node_checks BoxTrial.VBox374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox374
/-- archive line 374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_374 : BoxMarginAt BoxTrial.VBox374.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox374.whole_ok BoxTrial.VBox374.node_checks (by decide +kernel)
theorem marginK_374 : BoxMarginAt BoxTrial.VBox374.target (floorOfK 4000 374 BoxTrial.VBox374.target) :=
  boxMarginAt_mono marginAt_374 (by decide +kernel)
open private BoxTrial.VBox376.whole_ok BoxTrial.VBox376.node_checks BoxTrial.VBox376.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox376
/-- archive line 376: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_376 : BoxMarginAt BoxTrial.VBox376.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox376.whole_ok BoxTrial.VBox376.node_checks (by decide +kernel)
theorem marginK_376 : BoxMarginAt BoxTrial.VBox376.target (floorOfK 4000 376 BoxTrial.VBox376.target) :=
  boxMarginAt_mono marginAt_376 (by decide +kernel)
open private BoxTrial.VBox377.whole_ok BoxTrial.VBox377.node_checks BoxTrial.VBox377.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox377
/-- archive line 377: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_377 : BoxMarginAt BoxTrial.VBox377.target (9/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox377.whole_ok BoxTrial.VBox377.node_checks (by decide +kernel)
theorem marginK_377 : BoxMarginAt BoxTrial.VBox377.target (floorOfK 4000 377 BoxTrial.VBox377.target) :=
  boxMarginAt_mono marginAt_377 (by decide +kernel)
open private BoxTrial.VBox380.whole_ok BoxTrial.VBox380.node_checks BoxTrial.VBox380.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox380
/-- archive line 380: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_380 : BoxMarginAt BoxTrial.VBox380.target (9/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox380.whole_ok BoxTrial.VBox380.node_checks (by decide +kernel)
theorem marginK_380 : BoxMarginAt BoxTrial.VBox380.target (floorOfK 4000 380 BoxTrial.VBox380.target) :=
  boxMarginAt_mono marginAt_380 (by decide +kernel)
open private BoxTrial.VBox382.whole_ok BoxTrial.VBox382.node_checks BoxTrial.VBox382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox382
/-- archive line 382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_382 : BoxMarginAt BoxTrial.VBox382.target (53/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox382.whole_ok BoxTrial.VBox382.node_checks (by decide +kernel)
theorem marginK_382 : BoxMarginAt BoxTrial.VBox382.target (floorOfK 4000 382 BoxTrial.VBox382.target) :=
  boxMarginAt_mono marginAt_382 (by decide +kernel)
open private BoxTrial.VBox383.whole_ok BoxTrial.VBox383.node_checks BoxTrial.VBox383.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox383
/-- archive line 383: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_383 : BoxMarginAt BoxTrial.VBox383.target (23/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox383.whole_ok BoxTrial.VBox383.node_checks (by decide +kernel)
theorem marginK_383 : BoxMarginAt BoxTrial.VBox383.target (floorOfK 4000 383 BoxTrial.VBox383.target) :=
  boxMarginAt_mono marginAt_383 (by decide +kernel)
open private BoxTrial.VBox385.whole_ok BoxTrial.VBox385.node_checks BoxTrial.VBox385.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox385
/-- archive line 385: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_385 : BoxMarginAt BoxTrial.VBox385.target (31/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox385.whole_ok BoxTrial.VBox385.node_checks (by decide +kernel)
theorem marginK_385 : BoxMarginAt BoxTrial.VBox385.target (floorOfK 4000 385 BoxTrial.VBox385.target) :=
  boxMarginAt_mono marginAt_385 (by decide +kernel)
open private BoxTrial.VBox387.whole_ok BoxTrial.VBox387.node_checks BoxTrial.VBox387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox387
/-- archive line 387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_387 : BoxMarginAt BoxTrial.VBox387.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox387.whole_ok BoxTrial.VBox387.node_checks (by decide +kernel)
theorem marginK_387 : BoxMarginAt BoxTrial.VBox387.target (floorOfK 4000 387 BoxTrial.VBox387.target) :=
  boxMarginAt_mono marginAt_387 (by decide +kernel)
open private BoxTrial.VBox388.whole_ok BoxTrial.VBox388.node_checks BoxTrial.VBox388.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox388
/-- archive line 388: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_388 : BoxMarginAt BoxTrial.VBox388.target (11/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox388.whole_ok BoxTrial.VBox388.node_checks (by decide +kernel)
theorem marginK_388 : BoxMarginAt BoxTrial.VBox388.target (floorOfK 4000 388 BoxTrial.VBox388.target) :=
  boxMarginAt_mono marginAt_388 (by decide +kernel)
open private BoxTrial.VBox392.whole_ok BoxTrial.VBox392.node_checks BoxTrial.VBox392.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox392
/-- archive line 392: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_392 : BoxMarginAt BoxTrial.VBox392.target (49/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox392.whole_ok BoxTrial.VBox392.node_checks (by decide +kernel)
theorem marginK_392 : BoxMarginAt BoxTrial.VBox392.target (floorOfK 4000 392 BoxTrial.VBox392.target) :=
  boxMarginAt_mono marginAt_392 (by decide +kernel)
open private BoxTrial.VBox395.whole_ok BoxTrial.VBox395.node_checks BoxTrial.VBox395.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox395
/-- archive line 395: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_395 : BoxMarginAt BoxTrial.VBox395.target (7/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox395.whole_ok BoxTrial.VBox395.node_checks (by decide +kernel)
theorem marginK_395 : BoxMarginAt BoxTrial.VBox395.target (floorOfK 4000 395 BoxTrial.VBox395.target) :=
  boxMarginAt_mono marginAt_395 (by decide +kernel)
open private BoxTrial.VBox397.whole_ok BoxTrial.VBox397.node_checks BoxTrial.VBox397.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox397
/-- archive line 397: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_397 : BoxMarginAt BoxTrial.VBox397.target (23/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox397.whole_ok BoxTrial.VBox397.node_checks (by decide +kernel)
theorem marginK_397 : BoxMarginAt BoxTrial.VBox397.target (floorOfK 4000 397 BoxTrial.VBox397.target) :=
  boxMarginAt_mono marginAt_397 (by decide +kernel)
open private BoxTrial.VBox399.whole_ok BoxTrial.VBox399.node_checks BoxTrial.VBox399.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox399
/-- archive line 399: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_399 : BoxMarginAt BoxTrial.VBox399.target (27/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox399.whole_ok BoxTrial.VBox399.node_checks (by decide +kernel)
theorem marginK_399 : BoxMarginAt BoxTrial.VBox399.target (floorOfK 4000 399 BoxTrial.VBox399.target) :=
  boxMarginAt_mono marginAt_399 (by decide +kernel)
open private BoxTrial.VBox400.whole_ok BoxTrial.VBox400.node_checks BoxTrial.VBox400.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox400
/-- archive line 400: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_400 : BoxMarginAt BoxTrial.VBox400.target (53/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox400.whole_ok BoxTrial.VBox400.node_checks (by decide +kernel)
theorem marginK_400 : BoxMarginAt BoxTrial.VBox400.target (floorOfK 4000 400 BoxTrial.VBox400.target) :=
  boxMarginAt_mono marginAt_400 (by decide +kernel)
open private BoxTrial.VBox404.whole_ok BoxTrial.VBox404.node_checks BoxTrial.VBox404.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox404
/-- archive line 404: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_404 : BoxMarginAt BoxTrial.VBox404.target (11/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox404.whole_ok BoxTrial.VBox404.node_checks (by decide +kernel)
theorem marginK_404 : BoxMarginAt BoxTrial.VBox404.target (floorOfK 4000 404 BoxTrial.VBox404.target) :=
  boxMarginAt_mono marginAt_404 (by decide +kernel)
open private BoxTrial.VBox405.whole_ok BoxTrial.VBox405.node_checks BoxTrial.VBox405.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox405
/-- archive line 405: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_405 : BoxMarginAt BoxTrial.VBox405.target (51/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox405.whole_ok BoxTrial.VBox405.node_checks (by decide +kernel)
theorem marginK_405 : BoxMarginAt BoxTrial.VBox405.target (floorOfK 4000 405 BoxTrial.VBox405.target) :=
  boxMarginAt_mono marginAt_405 (by decide +kernel)
open private BoxTrial.VBox407.whole_ok BoxTrial.VBox407.node_checks BoxTrial.VBox407.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox407
/-- archive line 407: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_407 : BoxMarginAt BoxTrial.VBox407.target (7/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox407.whole_ok BoxTrial.VBox407.node_checks (by decide +kernel)
theorem marginK_407 : BoxMarginAt BoxTrial.VBox407.target (floorOfK 4000 407 BoxTrial.VBox407.target) :=
  boxMarginAt_mono marginAt_407 (by decide +kernel)
open private BoxTrial.VBox408.whole_ok BoxTrial.VBox408.node_checks BoxTrial.VBox408.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox408
/-- archive line 408: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_408 : BoxMarginAt BoxTrial.VBox408.target (11/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox408.whole_ok BoxTrial.VBox408.node_checks (by decide +kernel)
theorem marginK_408 : BoxMarginAt BoxTrial.VBox408.target (floorOfK 4000 408 BoxTrial.VBox408.target) :=
  boxMarginAt_mono marginAt_408 (by decide +kernel)
open private BoxTrial.VBox411.whole_ok BoxTrial.VBox411.node_checks BoxTrial.VBox411.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox411
/-- archive line 411: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_411 : BoxMarginAt BoxTrial.VBox411.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox411.whole_ok BoxTrial.VBox411.node_checks (by decide +kernel)
theorem marginK_411 : BoxMarginAt BoxTrial.VBox411.target (floorOfK 4000 411 BoxTrial.VBox411.target) :=
  boxMarginAt_mono marginAt_411 (by decide +kernel)
open private BoxTrial.VBox412.whole_ok BoxTrial.VBox412.node_checks BoxTrial.VBox412.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox412
/-- archive line 412: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_412 : BoxMarginAt BoxTrial.VBox412.target (9/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox412.whole_ok BoxTrial.VBox412.node_checks (by decide +kernel)
theorem marginK_412 : BoxMarginAt BoxTrial.VBox412.target (floorOfK 4000 412 BoxTrial.VBox412.target) :=
  boxMarginAt_mono marginAt_412 (by decide +kernel)
open private BoxTrial.VBox414.whole_ok BoxTrial.VBox414.node_checks BoxTrial.VBox414.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox414
/-- archive line 414: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_414 : BoxMarginAt BoxTrial.VBox414.target (53/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox414.whole_ok BoxTrial.VBox414.node_checks (by decide +kernel)
theorem marginK_414 : BoxMarginAt BoxTrial.VBox414.target (floorOfK 4000 414 BoxTrial.VBox414.target) :=
  boxMarginAt_mono marginAt_414 (by decide +kernel)
open private BoxTrial.VBox415.whole_ok BoxTrial.VBox415.node_checks BoxTrial.VBox415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox415
/-- archive line 415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_415 : BoxMarginAt BoxTrial.VBox415.target (51/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox415.whole_ok BoxTrial.VBox415.node_checks (by decide +kernel)
theorem marginK_415 : BoxMarginAt BoxTrial.VBox415.target (floorOfK 4000 415 BoxTrial.VBox415.target) :=
  boxMarginAt_mono marginAt_415 (by decide +kernel)
end BoxTrial.VAt_c001
