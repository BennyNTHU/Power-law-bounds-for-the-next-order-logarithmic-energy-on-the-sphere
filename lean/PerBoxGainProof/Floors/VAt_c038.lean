import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5294
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5303
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5305
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5306
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5309
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5311
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5312
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5315
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5316
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5318
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5319
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5322
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5324
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5325
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5329
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5330
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5332
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5333
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5336
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5337
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5339
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5340
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5346
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5347
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5349
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5350
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5354
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5355
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5357
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5358
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5361
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5362
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5364
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5365
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5369
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5371
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5372
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5374
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5376
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5377
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5381
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5382
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5384
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5388
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5389
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5391
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5397
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5398
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5400
import PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5401
namespace BoxTrial.VAt_c038
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox5294.whole_ok BoxTrial.VBox5294.node_checks BoxTrial.VBox5294.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5294
/-- archive line 5294: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5294 : BoxMarginAt BoxTrial.VBox5294.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox5294.whole_ok BoxTrial.VBox5294.node_checks (by decide +kernel)
theorem marginK_5294 : BoxMarginAt BoxTrial.VBox5294.target (floorOfK 4000 5294 BoxTrial.VBox5294.target) :=
  boxMarginAt_mono marginAt_5294 (by decide +kernel)
open private BoxTrial.VBox5303.whole_ok BoxTrial.VBox5303.node_checks BoxTrial.VBox5303.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5303
/-- archive line 5303: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5303 : BoxMarginAt BoxTrial.VBox5303.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5303.whole_ok BoxTrial.VBox5303.node_checks (by decide +kernel)
theorem marginK_5303 : BoxMarginAt BoxTrial.VBox5303.target (floorOfK 4000 5303 BoxTrial.VBox5303.target) :=
  boxMarginAt_mono marginAt_5303 (by decide +kernel)
open private BoxTrial.VBox5305.whole_ok BoxTrial.VBox5305.node_checks BoxTrial.VBox5305.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5305
/-- archive line 5305: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5305 : BoxMarginAt BoxTrial.VBox5305.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5305.whole_ok BoxTrial.VBox5305.node_checks (by decide +kernel)
theorem marginK_5305 : BoxMarginAt BoxTrial.VBox5305.target (floorOfK 4000 5305 BoxTrial.VBox5305.target) :=
  boxMarginAt_mono marginAt_5305 (by decide +kernel)
open private BoxTrial.VBox5306.whole_ok BoxTrial.VBox5306.node_checks BoxTrial.VBox5306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5306
/-- archive line 5306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5306 : BoxMarginAt BoxTrial.VBox5306.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5306.whole_ok BoxTrial.VBox5306.node_checks (by decide +kernel)
theorem marginK_5306 : BoxMarginAt BoxTrial.VBox5306.target (floorOfK 4000 5306 BoxTrial.VBox5306.target) :=
  boxMarginAt_mono marginAt_5306 (by decide +kernel)
open private BoxTrial.VBox5309.whole_ok BoxTrial.VBox5309.node_checks BoxTrial.VBox5309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5309
/-- archive line 5309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5309 : BoxMarginAt BoxTrial.VBox5309.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5309.whole_ok BoxTrial.VBox5309.node_checks (by decide +kernel)
theorem marginK_5309 : BoxMarginAt BoxTrial.VBox5309.target (floorOfK 4000 5309 BoxTrial.VBox5309.target) :=
  boxMarginAt_mono marginAt_5309 (by decide +kernel)
open private BoxTrial.VBox5311.whole_ok BoxTrial.VBox5311.node_checks BoxTrial.VBox5311.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5311
/-- archive line 5311: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5311 : BoxMarginAt BoxTrial.VBox5311.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5311.whole_ok BoxTrial.VBox5311.node_checks (by decide +kernel)
theorem marginK_5311 : BoxMarginAt BoxTrial.VBox5311.target (floorOfK 4000 5311 BoxTrial.VBox5311.target) :=
  boxMarginAt_mono marginAt_5311 (by decide +kernel)
open private BoxTrial.VBox5312.whole_ok BoxTrial.VBox5312.node_checks BoxTrial.VBox5312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5312
/-- archive line 5312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5312 : BoxMarginAt BoxTrial.VBox5312.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5312.whole_ok BoxTrial.VBox5312.node_checks (by decide +kernel)
theorem marginK_5312 : BoxMarginAt BoxTrial.VBox5312.target (floorOfK 4000 5312 BoxTrial.VBox5312.target) :=
  boxMarginAt_mono marginAt_5312 (by decide +kernel)
open private BoxTrial.VBox5315.whole_ok BoxTrial.VBox5315.node_checks BoxTrial.VBox5315.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5315
/-- archive line 5315: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5315 : BoxMarginAt BoxTrial.VBox5315.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5315.whole_ok BoxTrial.VBox5315.node_checks (by decide +kernel)
theorem marginK_5315 : BoxMarginAt BoxTrial.VBox5315.target (floorOfK 4000 5315 BoxTrial.VBox5315.target) :=
  boxMarginAt_mono marginAt_5315 (by decide +kernel)
open private BoxTrial.VBox5316.whole_ok BoxTrial.VBox5316.node_checks BoxTrial.VBox5316.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5316
/-- archive line 5316: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5316 : BoxMarginAt BoxTrial.VBox5316.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5316.whole_ok BoxTrial.VBox5316.node_checks (by decide +kernel)
theorem marginK_5316 : BoxMarginAt BoxTrial.VBox5316.target (floorOfK 4000 5316 BoxTrial.VBox5316.target) :=
  boxMarginAt_mono marginAt_5316 (by decide +kernel)
open private BoxTrial.VBox5318.whole_ok BoxTrial.VBox5318.node_checks BoxTrial.VBox5318.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5318
/-- archive line 5318: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5318 : BoxMarginAt BoxTrial.VBox5318.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5318.whole_ok BoxTrial.VBox5318.node_checks (by decide +kernel)
theorem marginK_5318 : BoxMarginAt BoxTrial.VBox5318.target (floorOfK 4000 5318 BoxTrial.VBox5318.target) :=
  boxMarginAt_mono marginAt_5318 (by decide +kernel)
open private BoxTrial.VBox5319.whole_ok BoxTrial.VBox5319.node_checks BoxTrial.VBox5319.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5319
/-- archive line 5319: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5319 : BoxMarginAt BoxTrial.VBox5319.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5319.whole_ok BoxTrial.VBox5319.node_checks (by decide +kernel)
theorem marginK_5319 : BoxMarginAt BoxTrial.VBox5319.target (floorOfK 4000 5319 BoxTrial.VBox5319.target) :=
  boxMarginAt_mono marginAt_5319 (by decide +kernel)
open private BoxTrial.VBox5322.whole_ok BoxTrial.VBox5322.node_checks BoxTrial.VBox5322.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5322
/-- archive line 5322: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5322 : BoxMarginAt BoxTrial.VBox5322.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5322.whole_ok BoxTrial.VBox5322.node_checks (by decide +kernel)
theorem marginK_5322 : BoxMarginAt BoxTrial.VBox5322.target (floorOfK 4000 5322 BoxTrial.VBox5322.target) :=
  boxMarginAt_mono marginAt_5322 (by decide +kernel)
open private BoxTrial.VBox5324.whole_ok BoxTrial.VBox5324.node_checks BoxTrial.VBox5324.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5324
/-- archive line 5324: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5324 : BoxMarginAt BoxTrial.VBox5324.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox5324.whole_ok BoxTrial.VBox5324.node_checks (by decide +kernel)
theorem marginK_5324 : BoxMarginAt BoxTrial.VBox5324.target (floorOfK 4000 5324 BoxTrial.VBox5324.target) :=
  boxMarginAt_mono marginAt_5324 (by decide +kernel)
open private BoxTrial.VBox5325.whole_ok BoxTrial.VBox5325.node_checks BoxTrial.VBox5325.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5325
/-- archive line 5325: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5325 : BoxMarginAt BoxTrial.VBox5325.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox5325.whole_ok BoxTrial.VBox5325.node_checks (by decide +kernel)
theorem marginK_5325 : BoxMarginAt BoxTrial.VBox5325.target (floorOfK 4000 5325 BoxTrial.VBox5325.target) :=
  boxMarginAt_mono marginAt_5325 (by decide +kernel)
open private BoxTrial.VBox5329.whole_ok BoxTrial.VBox5329.node_checks BoxTrial.VBox5329.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5329
/-- archive line 5329: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5329 : BoxMarginAt BoxTrial.VBox5329.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5329.whole_ok BoxTrial.VBox5329.node_checks (by decide +kernel)
theorem marginK_5329 : BoxMarginAt BoxTrial.VBox5329.target (floorOfK 4000 5329 BoxTrial.VBox5329.target) :=
  boxMarginAt_mono marginAt_5329 (by decide +kernel)
open private BoxTrial.VBox5330.whole_ok BoxTrial.VBox5330.node_checks BoxTrial.VBox5330.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5330
/-- archive line 5330: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5330 : BoxMarginAt BoxTrial.VBox5330.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5330.whole_ok BoxTrial.VBox5330.node_checks (by decide +kernel)
theorem marginK_5330 : BoxMarginAt BoxTrial.VBox5330.target (floorOfK 4000 5330 BoxTrial.VBox5330.target) :=
  boxMarginAt_mono marginAt_5330 (by decide +kernel)
open private BoxTrial.VBox5332.whole_ok BoxTrial.VBox5332.node_checks BoxTrial.VBox5332.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5332
/-- archive line 5332: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5332 : BoxMarginAt BoxTrial.VBox5332.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5332.whole_ok BoxTrial.VBox5332.node_checks (by decide +kernel)
theorem marginK_5332 : BoxMarginAt BoxTrial.VBox5332.target (floorOfK 4000 5332 BoxTrial.VBox5332.target) :=
  boxMarginAt_mono marginAt_5332 (by decide +kernel)
open private BoxTrial.VBox5333.whole_ok BoxTrial.VBox5333.node_checks BoxTrial.VBox5333.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5333
/-- archive line 5333: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5333 : BoxMarginAt BoxTrial.VBox5333.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5333.whole_ok BoxTrial.VBox5333.node_checks (by decide +kernel)
theorem marginK_5333 : BoxMarginAt BoxTrial.VBox5333.target (floorOfK 4000 5333 BoxTrial.VBox5333.target) :=
  boxMarginAt_mono marginAt_5333 (by decide +kernel)
open private BoxTrial.VBox5336.whole_ok BoxTrial.VBox5336.node_checks BoxTrial.VBox5336.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5336
/-- archive line 5336: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5336 : BoxMarginAt BoxTrial.VBox5336.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5336.whole_ok BoxTrial.VBox5336.node_checks (by decide +kernel)
theorem marginK_5336 : BoxMarginAt BoxTrial.VBox5336.target (floorOfK 4000 5336 BoxTrial.VBox5336.target) :=
  boxMarginAt_mono marginAt_5336 (by decide +kernel)
open private BoxTrial.VBox5337.whole_ok BoxTrial.VBox5337.node_checks BoxTrial.VBox5337.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5337
/-- archive line 5337: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5337 : BoxMarginAt BoxTrial.VBox5337.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5337.whole_ok BoxTrial.VBox5337.node_checks (by decide +kernel)
theorem marginK_5337 : BoxMarginAt BoxTrial.VBox5337.target (floorOfK 4000 5337 BoxTrial.VBox5337.target) :=
  boxMarginAt_mono marginAt_5337 (by decide +kernel)
open private BoxTrial.VBox5339.whole_ok BoxTrial.VBox5339.node_checks BoxTrial.VBox5339.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5339
/-- archive line 5339: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5339 : BoxMarginAt BoxTrial.VBox5339.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5339.whole_ok BoxTrial.VBox5339.node_checks (by decide +kernel)
theorem marginK_5339 : BoxMarginAt BoxTrial.VBox5339.target (floorOfK 4000 5339 BoxTrial.VBox5339.target) :=
  boxMarginAt_mono marginAt_5339 (by decide +kernel)
open private BoxTrial.VBox5340.whole_ok BoxTrial.VBox5340.node_checks BoxTrial.VBox5340.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5340
/-- archive line 5340: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5340 : BoxMarginAt BoxTrial.VBox5340.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5340.whole_ok BoxTrial.VBox5340.node_checks (by decide +kernel)
theorem marginK_5340 : BoxMarginAt BoxTrial.VBox5340.target (floorOfK 4000 5340 BoxTrial.VBox5340.target) :=
  boxMarginAt_mono marginAt_5340 (by decide +kernel)
open private BoxTrial.VBox5346.whole_ok BoxTrial.VBox5346.node_checks BoxTrial.VBox5346.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5346
/-- archive line 5346: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5346 : BoxMarginAt BoxTrial.VBox5346.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5346.whole_ok BoxTrial.VBox5346.node_checks (by decide +kernel)
theorem marginK_5346 : BoxMarginAt BoxTrial.VBox5346.target (floorOfK 4000 5346 BoxTrial.VBox5346.target) :=
  boxMarginAt_mono marginAt_5346 (by decide +kernel)
open private BoxTrial.VBox5347.whole_ok BoxTrial.VBox5347.node_checks BoxTrial.VBox5347.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5347
/-- archive line 5347: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5347 : BoxMarginAt BoxTrial.VBox5347.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5347.whole_ok BoxTrial.VBox5347.node_checks (by decide +kernel)
theorem marginK_5347 : BoxMarginAt BoxTrial.VBox5347.target (floorOfK 4000 5347 BoxTrial.VBox5347.target) :=
  boxMarginAt_mono marginAt_5347 (by decide +kernel)
open private BoxTrial.VBox5349.whole_ok BoxTrial.VBox5349.node_checks BoxTrial.VBox5349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5349
/-- archive line 5349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5349 : BoxMarginAt BoxTrial.VBox5349.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5349.whole_ok BoxTrial.VBox5349.node_checks (by decide +kernel)
theorem marginK_5349 : BoxMarginAt BoxTrial.VBox5349.target (floorOfK 4000 5349 BoxTrial.VBox5349.target) :=
  boxMarginAt_mono marginAt_5349 (by decide +kernel)
open private BoxTrial.VBox5350.whole_ok BoxTrial.VBox5350.node_checks BoxTrial.VBox5350.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5350
/-- archive line 5350: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5350 : BoxMarginAt BoxTrial.VBox5350.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5350.whole_ok BoxTrial.VBox5350.node_checks (by decide +kernel)
theorem marginK_5350 : BoxMarginAt BoxTrial.VBox5350.target (floorOfK 4000 5350 BoxTrial.VBox5350.target) :=
  boxMarginAt_mono marginAt_5350 (by decide +kernel)
open private BoxTrial.VBox5354.whole_ok BoxTrial.VBox5354.node_checks BoxTrial.VBox5354.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5354
/-- archive line 5354: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5354 : BoxMarginAt BoxTrial.VBox5354.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5354.whole_ok BoxTrial.VBox5354.node_checks (by decide +kernel)
theorem marginK_5354 : BoxMarginAt BoxTrial.VBox5354.target (floorOfK 4000 5354 BoxTrial.VBox5354.target) :=
  boxMarginAt_mono marginAt_5354 (by decide +kernel)
open private BoxTrial.VBox5355.whole_ok BoxTrial.VBox5355.node_checks BoxTrial.VBox5355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5355
/-- archive line 5355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5355 : BoxMarginAt BoxTrial.VBox5355.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5355.whole_ok BoxTrial.VBox5355.node_checks (by decide +kernel)
theorem marginK_5355 : BoxMarginAt BoxTrial.VBox5355.target (floorOfK 4000 5355 BoxTrial.VBox5355.target) :=
  boxMarginAt_mono marginAt_5355 (by decide +kernel)
open private BoxTrial.VBox5357.whole_ok BoxTrial.VBox5357.node_checks BoxTrial.VBox5357.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5357
/-- archive line 5357: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5357 : BoxMarginAt BoxTrial.VBox5357.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5357.whole_ok BoxTrial.VBox5357.node_checks (by decide +kernel)
theorem marginK_5357 : BoxMarginAt BoxTrial.VBox5357.target (floorOfK 4000 5357 BoxTrial.VBox5357.target) :=
  boxMarginAt_mono marginAt_5357 (by decide +kernel)
open private BoxTrial.VBox5358.whole_ok BoxTrial.VBox5358.node_checks BoxTrial.VBox5358.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5358
/-- archive line 5358: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5358 : BoxMarginAt BoxTrial.VBox5358.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5358.whole_ok BoxTrial.VBox5358.node_checks (by decide +kernel)
theorem marginK_5358 : BoxMarginAt BoxTrial.VBox5358.target (floorOfK 4000 5358 BoxTrial.VBox5358.target) :=
  boxMarginAt_mono marginAt_5358 (by decide +kernel)
open private BoxTrial.VBox5361.whole_ok BoxTrial.VBox5361.node_checks BoxTrial.VBox5361.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5361
/-- archive line 5361: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5361 : BoxMarginAt BoxTrial.VBox5361.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5361.whole_ok BoxTrial.VBox5361.node_checks (by decide +kernel)
theorem marginK_5361 : BoxMarginAt BoxTrial.VBox5361.target (floorOfK 4000 5361 BoxTrial.VBox5361.target) :=
  boxMarginAt_mono marginAt_5361 (by decide +kernel)
open private BoxTrial.VBox5362.whole_ok BoxTrial.VBox5362.node_checks BoxTrial.VBox5362.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5362
/-- archive line 5362: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5362 : BoxMarginAt BoxTrial.VBox5362.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5362.whole_ok BoxTrial.VBox5362.node_checks (by decide +kernel)
theorem marginK_5362 : BoxMarginAt BoxTrial.VBox5362.target (floorOfK 4000 5362 BoxTrial.VBox5362.target) :=
  boxMarginAt_mono marginAt_5362 (by decide +kernel)
open private BoxTrial.VBox5364.whole_ok BoxTrial.VBox5364.node_checks BoxTrial.VBox5364.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5364
/-- archive line 5364: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5364 : BoxMarginAt BoxTrial.VBox5364.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5364.whole_ok BoxTrial.VBox5364.node_checks (by decide +kernel)
theorem marginK_5364 : BoxMarginAt BoxTrial.VBox5364.target (floorOfK 4000 5364 BoxTrial.VBox5364.target) :=
  boxMarginAt_mono marginAt_5364 (by decide +kernel)
open private BoxTrial.VBox5365.whole_ok BoxTrial.VBox5365.node_checks BoxTrial.VBox5365.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5365
/-- archive line 5365: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5365 : BoxMarginAt BoxTrial.VBox5365.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5365.whole_ok BoxTrial.VBox5365.node_checks (by decide +kernel)
theorem marginK_5365 : BoxMarginAt BoxTrial.VBox5365.target (floorOfK 4000 5365 BoxTrial.VBox5365.target) :=
  boxMarginAt_mono marginAt_5365 (by decide +kernel)
open private BoxTrial.VBox5369.whole_ok BoxTrial.VBox5369.node_checks BoxTrial.VBox5369.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5369
/-- archive line 5369: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5369 : BoxMarginAt BoxTrial.VBox5369.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5369.whole_ok BoxTrial.VBox5369.node_checks (by decide +kernel)
theorem marginK_5369 : BoxMarginAt BoxTrial.VBox5369.target (floorOfK 4000 5369 BoxTrial.VBox5369.target) :=
  boxMarginAt_mono marginAt_5369 (by decide +kernel)
open private BoxTrial.VBox5371.whole_ok BoxTrial.VBox5371.node_checks BoxTrial.VBox5371.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5371
/-- archive line 5371: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5371 : BoxMarginAt BoxTrial.VBox5371.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5371.whole_ok BoxTrial.VBox5371.node_checks (by decide +kernel)
theorem marginK_5371 : BoxMarginAt BoxTrial.VBox5371.target (floorOfK 4000 5371 BoxTrial.VBox5371.target) :=
  boxMarginAt_mono marginAt_5371 (by decide +kernel)
open private BoxTrial.VBox5372.whole_ok BoxTrial.VBox5372.node_checks BoxTrial.VBox5372.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5372
/-- archive line 5372: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5372 : BoxMarginAt BoxTrial.VBox5372.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5372.whole_ok BoxTrial.VBox5372.node_checks (by decide +kernel)
theorem marginK_5372 : BoxMarginAt BoxTrial.VBox5372.target (floorOfK 4000 5372 BoxTrial.VBox5372.target) :=
  boxMarginAt_mono marginAt_5372 (by decide +kernel)
open private BoxTrial.VBox5374.whole_ok BoxTrial.VBox5374.node_checks BoxTrial.VBox5374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5374
/-- archive line 5374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5374 : BoxMarginAt BoxTrial.VBox5374.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5374.whole_ok BoxTrial.VBox5374.node_checks (by decide +kernel)
theorem marginK_5374 : BoxMarginAt BoxTrial.VBox5374.target (floorOfK 4000 5374 BoxTrial.VBox5374.target) :=
  boxMarginAt_mono marginAt_5374 (by decide +kernel)
open private BoxTrial.VBox5376.whole_ok BoxTrial.VBox5376.node_checks BoxTrial.VBox5376.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5376
/-- archive line 5376: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5376 : BoxMarginAt BoxTrial.VBox5376.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5376.whole_ok BoxTrial.VBox5376.node_checks (by decide +kernel)
theorem marginK_5376 : BoxMarginAt BoxTrial.VBox5376.target (floorOfK 4000 5376 BoxTrial.VBox5376.target) :=
  boxMarginAt_mono marginAt_5376 (by decide +kernel)
open private BoxTrial.VBox5377.whole_ok BoxTrial.VBox5377.node_checks BoxTrial.VBox5377.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5377
/-- archive line 5377: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5377 : BoxMarginAt BoxTrial.VBox5377.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5377.whole_ok BoxTrial.VBox5377.node_checks (by decide +kernel)
theorem marginK_5377 : BoxMarginAt BoxTrial.VBox5377.target (floorOfK 4000 5377 BoxTrial.VBox5377.target) :=
  boxMarginAt_mono marginAt_5377 (by decide +kernel)
open private BoxTrial.VBox5381.whole_ok BoxTrial.VBox5381.node_checks BoxTrial.VBox5381.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5381
/-- archive line 5381: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5381 : BoxMarginAt BoxTrial.VBox5381.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5381.whole_ok BoxTrial.VBox5381.node_checks (by decide +kernel)
theorem marginK_5381 : BoxMarginAt BoxTrial.VBox5381.target (floorOfK 4000 5381 BoxTrial.VBox5381.target) :=
  boxMarginAt_mono marginAt_5381 (by decide +kernel)
open private BoxTrial.VBox5382.whole_ok BoxTrial.VBox5382.node_checks BoxTrial.VBox5382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5382
/-- archive line 5382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5382 : BoxMarginAt BoxTrial.VBox5382.target (3/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox5382.whole_ok BoxTrial.VBox5382.node_checks (by decide +kernel)
theorem marginK_5382 : BoxMarginAt BoxTrial.VBox5382.target (floorOfK 4000 5382 BoxTrial.VBox5382.target) :=
  boxMarginAt_mono marginAt_5382 (by decide +kernel)
open private BoxTrial.VBox5384.whole_ok BoxTrial.VBox5384.node_checks BoxTrial.VBox5384.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5384
/-- archive line 5384: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5384 : BoxMarginAt BoxTrial.VBox5384.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox5384.whole_ok BoxTrial.VBox5384.node_checks (by decide +kernel)
theorem marginK_5384 : BoxMarginAt BoxTrial.VBox5384.target (floorOfK 4000 5384 BoxTrial.VBox5384.target) :=
  boxMarginAt_mono marginAt_5384 (by decide +kernel)
open private BoxTrial.VBox5388.whole_ok BoxTrial.VBox5388.node_checks BoxTrial.VBox5388.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5388
/-- archive line 5388: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5388 : BoxMarginAt BoxTrial.VBox5388.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5388.whole_ok BoxTrial.VBox5388.node_checks (by decide +kernel)
theorem marginK_5388 : BoxMarginAt BoxTrial.VBox5388.target (floorOfK 4000 5388 BoxTrial.VBox5388.target) :=
  boxMarginAt_mono marginAt_5388 (by decide +kernel)
open private BoxTrial.VBox5389.whole_ok BoxTrial.VBox5389.node_checks BoxTrial.VBox5389.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5389
/-- archive line 5389: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5389 : BoxMarginAt BoxTrial.VBox5389.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5389.whole_ok BoxTrial.VBox5389.node_checks (by decide +kernel)
theorem marginK_5389 : BoxMarginAt BoxTrial.VBox5389.target (floorOfK 4000 5389 BoxTrial.VBox5389.target) :=
  boxMarginAt_mono marginAt_5389 (by decide +kernel)
open private BoxTrial.VBox5391.whole_ok BoxTrial.VBox5391.node_checks BoxTrial.VBox5391.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5391
/-- archive line 5391: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5391 : BoxMarginAt BoxTrial.VBox5391.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox5391.whole_ok BoxTrial.VBox5391.node_checks (by decide +kernel)
theorem marginK_5391 : BoxMarginAt BoxTrial.VBox5391.target (floorOfK 4000 5391 BoxTrial.VBox5391.target) :=
  boxMarginAt_mono marginAt_5391 (by decide +kernel)
open private BoxTrial.VBox5397.whole_ok BoxTrial.VBox5397.node_checks BoxTrial.VBox5397.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5397
/-- archive line 5397: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5397 : BoxMarginAt BoxTrial.VBox5397.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5397.whole_ok BoxTrial.VBox5397.node_checks (by decide +kernel)
theorem marginK_5397 : BoxMarginAt BoxTrial.VBox5397.target (floorOfK 4000 5397 BoxTrial.VBox5397.target) :=
  boxMarginAt_mono marginAt_5397 (by decide +kernel)
open private BoxTrial.VBox5398.whole_ok BoxTrial.VBox5398.node_checks BoxTrial.VBox5398.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5398
/-- archive line 5398: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5398 : BoxMarginAt BoxTrial.VBox5398.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5398.whole_ok BoxTrial.VBox5398.node_checks (by decide +kernel)
theorem marginK_5398 : BoxMarginAt BoxTrial.VBox5398.target (floorOfK 4000 5398 BoxTrial.VBox5398.target) :=
  boxMarginAt_mono marginAt_5398 (by decide +kernel)
open private BoxTrial.VBox5400.whole_ok BoxTrial.VBox5400.node_checks BoxTrial.VBox5400.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5400
/-- archive line 5400: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5400 : BoxMarginAt BoxTrial.VBox5400.target (97/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5400.whole_ok BoxTrial.VBox5400.node_checks (by decide +kernel)
theorem marginK_5400 : BoxMarginAt BoxTrial.VBox5400.target (floorOfK 4000 5400 BoxTrial.VBox5400.target) :=
  boxMarginAt_mono marginAt_5400 (by decide +kernel)
open private BoxTrial.VBox5401.whole_ok BoxTrial.VBox5401.node_checks BoxTrial.VBox5401.lower from PerBoxGainProof.Enclosures.ValueBoxes.R05.VBox5401
/-- archive line 5401: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_5401 : BoxMarginAt BoxTrial.VBox5401.target (99/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox5401.whole_ok BoxTrial.VBox5401.node_checks (by decide +kernel)
theorem marginK_5401 : BoxMarginAt BoxTrial.VBox5401.target (floorOfK 4000 5401 BoxTrial.VBox5401.target) :=
  boxMarginAt_mono marginAt_5401 (by decide +kernel)
end BoxTrial.VAt_c038
