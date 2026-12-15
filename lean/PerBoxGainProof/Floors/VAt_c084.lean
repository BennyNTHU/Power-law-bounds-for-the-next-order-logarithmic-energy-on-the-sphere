import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12296
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12305
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12306
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12309
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12310
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12312
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12313
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12317
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12318
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12320
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12321
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12324
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12325
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12327
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12328
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12332
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12333
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12336
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12337
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12339
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12340
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12344
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12345
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12347
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12348
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12351
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12354
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12361
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12362
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12364
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12365
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12372
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12375
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12385
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12386
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12388
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12389
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12396
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12399
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12410
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12411
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12414
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12415
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12417
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12418
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12422
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12423
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12425
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12426
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12431
namespace BoxTrial.VAt_c084
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox12296.whole_ok BoxTrial.VBox12296.node_checks BoxTrial.VBox12296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12296
/-- archive line 12296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12296 : BoxMarginAt BoxTrial.VBox12296.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12296.whole_ok BoxTrial.VBox12296.node_checks (by decide +kernel)
theorem marginK_12296 : BoxMarginAt BoxTrial.VBox12296.target (floorOfK 4000 12296 BoxTrial.VBox12296.target) :=
  boxMarginAt_mono marginAt_12296 (by decide +kernel)
open private BoxTrial.VBox12305.whole_ok BoxTrial.VBox12305.node_checks BoxTrial.VBox12305.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12305
/-- archive line 12305: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12305 : BoxMarginAt BoxTrial.VBox12305.target (91/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12305.whole_ok BoxTrial.VBox12305.node_checks (by decide +kernel)
theorem marginK_12305 : BoxMarginAt BoxTrial.VBox12305.target (floorOfK 4000 12305 BoxTrial.VBox12305.target) :=
  boxMarginAt_mono marginAt_12305 (by decide +kernel)
open private BoxTrial.VBox12306.whole_ok BoxTrial.VBox12306.node_checks BoxTrial.VBox12306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12306
/-- archive line 12306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12306 : BoxMarginAt BoxTrial.VBox12306.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12306.whole_ok BoxTrial.VBox12306.node_checks (by decide +kernel)
theorem marginK_12306 : BoxMarginAt BoxTrial.VBox12306.target (floorOfK 4000 12306 BoxTrial.VBox12306.target) :=
  boxMarginAt_mono marginAt_12306 (by decide +kernel)
open private BoxTrial.VBox12309.whole_ok BoxTrial.VBox12309.node_checks BoxTrial.VBox12309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12309
/-- archive line 12309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12309 : BoxMarginAt BoxTrial.VBox12309.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12309.whole_ok BoxTrial.VBox12309.node_checks (by decide +kernel)
theorem marginK_12309 : BoxMarginAt BoxTrial.VBox12309.target (floorOfK 4000 12309 BoxTrial.VBox12309.target) :=
  boxMarginAt_mono marginAt_12309 (by decide +kernel)
open private BoxTrial.VBox12310.whole_ok BoxTrial.VBox12310.node_checks BoxTrial.VBox12310.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12310
/-- archive line 12310: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12310 : BoxMarginAt BoxTrial.VBox12310.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12310.whole_ok BoxTrial.VBox12310.node_checks (by decide +kernel)
theorem marginK_12310 : BoxMarginAt BoxTrial.VBox12310.target (floorOfK 4000 12310 BoxTrial.VBox12310.target) :=
  boxMarginAt_mono marginAt_12310 (by decide +kernel)
open private BoxTrial.VBox12312.whole_ok BoxTrial.VBox12312.node_checks BoxTrial.VBox12312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12312
/-- archive line 12312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12312 : BoxMarginAt BoxTrial.VBox12312.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12312.whole_ok BoxTrial.VBox12312.node_checks (by decide +kernel)
theorem marginK_12312 : BoxMarginAt BoxTrial.VBox12312.target (floorOfK 4000 12312 BoxTrial.VBox12312.target) :=
  boxMarginAt_mono marginAt_12312 (by decide +kernel)
open private BoxTrial.VBox12313.whole_ok BoxTrial.VBox12313.node_checks BoxTrial.VBox12313.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12313
/-- archive line 12313: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12313 : BoxMarginAt BoxTrial.VBox12313.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12313.whole_ok BoxTrial.VBox12313.node_checks (by decide +kernel)
theorem marginK_12313 : BoxMarginAt BoxTrial.VBox12313.target (floorOfK 4000 12313 BoxTrial.VBox12313.target) :=
  boxMarginAt_mono marginAt_12313 (by decide +kernel)
open private BoxTrial.VBox12317.whole_ok BoxTrial.VBox12317.node_checks BoxTrial.VBox12317.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12317
/-- archive line 12317: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12317 : BoxMarginAt BoxTrial.VBox12317.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12317.whole_ok BoxTrial.VBox12317.node_checks (by decide +kernel)
theorem marginK_12317 : BoxMarginAt BoxTrial.VBox12317.target (floorOfK 4000 12317 BoxTrial.VBox12317.target) :=
  boxMarginAt_mono marginAt_12317 (by decide +kernel)
open private BoxTrial.VBox12318.whole_ok BoxTrial.VBox12318.node_checks BoxTrial.VBox12318.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12318
/-- archive line 12318: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12318 : BoxMarginAt BoxTrial.VBox12318.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12318.whole_ok BoxTrial.VBox12318.node_checks (by decide +kernel)
theorem marginK_12318 : BoxMarginAt BoxTrial.VBox12318.target (floorOfK 4000 12318 BoxTrial.VBox12318.target) :=
  boxMarginAt_mono marginAt_12318 (by decide +kernel)
open private BoxTrial.VBox12320.whole_ok BoxTrial.VBox12320.node_checks BoxTrial.VBox12320.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12320
/-- archive line 12320: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12320 : BoxMarginAt BoxTrial.VBox12320.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12320.whole_ok BoxTrial.VBox12320.node_checks (by decide +kernel)
theorem marginK_12320 : BoxMarginAt BoxTrial.VBox12320.target (floorOfK 4000 12320 BoxTrial.VBox12320.target) :=
  boxMarginAt_mono marginAt_12320 (by decide +kernel)
open private BoxTrial.VBox12321.whole_ok BoxTrial.VBox12321.node_checks BoxTrial.VBox12321.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12321
/-- archive line 12321: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12321 : BoxMarginAt BoxTrial.VBox12321.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12321.whole_ok BoxTrial.VBox12321.node_checks (by decide +kernel)
theorem marginK_12321 : BoxMarginAt BoxTrial.VBox12321.target (floorOfK 4000 12321 BoxTrial.VBox12321.target) :=
  boxMarginAt_mono marginAt_12321 (by decide +kernel)
open private BoxTrial.VBox12324.whole_ok BoxTrial.VBox12324.node_checks BoxTrial.VBox12324.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12324
/-- archive line 12324: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12324 : BoxMarginAt BoxTrial.VBox12324.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12324.whole_ok BoxTrial.VBox12324.node_checks (by decide +kernel)
theorem marginK_12324 : BoxMarginAt BoxTrial.VBox12324.target (floorOfK 4000 12324 BoxTrial.VBox12324.target) :=
  boxMarginAt_mono marginAt_12324 (by decide +kernel)
open private BoxTrial.VBox12325.whole_ok BoxTrial.VBox12325.node_checks BoxTrial.VBox12325.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12325
/-- archive line 12325: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12325 : BoxMarginAt BoxTrial.VBox12325.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12325.whole_ok BoxTrial.VBox12325.node_checks (by decide +kernel)
theorem marginK_12325 : BoxMarginAt BoxTrial.VBox12325.target (floorOfK 4000 12325 BoxTrial.VBox12325.target) :=
  boxMarginAt_mono marginAt_12325 (by decide +kernel)
open private BoxTrial.VBox12327.whole_ok BoxTrial.VBox12327.node_checks BoxTrial.VBox12327.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12327
/-- archive line 12327: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12327 : BoxMarginAt BoxTrial.VBox12327.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12327.whole_ok BoxTrial.VBox12327.node_checks (by decide +kernel)
theorem marginK_12327 : BoxMarginAt BoxTrial.VBox12327.target (floorOfK 4000 12327 BoxTrial.VBox12327.target) :=
  boxMarginAt_mono marginAt_12327 (by decide +kernel)
open private BoxTrial.VBox12328.whole_ok BoxTrial.VBox12328.node_checks BoxTrial.VBox12328.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12328
/-- archive line 12328: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12328 : BoxMarginAt BoxTrial.VBox12328.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12328.whole_ok BoxTrial.VBox12328.node_checks (by decide +kernel)
theorem marginK_12328 : BoxMarginAt BoxTrial.VBox12328.target (floorOfK 4000 12328 BoxTrial.VBox12328.target) :=
  boxMarginAt_mono marginAt_12328 (by decide +kernel)
open private BoxTrial.VBox12332.whole_ok BoxTrial.VBox12332.node_checks BoxTrial.VBox12332.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12332
/-- archive line 12332: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12332 : BoxMarginAt BoxTrial.VBox12332.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12332.whole_ok BoxTrial.VBox12332.node_checks (by decide +kernel)
theorem marginK_12332 : BoxMarginAt BoxTrial.VBox12332.target (floorOfK 4000 12332 BoxTrial.VBox12332.target) :=
  boxMarginAt_mono marginAt_12332 (by decide +kernel)
open private BoxTrial.VBox12333.whole_ok BoxTrial.VBox12333.node_checks BoxTrial.VBox12333.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12333
/-- archive line 12333: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12333 : BoxMarginAt BoxTrial.VBox12333.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12333.whole_ok BoxTrial.VBox12333.node_checks (by decide +kernel)
theorem marginK_12333 : BoxMarginAt BoxTrial.VBox12333.target (floorOfK 4000 12333 BoxTrial.VBox12333.target) :=
  boxMarginAt_mono marginAt_12333 (by decide +kernel)
open private BoxTrial.VBox12336.whole_ok BoxTrial.VBox12336.node_checks BoxTrial.VBox12336.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12336
/-- archive line 12336: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12336 : BoxMarginAt BoxTrial.VBox12336.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12336.whole_ok BoxTrial.VBox12336.node_checks (by decide +kernel)
theorem marginK_12336 : BoxMarginAt BoxTrial.VBox12336.target (floorOfK 4000 12336 BoxTrial.VBox12336.target) :=
  boxMarginAt_mono marginAt_12336 (by decide +kernel)
open private BoxTrial.VBox12337.whole_ok BoxTrial.VBox12337.node_checks BoxTrial.VBox12337.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12337
/-- archive line 12337: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12337 : BoxMarginAt BoxTrial.VBox12337.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12337.whole_ok BoxTrial.VBox12337.node_checks (by decide +kernel)
theorem marginK_12337 : BoxMarginAt BoxTrial.VBox12337.target (floorOfK 4000 12337 BoxTrial.VBox12337.target) :=
  boxMarginAt_mono marginAt_12337 (by decide +kernel)
open private BoxTrial.VBox12339.whole_ok BoxTrial.VBox12339.node_checks BoxTrial.VBox12339.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12339
/-- archive line 12339: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12339 : BoxMarginAt BoxTrial.VBox12339.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12339.whole_ok BoxTrial.VBox12339.node_checks (by decide +kernel)
theorem marginK_12339 : BoxMarginAt BoxTrial.VBox12339.target (floorOfK 4000 12339 BoxTrial.VBox12339.target) :=
  boxMarginAt_mono marginAt_12339 (by decide +kernel)
open private BoxTrial.VBox12340.whole_ok BoxTrial.VBox12340.node_checks BoxTrial.VBox12340.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12340
/-- archive line 12340: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12340 : BoxMarginAt BoxTrial.VBox12340.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12340.whole_ok BoxTrial.VBox12340.node_checks (by decide +kernel)
theorem marginK_12340 : BoxMarginAt BoxTrial.VBox12340.target (floorOfK 4000 12340 BoxTrial.VBox12340.target) :=
  boxMarginAt_mono marginAt_12340 (by decide +kernel)
open private BoxTrial.VBox12344.whole_ok BoxTrial.VBox12344.node_checks BoxTrial.VBox12344.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12344
/-- archive line 12344: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12344 : BoxMarginAt BoxTrial.VBox12344.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12344.whole_ok BoxTrial.VBox12344.node_checks (by decide +kernel)
theorem marginK_12344 : BoxMarginAt BoxTrial.VBox12344.target (floorOfK 4000 12344 BoxTrial.VBox12344.target) :=
  boxMarginAt_mono marginAt_12344 (by decide +kernel)
open private BoxTrial.VBox12345.whole_ok BoxTrial.VBox12345.node_checks BoxTrial.VBox12345.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12345
/-- archive line 12345: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12345 : BoxMarginAt BoxTrial.VBox12345.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12345.whole_ok BoxTrial.VBox12345.node_checks (by decide +kernel)
theorem marginK_12345 : BoxMarginAt BoxTrial.VBox12345.target (floorOfK 4000 12345 BoxTrial.VBox12345.target) :=
  boxMarginAt_mono marginAt_12345 (by decide +kernel)
open private BoxTrial.VBox12347.whole_ok BoxTrial.VBox12347.node_checks BoxTrial.VBox12347.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12347
/-- archive line 12347: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12347 : BoxMarginAt BoxTrial.VBox12347.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12347.whole_ok BoxTrial.VBox12347.node_checks (by decide +kernel)
theorem marginK_12347 : BoxMarginAt BoxTrial.VBox12347.target (floorOfK 4000 12347 BoxTrial.VBox12347.target) :=
  boxMarginAt_mono marginAt_12347 (by decide +kernel)
open private BoxTrial.VBox12348.whole_ok BoxTrial.VBox12348.node_checks BoxTrial.VBox12348.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12348
/-- archive line 12348: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12348 : BoxMarginAt BoxTrial.VBox12348.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12348.whole_ok BoxTrial.VBox12348.node_checks (by decide +kernel)
theorem marginK_12348 : BoxMarginAt BoxTrial.VBox12348.target (floorOfK 4000 12348 BoxTrial.VBox12348.target) :=
  boxMarginAt_mono marginAt_12348 (by decide +kernel)
open private BoxTrial.VBox12351.whole_ok BoxTrial.VBox12351.node_checks BoxTrial.VBox12351.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12351
/-- archive line 12351: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12351 : BoxMarginAt BoxTrial.VBox12351.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12351.whole_ok BoxTrial.VBox12351.node_checks (by decide +kernel)
theorem marginK_12351 : BoxMarginAt BoxTrial.VBox12351.target (floorOfK 4000 12351 BoxTrial.VBox12351.target) :=
  boxMarginAt_mono marginAt_12351 (by decide +kernel)
open private BoxTrial.VBox12354.whole_ok BoxTrial.VBox12354.node_checks BoxTrial.VBox12354.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12354
/-- archive line 12354: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12354 : BoxMarginAt BoxTrial.VBox12354.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12354.whole_ok BoxTrial.VBox12354.node_checks (by decide +kernel)
theorem marginK_12354 : BoxMarginAt BoxTrial.VBox12354.target (floorOfK 4000 12354 BoxTrial.VBox12354.target) :=
  boxMarginAt_mono marginAt_12354 (by decide +kernel)
open private BoxTrial.VBox12361.whole_ok BoxTrial.VBox12361.node_checks BoxTrial.VBox12361.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12361
/-- archive line 12361: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12361 : BoxMarginAt BoxTrial.VBox12361.target (39/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12361.whole_ok BoxTrial.VBox12361.node_checks (by decide +kernel)
theorem marginK_12361 : BoxMarginAt BoxTrial.VBox12361.target (floorOfK 4000 12361 BoxTrial.VBox12361.target) :=
  boxMarginAt_mono marginAt_12361 (by decide +kernel)
open private BoxTrial.VBox12362.whole_ok BoxTrial.VBox12362.node_checks BoxTrial.VBox12362.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12362
/-- archive line 12362: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12362 : BoxMarginAt BoxTrial.VBox12362.target (3/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12362.whole_ok BoxTrial.VBox12362.node_checks (by decide +kernel)
theorem marginK_12362 : BoxMarginAt BoxTrial.VBox12362.target (floorOfK 4000 12362 BoxTrial.VBox12362.target) :=
  boxMarginAt_mono marginAt_12362 (by decide +kernel)
open private BoxTrial.VBox12364.whole_ok BoxTrial.VBox12364.node_checks BoxTrial.VBox12364.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12364
/-- archive line 12364: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12364 : BoxMarginAt BoxTrial.VBox12364.target (9/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12364.whole_ok BoxTrial.VBox12364.node_checks (by decide +kernel)
theorem marginK_12364 : BoxMarginAt BoxTrial.VBox12364.target (floorOfK 4000 12364 BoxTrial.VBox12364.target) :=
  boxMarginAt_mono marginAt_12364 (by decide +kernel)
open private BoxTrial.VBox12365.whole_ok BoxTrial.VBox12365.node_checks BoxTrial.VBox12365.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12365
/-- archive line 12365: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12365 : BoxMarginAt BoxTrial.VBox12365.target (67/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12365.whole_ok BoxTrial.VBox12365.node_checks (by decide +kernel)
theorem marginK_12365 : BoxMarginAt BoxTrial.VBox12365.target (floorOfK 4000 12365 BoxTrial.VBox12365.target) :=
  boxMarginAt_mono marginAt_12365 (by decide +kernel)
open private BoxTrial.VBox12372.whole_ok BoxTrial.VBox12372.node_checks BoxTrial.VBox12372.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12372
/-- archive line 12372: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12372 : BoxMarginAt BoxTrial.VBox12372.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12372.whole_ok BoxTrial.VBox12372.node_checks (by decide +kernel)
theorem marginK_12372 : BoxMarginAt BoxTrial.VBox12372.target (floorOfK 4000 12372 BoxTrial.VBox12372.target) :=
  boxMarginAt_mono marginAt_12372 (by decide +kernel)
open private BoxTrial.VBox12375.whole_ok BoxTrial.VBox12375.node_checks BoxTrial.VBox12375.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12375
/-- archive line 12375: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12375 : BoxMarginAt BoxTrial.VBox12375.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12375.whole_ok BoxTrial.VBox12375.node_checks (by decide +kernel)
theorem marginK_12375 : BoxMarginAt BoxTrial.VBox12375.target (floorOfK 4000 12375 BoxTrial.VBox12375.target) :=
  boxMarginAt_mono marginAt_12375 (by decide +kernel)
open private BoxTrial.VBox12385.whole_ok BoxTrial.VBox12385.node_checks BoxTrial.VBox12385.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12385
/-- archive line 12385: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12385 : BoxMarginAt BoxTrial.VBox12385.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12385.whole_ok BoxTrial.VBox12385.node_checks (by decide +kernel)
theorem marginK_12385 : BoxMarginAt BoxTrial.VBox12385.target (floorOfK 4000 12385 BoxTrial.VBox12385.target) :=
  boxMarginAt_mono marginAt_12385 (by decide +kernel)
open private BoxTrial.VBox12386.whole_ok BoxTrial.VBox12386.node_checks BoxTrial.VBox12386.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12386
/-- archive line 12386: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12386 : BoxMarginAt BoxTrial.VBox12386.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12386.whole_ok BoxTrial.VBox12386.node_checks (by decide +kernel)
theorem marginK_12386 : BoxMarginAt BoxTrial.VBox12386.target (floorOfK 4000 12386 BoxTrial.VBox12386.target) :=
  boxMarginAt_mono marginAt_12386 (by decide +kernel)
open private BoxTrial.VBox12388.whole_ok BoxTrial.VBox12388.node_checks BoxTrial.VBox12388.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12388
/-- archive line 12388: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12388 : BoxMarginAt BoxTrial.VBox12388.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12388.whole_ok BoxTrial.VBox12388.node_checks (by decide +kernel)
theorem marginK_12388 : BoxMarginAt BoxTrial.VBox12388.target (floorOfK 4000 12388 BoxTrial.VBox12388.target) :=
  boxMarginAt_mono marginAt_12388 (by decide +kernel)
open private BoxTrial.VBox12389.whole_ok BoxTrial.VBox12389.node_checks BoxTrial.VBox12389.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12389
/-- archive line 12389: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12389 : BoxMarginAt BoxTrial.VBox12389.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12389.whole_ok BoxTrial.VBox12389.node_checks (by decide +kernel)
theorem marginK_12389 : BoxMarginAt BoxTrial.VBox12389.target (floorOfK 4000 12389 BoxTrial.VBox12389.target) :=
  boxMarginAt_mono marginAt_12389 (by decide +kernel)
open private BoxTrial.VBox12396.whole_ok BoxTrial.VBox12396.node_checks BoxTrial.VBox12396.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12396
/-- archive line 12396: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12396 : BoxMarginAt BoxTrial.VBox12396.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12396.whole_ok BoxTrial.VBox12396.node_checks (by decide +kernel)
theorem marginK_12396 : BoxMarginAt BoxTrial.VBox12396.target (floorOfK 4000 12396 BoxTrial.VBox12396.target) :=
  boxMarginAt_mono marginAt_12396 (by decide +kernel)
open private BoxTrial.VBox12399.whole_ok BoxTrial.VBox12399.node_checks BoxTrial.VBox12399.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12399
/-- archive line 12399: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12399 : BoxMarginAt BoxTrial.VBox12399.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12399.whole_ok BoxTrial.VBox12399.node_checks (by decide +kernel)
theorem marginK_12399 : BoxMarginAt BoxTrial.VBox12399.target (floorOfK 4000 12399 BoxTrial.VBox12399.target) :=
  boxMarginAt_mono marginAt_12399 (by decide +kernel)
open private BoxTrial.VBox12410.whole_ok BoxTrial.VBox12410.node_checks BoxTrial.VBox12410.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12410
/-- archive line 12410: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12410 : BoxMarginAt BoxTrial.VBox12410.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12410.whole_ok BoxTrial.VBox12410.node_checks (by decide +kernel)
theorem marginK_12410 : BoxMarginAt BoxTrial.VBox12410.target (floorOfK 4000 12410 BoxTrial.VBox12410.target) :=
  boxMarginAt_mono marginAt_12410 (by decide +kernel)
open private BoxTrial.VBox12411.whole_ok BoxTrial.VBox12411.node_checks BoxTrial.VBox12411.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12411
/-- archive line 12411: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12411 : BoxMarginAt BoxTrial.VBox12411.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12411.whole_ok BoxTrial.VBox12411.node_checks (by decide +kernel)
theorem marginK_12411 : BoxMarginAt BoxTrial.VBox12411.target (floorOfK 4000 12411 BoxTrial.VBox12411.target) :=
  boxMarginAt_mono marginAt_12411 (by decide +kernel)
open private BoxTrial.VBox12414.whole_ok BoxTrial.VBox12414.node_checks BoxTrial.VBox12414.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12414
/-- archive line 12414: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12414 : BoxMarginAt BoxTrial.VBox12414.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12414.whole_ok BoxTrial.VBox12414.node_checks (by decide +kernel)
theorem marginK_12414 : BoxMarginAt BoxTrial.VBox12414.target (floorOfK 4000 12414 BoxTrial.VBox12414.target) :=
  boxMarginAt_mono marginAt_12414 (by decide +kernel)
open private BoxTrial.VBox12415.whole_ok BoxTrial.VBox12415.node_checks BoxTrial.VBox12415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12415
/-- archive line 12415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12415 : BoxMarginAt BoxTrial.VBox12415.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12415.whole_ok BoxTrial.VBox12415.node_checks (by decide +kernel)
theorem marginK_12415 : BoxMarginAt BoxTrial.VBox12415.target (floorOfK 4000 12415 BoxTrial.VBox12415.target) :=
  boxMarginAt_mono marginAt_12415 (by decide +kernel)
open private BoxTrial.VBox12417.whole_ok BoxTrial.VBox12417.node_checks BoxTrial.VBox12417.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12417
/-- archive line 12417: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12417 : BoxMarginAt BoxTrial.VBox12417.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12417.whole_ok BoxTrial.VBox12417.node_checks (by decide +kernel)
theorem marginK_12417 : BoxMarginAt BoxTrial.VBox12417.target (floorOfK 4000 12417 BoxTrial.VBox12417.target) :=
  boxMarginAt_mono marginAt_12417 (by decide +kernel)
open private BoxTrial.VBox12418.whole_ok BoxTrial.VBox12418.node_checks BoxTrial.VBox12418.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12418
/-- archive line 12418: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12418 : BoxMarginAt BoxTrial.VBox12418.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12418.whole_ok BoxTrial.VBox12418.node_checks (by decide +kernel)
theorem marginK_12418 : BoxMarginAt BoxTrial.VBox12418.target (floorOfK 4000 12418 BoxTrial.VBox12418.target) :=
  boxMarginAt_mono marginAt_12418 (by decide +kernel)
open private BoxTrial.VBox12422.whole_ok BoxTrial.VBox12422.node_checks BoxTrial.VBox12422.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12422
/-- archive line 12422: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12422 : BoxMarginAt BoxTrial.VBox12422.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12422.whole_ok BoxTrial.VBox12422.node_checks (by decide +kernel)
theorem marginK_12422 : BoxMarginAt BoxTrial.VBox12422.target (floorOfK 4000 12422 BoxTrial.VBox12422.target) :=
  boxMarginAt_mono marginAt_12422 (by decide +kernel)
open private BoxTrial.VBox12423.whole_ok BoxTrial.VBox12423.node_checks BoxTrial.VBox12423.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12423
/-- archive line 12423: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12423 : BoxMarginAt BoxTrial.VBox12423.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12423.whole_ok BoxTrial.VBox12423.node_checks (by decide +kernel)
theorem marginK_12423 : BoxMarginAt BoxTrial.VBox12423.target (floorOfK 4000 12423 BoxTrial.VBox12423.target) :=
  boxMarginAt_mono marginAt_12423 (by decide +kernel)
open private BoxTrial.VBox12425.whole_ok BoxTrial.VBox12425.node_checks BoxTrial.VBox12425.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12425
/-- archive line 12425: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12425 : BoxMarginAt BoxTrial.VBox12425.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12425.whole_ok BoxTrial.VBox12425.node_checks (by decide +kernel)
theorem marginK_12425 : BoxMarginAt BoxTrial.VBox12425.target (floorOfK 4000 12425 BoxTrial.VBox12425.target) :=
  boxMarginAt_mono marginAt_12425 (by decide +kernel)
open private BoxTrial.VBox12426.whole_ok BoxTrial.VBox12426.node_checks BoxTrial.VBox12426.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12426
/-- archive line 12426: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12426 : BoxMarginAt BoxTrial.VBox12426.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12426.whole_ok BoxTrial.VBox12426.node_checks (by decide +kernel)
theorem marginK_12426 : BoxMarginAt BoxTrial.VBox12426.target (floorOfK 4000 12426 BoxTrial.VBox12426.target) :=
  boxMarginAt_mono marginAt_12426 (by decide +kernel)
open private BoxTrial.VBox12431.whole_ok BoxTrial.VBox12431.node_checks BoxTrial.VBox12431.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12431
/-- archive line 12431: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12431 : BoxMarginAt BoxTrial.VBox12431.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12431.whole_ok BoxTrial.VBox12431.node_checks (by decide +kernel)
theorem marginK_12431 : BoxMarginAt BoxTrial.VBox12431.target (floorOfK 4000 12431 BoxTrial.VBox12431.target) :=
  boxMarginAt_mono marginAt_12431 (by decide +kernel)
end BoxTrial.VAt_c084
