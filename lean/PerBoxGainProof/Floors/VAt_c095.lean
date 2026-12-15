import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14278
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14279
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14285
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14286
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14288
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14289
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14292
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14293
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14296
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14297
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14299
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14300
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14306
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14307
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14309
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14311
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14312
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14316
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14317
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14319
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14320
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14323
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14324
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14326
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14327
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14332
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14333
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14335
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14336
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14339
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14340
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14342
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14343
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14347
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14348
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14350
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14352
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14353
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14356
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14357
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14359
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14361
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14362
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14367
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14369
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14370
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14372
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14374
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14375
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14379
namespace BoxTrial.VAt_c095
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox14278.whole_ok BoxTrial.VBox14278.node_checks BoxTrial.VBox14278.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14278
/-- archive line 14278: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14278 : BoxMarginAt BoxTrial.VBox14278.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14278.whole_ok BoxTrial.VBox14278.node_checks (by decide +kernel)
theorem marginK_14278 : BoxMarginAt BoxTrial.VBox14278.target (floorOfK 4000 14278 BoxTrial.VBox14278.target) :=
  boxMarginAt_mono marginAt_14278 (by decide +kernel)
open private BoxTrial.VBox14279.whole_ok BoxTrial.VBox14279.node_checks BoxTrial.VBox14279.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14279
/-- archive line 14279: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14279 : BoxMarginAt BoxTrial.VBox14279.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14279.whole_ok BoxTrial.VBox14279.node_checks (by decide +kernel)
theorem marginK_14279 : BoxMarginAt BoxTrial.VBox14279.target (floorOfK 4000 14279 BoxTrial.VBox14279.target) :=
  boxMarginAt_mono marginAt_14279 (by decide +kernel)
open private BoxTrial.VBox14285.whole_ok BoxTrial.VBox14285.node_checks BoxTrial.VBox14285.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14285
/-- archive line 14285: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14285 : BoxMarginAt BoxTrial.VBox14285.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14285.whole_ok BoxTrial.VBox14285.node_checks (by decide +kernel)
theorem marginK_14285 : BoxMarginAt BoxTrial.VBox14285.target (floorOfK 4000 14285 BoxTrial.VBox14285.target) :=
  boxMarginAt_mono marginAt_14285 (by decide +kernel)
open private BoxTrial.VBox14286.whole_ok BoxTrial.VBox14286.node_checks BoxTrial.VBox14286.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14286
/-- archive line 14286: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14286 : BoxMarginAt BoxTrial.VBox14286.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14286.whole_ok BoxTrial.VBox14286.node_checks (by decide +kernel)
theorem marginK_14286 : BoxMarginAt BoxTrial.VBox14286.target (floorOfK 4000 14286 BoxTrial.VBox14286.target) :=
  boxMarginAt_mono marginAt_14286 (by decide +kernel)
open private BoxTrial.VBox14288.whole_ok BoxTrial.VBox14288.node_checks BoxTrial.VBox14288.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14288
/-- archive line 14288: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14288 : BoxMarginAt BoxTrial.VBox14288.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14288.whole_ok BoxTrial.VBox14288.node_checks (by decide +kernel)
theorem marginK_14288 : BoxMarginAt BoxTrial.VBox14288.target (floorOfK 4000 14288 BoxTrial.VBox14288.target) :=
  boxMarginAt_mono marginAt_14288 (by decide +kernel)
open private BoxTrial.VBox14289.whole_ok BoxTrial.VBox14289.node_checks BoxTrial.VBox14289.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14289
/-- archive line 14289: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14289 : BoxMarginAt BoxTrial.VBox14289.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14289.whole_ok BoxTrial.VBox14289.node_checks (by decide +kernel)
theorem marginK_14289 : BoxMarginAt BoxTrial.VBox14289.target (floorOfK 4000 14289 BoxTrial.VBox14289.target) :=
  boxMarginAt_mono marginAt_14289 (by decide +kernel)
open private BoxTrial.VBox14292.whole_ok BoxTrial.VBox14292.node_checks BoxTrial.VBox14292.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14292
/-- archive line 14292: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14292 : BoxMarginAt BoxTrial.VBox14292.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14292.whole_ok BoxTrial.VBox14292.node_checks (by decide +kernel)
theorem marginK_14292 : BoxMarginAt BoxTrial.VBox14292.target (floorOfK 4000 14292 BoxTrial.VBox14292.target) :=
  boxMarginAt_mono marginAt_14292 (by decide +kernel)
open private BoxTrial.VBox14293.whole_ok BoxTrial.VBox14293.node_checks BoxTrial.VBox14293.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14293
/-- archive line 14293: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14293 : BoxMarginAt BoxTrial.VBox14293.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14293.whole_ok BoxTrial.VBox14293.node_checks (by decide +kernel)
theorem marginK_14293 : BoxMarginAt BoxTrial.VBox14293.target (floorOfK 4000 14293 BoxTrial.VBox14293.target) :=
  boxMarginAt_mono marginAt_14293 (by decide +kernel)
open private BoxTrial.VBox14296.whole_ok BoxTrial.VBox14296.node_checks BoxTrial.VBox14296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14296
/-- archive line 14296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14296 : BoxMarginAt BoxTrial.VBox14296.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14296.whole_ok BoxTrial.VBox14296.node_checks (by decide +kernel)
theorem marginK_14296 : BoxMarginAt BoxTrial.VBox14296.target (floorOfK 4000 14296 BoxTrial.VBox14296.target) :=
  boxMarginAt_mono marginAt_14296 (by decide +kernel)
open private BoxTrial.VBox14297.whole_ok BoxTrial.VBox14297.node_checks BoxTrial.VBox14297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14297
/-- archive line 14297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14297 : BoxMarginAt BoxTrial.VBox14297.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14297.whole_ok BoxTrial.VBox14297.node_checks (by decide +kernel)
theorem marginK_14297 : BoxMarginAt BoxTrial.VBox14297.target (floorOfK 4000 14297 BoxTrial.VBox14297.target) :=
  boxMarginAt_mono marginAt_14297 (by decide +kernel)
open private BoxTrial.VBox14299.whole_ok BoxTrial.VBox14299.node_checks BoxTrial.VBox14299.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14299
/-- archive line 14299: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14299 : BoxMarginAt BoxTrial.VBox14299.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14299.whole_ok BoxTrial.VBox14299.node_checks (by decide +kernel)
theorem marginK_14299 : BoxMarginAt BoxTrial.VBox14299.target (floorOfK 4000 14299 BoxTrial.VBox14299.target) :=
  boxMarginAt_mono marginAt_14299 (by decide +kernel)
open private BoxTrial.VBox14300.whole_ok BoxTrial.VBox14300.node_checks BoxTrial.VBox14300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14300
/-- archive line 14300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14300 : BoxMarginAt BoxTrial.VBox14300.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14300.whole_ok BoxTrial.VBox14300.node_checks (by decide +kernel)
theorem marginK_14300 : BoxMarginAt BoxTrial.VBox14300.target (floorOfK 4000 14300 BoxTrial.VBox14300.target) :=
  boxMarginAt_mono marginAt_14300 (by decide +kernel)
open private BoxTrial.VBox14306.whole_ok BoxTrial.VBox14306.node_checks BoxTrial.VBox14306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14306
/-- archive line 14306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14306 : BoxMarginAt BoxTrial.VBox14306.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14306.whole_ok BoxTrial.VBox14306.node_checks (by decide +kernel)
theorem marginK_14306 : BoxMarginAt BoxTrial.VBox14306.target (floorOfK 4000 14306 BoxTrial.VBox14306.target) :=
  boxMarginAt_mono marginAt_14306 (by decide +kernel)
open private BoxTrial.VBox14307.whole_ok BoxTrial.VBox14307.node_checks BoxTrial.VBox14307.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14307
/-- archive line 14307: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14307 : BoxMarginAt BoxTrial.VBox14307.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14307.whole_ok BoxTrial.VBox14307.node_checks (by decide +kernel)
theorem marginK_14307 : BoxMarginAt BoxTrial.VBox14307.target (floorOfK 4000 14307 BoxTrial.VBox14307.target) :=
  boxMarginAt_mono marginAt_14307 (by decide +kernel)
open private BoxTrial.VBox14309.whole_ok BoxTrial.VBox14309.node_checks BoxTrial.VBox14309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14309
/-- archive line 14309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14309 : BoxMarginAt BoxTrial.VBox14309.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14309.whole_ok BoxTrial.VBox14309.node_checks (by decide +kernel)
theorem marginK_14309 : BoxMarginAt BoxTrial.VBox14309.target (floorOfK 4000 14309 BoxTrial.VBox14309.target) :=
  boxMarginAt_mono marginAt_14309 (by decide +kernel)
open private BoxTrial.VBox14311.whole_ok BoxTrial.VBox14311.node_checks BoxTrial.VBox14311.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14311
/-- archive line 14311: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14311 : BoxMarginAt BoxTrial.VBox14311.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14311.whole_ok BoxTrial.VBox14311.node_checks (by decide +kernel)
theorem marginK_14311 : BoxMarginAt BoxTrial.VBox14311.target (floorOfK 4000 14311 BoxTrial.VBox14311.target) :=
  boxMarginAt_mono marginAt_14311 (by decide +kernel)
open private BoxTrial.VBox14312.whole_ok BoxTrial.VBox14312.node_checks BoxTrial.VBox14312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14312
/-- archive line 14312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14312 : BoxMarginAt BoxTrial.VBox14312.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14312.whole_ok BoxTrial.VBox14312.node_checks (by decide +kernel)
theorem marginK_14312 : BoxMarginAt BoxTrial.VBox14312.target (floorOfK 4000 14312 BoxTrial.VBox14312.target) :=
  boxMarginAt_mono marginAt_14312 (by decide +kernel)
open private BoxTrial.VBox14316.whole_ok BoxTrial.VBox14316.node_checks BoxTrial.VBox14316.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14316
/-- archive line 14316: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14316 : BoxMarginAt BoxTrial.VBox14316.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14316.whole_ok BoxTrial.VBox14316.node_checks (by decide +kernel)
theorem marginK_14316 : BoxMarginAt BoxTrial.VBox14316.target (floorOfK 4000 14316 BoxTrial.VBox14316.target) :=
  boxMarginAt_mono marginAt_14316 (by decide +kernel)
open private BoxTrial.VBox14317.whole_ok BoxTrial.VBox14317.node_checks BoxTrial.VBox14317.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14317
/-- archive line 14317: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14317 : BoxMarginAt BoxTrial.VBox14317.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14317.whole_ok BoxTrial.VBox14317.node_checks (by decide +kernel)
theorem marginK_14317 : BoxMarginAt BoxTrial.VBox14317.target (floorOfK 4000 14317 BoxTrial.VBox14317.target) :=
  boxMarginAt_mono marginAt_14317 (by decide +kernel)
open private BoxTrial.VBox14319.whole_ok BoxTrial.VBox14319.node_checks BoxTrial.VBox14319.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14319
/-- archive line 14319: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14319 : BoxMarginAt BoxTrial.VBox14319.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14319.whole_ok BoxTrial.VBox14319.node_checks (by decide +kernel)
theorem marginK_14319 : BoxMarginAt BoxTrial.VBox14319.target (floorOfK 4000 14319 BoxTrial.VBox14319.target) :=
  boxMarginAt_mono marginAt_14319 (by decide +kernel)
open private BoxTrial.VBox14320.whole_ok BoxTrial.VBox14320.node_checks BoxTrial.VBox14320.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14320
/-- archive line 14320: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14320 : BoxMarginAt BoxTrial.VBox14320.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14320.whole_ok BoxTrial.VBox14320.node_checks (by decide +kernel)
theorem marginK_14320 : BoxMarginAt BoxTrial.VBox14320.target (floorOfK 4000 14320 BoxTrial.VBox14320.target) :=
  boxMarginAt_mono marginAt_14320 (by decide +kernel)
open private BoxTrial.VBox14323.whole_ok BoxTrial.VBox14323.node_checks BoxTrial.VBox14323.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14323
/-- archive line 14323: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14323 : BoxMarginAt BoxTrial.VBox14323.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14323.whole_ok BoxTrial.VBox14323.node_checks (by decide +kernel)
theorem marginK_14323 : BoxMarginAt BoxTrial.VBox14323.target (floorOfK 4000 14323 BoxTrial.VBox14323.target) :=
  boxMarginAt_mono marginAt_14323 (by decide +kernel)
open private BoxTrial.VBox14324.whole_ok BoxTrial.VBox14324.node_checks BoxTrial.VBox14324.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14324
/-- archive line 14324: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14324 : BoxMarginAt BoxTrial.VBox14324.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14324.whole_ok BoxTrial.VBox14324.node_checks (by decide +kernel)
theorem marginK_14324 : BoxMarginAt BoxTrial.VBox14324.target (floorOfK 4000 14324 BoxTrial.VBox14324.target) :=
  boxMarginAt_mono marginAt_14324 (by decide +kernel)
open private BoxTrial.VBox14326.whole_ok BoxTrial.VBox14326.node_checks BoxTrial.VBox14326.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14326
/-- archive line 14326: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14326 : BoxMarginAt BoxTrial.VBox14326.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14326.whole_ok BoxTrial.VBox14326.node_checks (by decide +kernel)
theorem marginK_14326 : BoxMarginAt BoxTrial.VBox14326.target (floorOfK 4000 14326 BoxTrial.VBox14326.target) :=
  boxMarginAt_mono marginAt_14326 (by decide +kernel)
open private BoxTrial.VBox14327.whole_ok BoxTrial.VBox14327.node_checks BoxTrial.VBox14327.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14327
/-- archive line 14327: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14327 : BoxMarginAt BoxTrial.VBox14327.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14327.whole_ok BoxTrial.VBox14327.node_checks (by decide +kernel)
theorem marginK_14327 : BoxMarginAt BoxTrial.VBox14327.target (floorOfK 4000 14327 BoxTrial.VBox14327.target) :=
  boxMarginAt_mono marginAt_14327 (by decide +kernel)
open private BoxTrial.VBox14332.whole_ok BoxTrial.VBox14332.node_checks BoxTrial.VBox14332.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14332
/-- archive line 14332: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14332 : BoxMarginAt BoxTrial.VBox14332.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14332.whole_ok BoxTrial.VBox14332.node_checks (by decide +kernel)
theorem marginK_14332 : BoxMarginAt BoxTrial.VBox14332.target (floorOfK 4000 14332 BoxTrial.VBox14332.target) :=
  boxMarginAt_mono marginAt_14332 (by decide +kernel)
open private BoxTrial.VBox14333.whole_ok BoxTrial.VBox14333.node_checks BoxTrial.VBox14333.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14333
/-- archive line 14333: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14333 : BoxMarginAt BoxTrial.VBox14333.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14333.whole_ok BoxTrial.VBox14333.node_checks (by decide +kernel)
theorem marginK_14333 : BoxMarginAt BoxTrial.VBox14333.target (floorOfK 4000 14333 BoxTrial.VBox14333.target) :=
  boxMarginAt_mono marginAt_14333 (by decide +kernel)
open private BoxTrial.VBox14335.whole_ok BoxTrial.VBox14335.node_checks BoxTrial.VBox14335.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14335
/-- archive line 14335: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14335 : BoxMarginAt BoxTrial.VBox14335.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14335.whole_ok BoxTrial.VBox14335.node_checks (by decide +kernel)
theorem marginK_14335 : BoxMarginAt BoxTrial.VBox14335.target (floorOfK 4000 14335 BoxTrial.VBox14335.target) :=
  boxMarginAt_mono marginAt_14335 (by decide +kernel)
open private BoxTrial.VBox14336.whole_ok BoxTrial.VBox14336.node_checks BoxTrial.VBox14336.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14336
/-- archive line 14336: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14336 : BoxMarginAt BoxTrial.VBox14336.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14336.whole_ok BoxTrial.VBox14336.node_checks (by decide +kernel)
theorem marginK_14336 : BoxMarginAt BoxTrial.VBox14336.target (floorOfK 4000 14336 BoxTrial.VBox14336.target) :=
  boxMarginAt_mono marginAt_14336 (by decide +kernel)
open private BoxTrial.VBox14339.whole_ok BoxTrial.VBox14339.node_checks BoxTrial.VBox14339.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14339
/-- archive line 14339: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14339 : BoxMarginAt BoxTrial.VBox14339.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14339.whole_ok BoxTrial.VBox14339.node_checks (by decide +kernel)
theorem marginK_14339 : BoxMarginAt BoxTrial.VBox14339.target (floorOfK 4000 14339 BoxTrial.VBox14339.target) :=
  boxMarginAt_mono marginAt_14339 (by decide +kernel)
open private BoxTrial.VBox14340.whole_ok BoxTrial.VBox14340.node_checks BoxTrial.VBox14340.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14340
/-- archive line 14340: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14340 : BoxMarginAt BoxTrial.VBox14340.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14340.whole_ok BoxTrial.VBox14340.node_checks (by decide +kernel)
theorem marginK_14340 : BoxMarginAt BoxTrial.VBox14340.target (floorOfK 4000 14340 BoxTrial.VBox14340.target) :=
  boxMarginAt_mono marginAt_14340 (by decide +kernel)
open private BoxTrial.VBox14342.whole_ok BoxTrial.VBox14342.node_checks BoxTrial.VBox14342.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14342
/-- archive line 14342: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14342 : BoxMarginAt BoxTrial.VBox14342.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14342.whole_ok BoxTrial.VBox14342.node_checks (by decide +kernel)
theorem marginK_14342 : BoxMarginAt BoxTrial.VBox14342.target (floorOfK 4000 14342 BoxTrial.VBox14342.target) :=
  boxMarginAt_mono marginAt_14342 (by decide +kernel)
open private BoxTrial.VBox14343.whole_ok BoxTrial.VBox14343.node_checks BoxTrial.VBox14343.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14343
/-- archive line 14343: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14343 : BoxMarginAt BoxTrial.VBox14343.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14343.whole_ok BoxTrial.VBox14343.node_checks (by decide +kernel)
theorem marginK_14343 : BoxMarginAt BoxTrial.VBox14343.target (floorOfK 4000 14343 BoxTrial.VBox14343.target) :=
  boxMarginAt_mono marginAt_14343 (by decide +kernel)
open private BoxTrial.VBox14347.whole_ok BoxTrial.VBox14347.node_checks BoxTrial.VBox14347.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14347
/-- archive line 14347: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14347 : BoxMarginAt BoxTrial.VBox14347.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14347.whole_ok BoxTrial.VBox14347.node_checks (by decide +kernel)
theorem marginK_14347 : BoxMarginAt BoxTrial.VBox14347.target (floorOfK 4000 14347 BoxTrial.VBox14347.target) :=
  boxMarginAt_mono marginAt_14347 (by decide +kernel)
open private BoxTrial.VBox14348.whole_ok BoxTrial.VBox14348.node_checks BoxTrial.VBox14348.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14348
/-- archive line 14348: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14348 : BoxMarginAt BoxTrial.VBox14348.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14348.whole_ok BoxTrial.VBox14348.node_checks (by decide +kernel)
theorem marginK_14348 : BoxMarginAt BoxTrial.VBox14348.target (floorOfK 4000 14348 BoxTrial.VBox14348.target) :=
  boxMarginAt_mono marginAt_14348 (by decide +kernel)
open private BoxTrial.VBox14350.whole_ok BoxTrial.VBox14350.node_checks BoxTrial.VBox14350.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14350
/-- archive line 14350: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14350 : BoxMarginAt BoxTrial.VBox14350.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14350.whole_ok BoxTrial.VBox14350.node_checks (by decide +kernel)
theorem marginK_14350 : BoxMarginAt BoxTrial.VBox14350.target (floorOfK 4000 14350 BoxTrial.VBox14350.target) :=
  boxMarginAt_mono marginAt_14350 (by decide +kernel)
open private BoxTrial.VBox14352.whole_ok BoxTrial.VBox14352.node_checks BoxTrial.VBox14352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14352
/-- archive line 14352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14352 : BoxMarginAt BoxTrial.VBox14352.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14352.whole_ok BoxTrial.VBox14352.node_checks (by decide +kernel)
theorem marginK_14352 : BoxMarginAt BoxTrial.VBox14352.target (floorOfK 4000 14352 BoxTrial.VBox14352.target) :=
  boxMarginAt_mono marginAt_14352 (by decide +kernel)
open private BoxTrial.VBox14353.whole_ok BoxTrial.VBox14353.node_checks BoxTrial.VBox14353.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14353
/-- archive line 14353: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14353 : BoxMarginAt BoxTrial.VBox14353.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14353.whole_ok BoxTrial.VBox14353.node_checks (by decide +kernel)
theorem marginK_14353 : BoxMarginAt BoxTrial.VBox14353.target (floorOfK 4000 14353 BoxTrial.VBox14353.target) :=
  boxMarginAt_mono marginAt_14353 (by decide +kernel)
open private BoxTrial.VBox14356.whole_ok BoxTrial.VBox14356.node_checks BoxTrial.VBox14356.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14356
/-- archive line 14356: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14356 : BoxMarginAt BoxTrial.VBox14356.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14356.whole_ok BoxTrial.VBox14356.node_checks (by decide +kernel)
theorem marginK_14356 : BoxMarginAt BoxTrial.VBox14356.target (floorOfK 4000 14356 BoxTrial.VBox14356.target) :=
  boxMarginAt_mono marginAt_14356 (by decide +kernel)
open private BoxTrial.VBox14357.whole_ok BoxTrial.VBox14357.node_checks BoxTrial.VBox14357.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14357
/-- archive line 14357: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14357 : BoxMarginAt BoxTrial.VBox14357.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14357.whole_ok BoxTrial.VBox14357.node_checks (by decide +kernel)
theorem marginK_14357 : BoxMarginAt BoxTrial.VBox14357.target (floorOfK 4000 14357 BoxTrial.VBox14357.target) :=
  boxMarginAt_mono marginAt_14357 (by decide +kernel)
open private BoxTrial.VBox14359.whole_ok BoxTrial.VBox14359.node_checks BoxTrial.VBox14359.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14359
/-- archive line 14359: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14359 : BoxMarginAt BoxTrial.VBox14359.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14359.whole_ok BoxTrial.VBox14359.node_checks (by decide +kernel)
theorem marginK_14359 : BoxMarginAt BoxTrial.VBox14359.target (floorOfK 4000 14359 BoxTrial.VBox14359.target) :=
  boxMarginAt_mono marginAt_14359 (by decide +kernel)
open private BoxTrial.VBox14361.whole_ok BoxTrial.VBox14361.node_checks BoxTrial.VBox14361.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14361
/-- archive line 14361: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14361 : BoxMarginAt BoxTrial.VBox14361.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14361.whole_ok BoxTrial.VBox14361.node_checks (by decide +kernel)
theorem marginK_14361 : BoxMarginAt BoxTrial.VBox14361.target (floorOfK 4000 14361 BoxTrial.VBox14361.target) :=
  boxMarginAt_mono marginAt_14361 (by decide +kernel)
open private BoxTrial.VBox14362.whole_ok BoxTrial.VBox14362.node_checks BoxTrial.VBox14362.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14362
/-- archive line 14362: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14362 : BoxMarginAt BoxTrial.VBox14362.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14362.whole_ok BoxTrial.VBox14362.node_checks (by decide +kernel)
theorem marginK_14362 : BoxMarginAt BoxTrial.VBox14362.target (floorOfK 4000 14362 BoxTrial.VBox14362.target) :=
  boxMarginAt_mono marginAt_14362 (by decide +kernel)
open private BoxTrial.VBox14367.whole_ok BoxTrial.VBox14367.node_checks BoxTrial.VBox14367.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14367
/-- archive line 14367: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14367 : BoxMarginAt BoxTrial.VBox14367.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14367.whole_ok BoxTrial.VBox14367.node_checks (by decide +kernel)
theorem marginK_14367 : BoxMarginAt BoxTrial.VBox14367.target (floorOfK 4000 14367 BoxTrial.VBox14367.target) :=
  boxMarginAt_mono marginAt_14367 (by decide +kernel)
open private BoxTrial.VBox14369.whole_ok BoxTrial.VBox14369.node_checks BoxTrial.VBox14369.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14369
/-- archive line 14369: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14369 : BoxMarginAt BoxTrial.VBox14369.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14369.whole_ok BoxTrial.VBox14369.node_checks (by decide +kernel)
theorem marginK_14369 : BoxMarginAt BoxTrial.VBox14369.target (floorOfK 4000 14369 BoxTrial.VBox14369.target) :=
  boxMarginAt_mono marginAt_14369 (by decide +kernel)
open private BoxTrial.VBox14370.whole_ok BoxTrial.VBox14370.node_checks BoxTrial.VBox14370.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14370
/-- archive line 14370: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14370 : BoxMarginAt BoxTrial.VBox14370.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14370.whole_ok BoxTrial.VBox14370.node_checks (by decide +kernel)
theorem marginK_14370 : BoxMarginAt BoxTrial.VBox14370.target (floorOfK 4000 14370 BoxTrial.VBox14370.target) :=
  boxMarginAt_mono marginAt_14370 (by decide +kernel)
open private BoxTrial.VBox14372.whole_ok BoxTrial.VBox14372.node_checks BoxTrial.VBox14372.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14372
/-- archive line 14372: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14372 : BoxMarginAt BoxTrial.VBox14372.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14372.whole_ok BoxTrial.VBox14372.node_checks (by decide +kernel)
theorem marginK_14372 : BoxMarginAt BoxTrial.VBox14372.target (floorOfK 4000 14372 BoxTrial.VBox14372.target) :=
  boxMarginAt_mono marginAt_14372 (by decide +kernel)
open private BoxTrial.VBox14374.whole_ok BoxTrial.VBox14374.node_checks BoxTrial.VBox14374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14374
/-- archive line 14374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14374 : BoxMarginAt BoxTrial.VBox14374.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14374.whole_ok BoxTrial.VBox14374.node_checks (by decide +kernel)
theorem marginK_14374 : BoxMarginAt BoxTrial.VBox14374.target (floorOfK 4000 14374 BoxTrial.VBox14374.target) :=
  boxMarginAt_mono marginAt_14374 (by decide +kernel)
open private BoxTrial.VBox14375.whole_ok BoxTrial.VBox14375.node_checks BoxTrial.VBox14375.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14375
/-- archive line 14375: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14375 : BoxMarginAt BoxTrial.VBox14375.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14375.whole_ok BoxTrial.VBox14375.node_checks (by decide +kernel)
theorem marginK_14375 : BoxMarginAt BoxTrial.VBox14375.target (floorOfK 4000 14375 BoxTrial.VBox14375.target) :=
  boxMarginAt_mono marginAt_14375 (by decide +kernel)
open private BoxTrial.VBox14379.whole_ok BoxTrial.VBox14379.node_checks BoxTrial.VBox14379.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14379
/-- archive line 14379: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14379 : BoxMarginAt BoxTrial.VBox14379.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14379.whole_ok BoxTrial.VBox14379.node_checks (by decide +kernel)
theorem marginK_14379 : BoxMarginAt BoxTrial.VBox14379.target (floorOfK 4000 14379 BoxTrial.VBox14379.target) :=
  boxMarginAt_mono marginAt_14379 (by decide +kernel)
end BoxTrial.VAt_c095
