import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13249
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13251
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13252
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13254
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13263
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13266
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13271
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13277
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13278
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13290
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13291
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13293
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13297
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13298
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13300
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13309
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13310
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13312
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13316
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13330
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13331
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13333
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13334
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13337
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13338
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13340
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13341
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13345
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13346
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13348
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13349
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13352
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13353
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13355
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13361
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13363
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13364
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13366
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13368
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13369
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13372
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13374
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13376
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13377
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13380
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13381
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13387
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13388
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13397
import PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13398
namespace BoxTrial.VAt_c091
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox13249.whole_ok BoxTrial.VBox13249.node_checks BoxTrial.VBox13249.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13249
/-- archive line 13249: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13249 : BoxMarginAt BoxTrial.VBox13249.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13249.whole_ok BoxTrial.VBox13249.node_checks (by decide +kernel)
theorem marginK_13249 : BoxMarginAt BoxTrial.VBox13249.target (floorOfK 4000 13249 BoxTrial.VBox13249.target) :=
  boxMarginAt_mono marginAt_13249 (by decide +kernel)
open private BoxTrial.VBox13251.whole_ok BoxTrial.VBox13251.node_checks BoxTrial.VBox13251.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13251
/-- archive line 13251: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13251 : BoxMarginAt BoxTrial.VBox13251.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13251.whole_ok BoxTrial.VBox13251.node_checks (by decide +kernel)
theorem marginK_13251 : BoxMarginAt BoxTrial.VBox13251.target (floorOfK 4000 13251 BoxTrial.VBox13251.target) :=
  boxMarginAt_mono marginAt_13251 (by decide +kernel)
open private BoxTrial.VBox13252.whole_ok BoxTrial.VBox13252.node_checks BoxTrial.VBox13252.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13252
/-- archive line 13252: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13252 : BoxMarginAt BoxTrial.VBox13252.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13252.whole_ok BoxTrial.VBox13252.node_checks (by decide +kernel)
theorem marginK_13252 : BoxMarginAt BoxTrial.VBox13252.target (floorOfK 4000 13252 BoxTrial.VBox13252.target) :=
  boxMarginAt_mono marginAt_13252 (by decide +kernel)
open private BoxTrial.VBox13254.whole_ok BoxTrial.VBox13254.node_checks BoxTrial.VBox13254.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13254
/-- archive line 13254: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13254 : BoxMarginAt BoxTrial.VBox13254.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13254.whole_ok BoxTrial.VBox13254.node_checks (by decide +kernel)
theorem marginK_13254 : BoxMarginAt BoxTrial.VBox13254.target (floorOfK 4000 13254 BoxTrial.VBox13254.target) :=
  boxMarginAt_mono marginAt_13254 (by decide +kernel)
open private BoxTrial.VBox13263.whole_ok BoxTrial.VBox13263.node_checks BoxTrial.VBox13263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13263
/-- archive line 13263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13263 : BoxMarginAt BoxTrial.VBox13263.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13263.whole_ok BoxTrial.VBox13263.node_checks (by decide +kernel)
theorem marginK_13263 : BoxMarginAt BoxTrial.VBox13263.target (floorOfK 4000 13263 BoxTrial.VBox13263.target) :=
  boxMarginAt_mono marginAt_13263 (by decide +kernel)
open private BoxTrial.VBox13266.whole_ok BoxTrial.VBox13266.node_checks BoxTrial.VBox13266.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13266
/-- archive line 13266: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13266 : BoxMarginAt BoxTrial.VBox13266.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13266.whole_ok BoxTrial.VBox13266.node_checks (by decide +kernel)
theorem marginK_13266 : BoxMarginAt BoxTrial.VBox13266.target (floorOfK 4000 13266 BoxTrial.VBox13266.target) :=
  boxMarginAt_mono marginAt_13266 (by decide +kernel)
open private BoxTrial.VBox13271.whole_ok BoxTrial.VBox13271.node_checks BoxTrial.VBox13271.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13271
/-- archive line 13271: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13271 : BoxMarginAt BoxTrial.VBox13271.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13271.whole_ok BoxTrial.VBox13271.node_checks (by decide +kernel)
theorem marginK_13271 : BoxMarginAt BoxTrial.VBox13271.target (floorOfK 4000 13271 BoxTrial.VBox13271.target) :=
  boxMarginAt_mono marginAt_13271 (by decide +kernel)
open private BoxTrial.VBox13277.whole_ok BoxTrial.VBox13277.node_checks BoxTrial.VBox13277.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13277
/-- archive line 13277: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13277 : BoxMarginAt BoxTrial.VBox13277.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13277.whole_ok BoxTrial.VBox13277.node_checks (by decide +kernel)
theorem marginK_13277 : BoxMarginAt BoxTrial.VBox13277.target (floorOfK 4000 13277 BoxTrial.VBox13277.target) :=
  boxMarginAt_mono marginAt_13277 (by decide +kernel)
open private BoxTrial.VBox13278.whole_ok BoxTrial.VBox13278.node_checks BoxTrial.VBox13278.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13278
/-- archive line 13278: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13278 : BoxMarginAt BoxTrial.VBox13278.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13278.whole_ok BoxTrial.VBox13278.node_checks (by decide +kernel)
theorem marginK_13278 : BoxMarginAt BoxTrial.VBox13278.target (floorOfK 4000 13278 BoxTrial.VBox13278.target) :=
  boxMarginAt_mono marginAt_13278 (by decide +kernel)
open private BoxTrial.VBox13290.whole_ok BoxTrial.VBox13290.node_checks BoxTrial.VBox13290.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13290
/-- archive line 13290: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13290 : BoxMarginAt BoxTrial.VBox13290.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox13290.whole_ok BoxTrial.VBox13290.node_checks (by decide +kernel)
theorem marginK_13290 : BoxMarginAt BoxTrial.VBox13290.target (floorOfK 4000 13290 BoxTrial.VBox13290.target) :=
  boxMarginAt_mono marginAt_13290 (by decide +kernel)
open private BoxTrial.VBox13291.whole_ok BoxTrial.VBox13291.node_checks BoxTrial.VBox13291.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13291
/-- archive line 13291: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13291 : BoxMarginAt BoxTrial.VBox13291.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox13291.whole_ok BoxTrial.VBox13291.node_checks (by decide +kernel)
theorem marginK_13291 : BoxMarginAt BoxTrial.VBox13291.target (floorOfK 4000 13291 BoxTrial.VBox13291.target) :=
  boxMarginAt_mono marginAt_13291 (by decide +kernel)
open private BoxTrial.VBox13293.whole_ok BoxTrial.VBox13293.node_checks BoxTrial.VBox13293.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13293
/-- archive line 13293: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13293 : BoxMarginAt BoxTrial.VBox13293.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13293.whole_ok BoxTrial.VBox13293.node_checks (by decide +kernel)
theorem marginK_13293 : BoxMarginAt BoxTrial.VBox13293.target (floorOfK 4000 13293 BoxTrial.VBox13293.target) :=
  boxMarginAt_mono marginAt_13293 (by decide +kernel)
open private BoxTrial.VBox13297.whole_ok BoxTrial.VBox13297.node_checks BoxTrial.VBox13297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13297
/-- archive line 13297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13297 : BoxMarginAt BoxTrial.VBox13297.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox13297.whole_ok BoxTrial.VBox13297.node_checks (by decide +kernel)
theorem marginK_13297 : BoxMarginAt BoxTrial.VBox13297.target (floorOfK 4000 13297 BoxTrial.VBox13297.target) :=
  boxMarginAt_mono marginAt_13297 (by decide +kernel)
open private BoxTrial.VBox13298.whole_ok BoxTrial.VBox13298.node_checks BoxTrial.VBox13298.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13298
/-- archive line 13298: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13298 : BoxMarginAt BoxTrial.VBox13298.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox13298.whole_ok BoxTrial.VBox13298.node_checks (by decide +kernel)
theorem marginK_13298 : BoxMarginAt BoxTrial.VBox13298.target (floorOfK 4000 13298 BoxTrial.VBox13298.target) :=
  boxMarginAt_mono marginAt_13298 (by decide +kernel)
open private BoxTrial.VBox13300.whole_ok BoxTrial.VBox13300.node_checks BoxTrial.VBox13300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13300
/-- archive line 13300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13300 : BoxMarginAt BoxTrial.VBox13300.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13300.whole_ok BoxTrial.VBox13300.node_checks (by decide +kernel)
theorem marginK_13300 : BoxMarginAt BoxTrial.VBox13300.target (floorOfK 4000 13300 BoxTrial.VBox13300.target) :=
  boxMarginAt_mono marginAt_13300 (by decide +kernel)
open private BoxTrial.VBox13309.whole_ok BoxTrial.VBox13309.node_checks BoxTrial.VBox13309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13309
/-- archive line 13309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13309 : BoxMarginAt BoxTrial.VBox13309.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox13309.whole_ok BoxTrial.VBox13309.node_checks (by decide +kernel)
theorem marginK_13309 : BoxMarginAt BoxTrial.VBox13309.target (floorOfK 4000 13309 BoxTrial.VBox13309.target) :=
  boxMarginAt_mono marginAt_13309 (by decide +kernel)
open private BoxTrial.VBox13310.whole_ok BoxTrial.VBox13310.node_checks BoxTrial.VBox13310.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13310
/-- archive line 13310: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13310 : BoxMarginAt BoxTrial.VBox13310.target (1/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox13310.whole_ok BoxTrial.VBox13310.node_checks (by decide +kernel)
theorem marginK_13310 : BoxMarginAt BoxTrial.VBox13310.target (floorOfK 4000 13310 BoxTrial.VBox13310.target) :=
  boxMarginAt_mono marginAt_13310 (by decide +kernel)
open private BoxTrial.VBox13312.whole_ok BoxTrial.VBox13312.node_checks BoxTrial.VBox13312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13312
/-- archive line 13312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13312 : BoxMarginAt BoxTrial.VBox13312.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13312.whole_ok BoxTrial.VBox13312.node_checks (by decide +kernel)
theorem marginK_13312 : BoxMarginAt BoxTrial.VBox13312.target (floorOfK 4000 13312 BoxTrial.VBox13312.target) :=
  boxMarginAt_mono marginAt_13312 (by decide +kernel)
open private BoxTrial.VBox13316.whole_ok BoxTrial.VBox13316.node_checks BoxTrial.VBox13316.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13316
/-- archive line 13316: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13316 : BoxMarginAt BoxTrial.VBox13316.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13316.whole_ok BoxTrial.VBox13316.node_checks (by decide +kernel)
theorem marginK_13316 : BoxMarginAt BoxTrial.VBox13316.target (floorOfK 4000 13316 BoxTrial.VBox13316.target) :=
  boxMarginAt_mono marginAt_13316 (by decide +kernel)
open private BoxTrial.VBox13330.whole_ok BoxTrial.VBox13330.node_checks BoxTrial.VBox13330.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13330
/-- archive line 13330: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13330 : BoxMarginAt BoxTrial.VBox13330.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13330.whole_ok BoxTrial.VBox13330.node_checks (by decide +kernel)
theorem marginK_13330 : BoxMarginAt BoxTrial.VBox13330.target (floorOfK 4000 13330 BoxTrial.VBox13330.target) :=
  boxMarginAt_mono marginAt_13330 (by decide +kernel)
open private BoxTrial.VBox13331.whole_ok BoxTrial.VBox13331.node_checks BoxTrial.VBox13331.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13331
/-- archive line 13331: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13331 : BoxMarginAt BoxTrial.VBox13331.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13331.whole_ok BoxTrial.VBox13331.node_checks (by decide +kernel)
theorem marginK_13331 : BoxMarginAt BoxTrial.VBox13331.target (floorOfK 4000 13331 BoxTrial.VBox13331.target) :=
  boxMarginAt_mono marginAt_13331 (by decide +kernel)
open private BoxTrial.VBox13333.whole_ok BoxTrial.VBox13333.node_checks BoxTrial.VBox13333.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13333
/-- archive line 13333: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13333 : BoxMarginAt BoxTrial.VBox13333.target (83/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13333.whole_ok BoxTrial.VBox13333.node_checks (by decide +kernel)
theorem marginK_13333 : BoxMarginAt BoxTrial.VBox13333.target (floorOfK 4000 13333 BoxTrial.VBox13333.target) :=
  boxMarginAt_mono marginAt_13333 (by decide +kernel)
open private BoxTrial.VBox13334.whole_ok BoxTrial.VBox13334.node_checks BoxTrial.VBox13334.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13334
/-- archive line 13334: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13334 : BoxMarginAt BoxTrial.VBox13334.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13334.whole_ok BoxTrial.VBox13334.node_checks (by decide +kernel)
theorem marginK_13334 : BoxMarginAt BoxTrial.VBox13334.target (floorOfK 4000 13334 BoxTrial.VBox13334.target) :=
  boxMarginAt_mono marginAt_13334 (by decide +kernel)
open private BoxTrial.VBox13337.whole_ok BoxTrial.VBox13337.node_checks BoxTrial.VBox13337.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13337
/-- archive line 13337: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13337 : BoxMarginAt BoxTrial.VBox13337.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13337.whole_ok BoxTrial.VBox13337.node_checks (by decide +kernel)
theorem marginK_13337 : BoxMarginAt BoxTrial.VBox13337.target (floorOfK 4000 13337 BoxTrial.VBox13337.target) :=
  boxMarginAt_mono marginAt_13337 (by decide +kernel)
open private BoxTrial.VBox13338.whole_ok BoxTrial.VBox13338.node_checks BoxTrial.VBox13338.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13338
/-- archive line 13338: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13338 : BoxMarginAt BoxTrial.VBox13338.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox13338.whole_ok BoxTrial.VBox13338.node_checks (by decide +kernel)
theorem marginK_13338 : BoxMarginAt BoxTrial.VBox13338.target (floorOfK 4000 13338 BoxTrial.VBox13338.target) :=
  boxMarginAt_mono marginAt_13338 (by decide +kernel)
open private BoxTrial.VBox13340.whole_ok BoxTrial.VBox13340.node_checks BoxTrial.VBox13340.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13340
/-- archive line 13340: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13340 : BoxMarginAt BoxTrial.VBox13340.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13340.whole_ok BoxTrial.VBox13340.node_checks (by decide +kernel)
theorem marginK_13340 : BoxMarginAt BoxTrial.VBox13340.target (floorOfK 4000 13340 BoxTrial.VBox13340.target) :=
  boxMarginAt_mono marginAt_13340 (by decide +kernel)
open private BoxTrial.VBox13341.whole_ok BoxTrial.VBox13341.node_checks BoxTrial.VBox13341.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13341
/-- archive line 13341: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13341 : BoxMarginAt BoxTrial.VBox13341.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13341.whole_ok BoxTrial.VBox13341.node_checks (by decide +kernel)
theorem marginK_13341 : BoxMarginAt BoxTrial.VBox13341.target (floorOfK 4000 13341 BoxTrial.VBox13341.target) :=
  boxMarginAt_mono marginAt_13341 (by decide +kernel)
open private BoxTrial.VBox13345.whole_ok BoxTrial.VBox13345.node_checks BoxTrial.VBox13345.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13345
/-- archive line 13345: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13345 : BoxMarginAt BoxTrial.VBox13345.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox13345.whole_ok BoxTrial.VBox13345.node_checks (by decide +kernel)
theorem marginK_13345 : BoxMarginAt BoxTrial.VBox13345.target (floorOfK 4000 13345 BoxTrial.VBox13345.target) :=
  boxMarginAt_mono marginAt_13345 (by decide +kernel)
open private BoxTrial.VBox13346.whole_ok BoxTrial.VBox13346.node_checks BoxTrial.VBox13346.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13346
/-- archive line 13346: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13346 : BoxMarginAt BoxTrial.VBox13346.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13346.whole_ok BoxTrial.VBox13346.node_checks (by decide +kernel)
theorem marginK_13346 : BoxMarginAt BoxTrial.VBox13346.target (floorOfK 4000 13346 BoxTrial.VBox13346.target) :=
  boxMarginAt_mono marginAt_13346 (by decide +kernel)
open private BoxTrial.VBox13348.whole_ok BoxTrial.VBox13348.node_checks BoxTrial.VBox13348.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13348
/-- archive line 13348: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13348 : BoxMarginAt BoxTrial.VBox13348.target (3/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox13348.whole_ok BoxTrial.VBox13348.node_checks (by decide +kernel)
theorem marginK_13348 : BoxMarginAt BoxTrial.VBox13348.target (floorOfK 4000 13348 BoxTrial.VBox13348.target) :=
  boxMarginAt_mono marginAt_13348 (by decide +kernel)
open private BoxTrial.VBox13349.whole_ok BoxTrial.VBox13349.node_checks BoxTrial.VBox13349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13349
/-- archive line 13349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13349 : BoxMarginAt BoxTrial.VBox13349.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13349.whole_ok BoxTrial.VBox13349.node_checks (by decide +kernel)
theorem marginK_13349 : BoxMarginAt BoxTrial.VBox13349.target (floorOfK 4000 13349 BoxTrial.VBox13349.target) :=
  boxMarginAt_mono marginAt_13349 (by decide +kernel)
open private BoxTrial.VBox13352.whole_ok BoxTrial.VBox13352.node_checks BoxTrial.VBox13352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13352
/-- archive line 13352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13352 : BoxMarginAt BoxTrial.VBox13352.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13352.whole_ok BoxTrial.VBox13352.node_checks (by decide +kernel)
theorem marginK_13352 : BoxMarginAt BoxTrial.VBox13352.target (floorOfK 4000 13352 BoxTrial.VBox13352.target) :=
  boxMarginAt_mono marginAt_13352 (by decide +kernel)
open private BoxTrial.VBox13353.whole_ok BoxTrial.VBox13353.node_checks BoxTrial.VBox13353.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13353
/-- archive line 13353: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13353 : BoxMarginAt BoxTrial.VBox13353.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13353.whole_ok BoxTrial.VBox13353.node_checks (by decide +kernel)
theorem marginK_13353 : BoxMarginAt BoxTrial.VBox13353.target (floorOfK 4000 13353 BoxTrial.VBox13353.target) :=
  boxMarginAt_mono marginAt_13353 (by decide +kernel)
open private BoxTrial.VBox13355.whole_ok BoxTrial.VBox13355.node_checks BoxTrial.VBox13355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13355
/-- archive line 13355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13355 : BoxMarginAt BoxTrial.VBox13355.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13355.whole_ok BoxTrial.VBox13355.node_checks (by decide +kernel)
theorem marginK_13355 : BoxMarginAt BoxTrial.VBox13355.target (floorOfK 4000 13355 BoxTrial.VBox13355.target) :=
  boxMarginAt_mono marginAt_13355 (by decide +kernel)
open private BoxTrial.VBox13361.whole_ok BoxTrial.VBox13361.node_checks BoxTrial.VBox13361.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13361
/-- archive line 13361: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13361 : BoxMarginAt BoxTrial.VBox13361.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13361.whole_ok BoxTrial.VBox13361.node_checks (by decide +kernel)
theorem marginK_13361 : BoxMarginAt BoxTrial.VBox13361.target (floorOfK 4000 13361 BoxTrial.VBox13361.target) :=
  boxMarginAt_mono marginAt_13361 (by decide +kernel)
open private BoxTrial.VBox13363.whole_ok BoxTrial.VBox13363.node_checks BoxTrial.VBox13363.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13363
/-- archive line 13363: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13363 : BoxMarginAt BoxTrial.VBox13363.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox13363.whole_ok BoxTrial.VBox13363.node_checks (by decide +kernel)
theorem marginK_13363 : BoxMarginAt BoxTrial.VBox13363.target (floorOfK 4000 13363 BoxTrial.VBox13363.target) :=
  boxMarginAt_mono marginAt_13363 (by decide +kernel)
open private BoxTrial.VBox13364.whole_ok BoxTrial.VBox13364.node_checks BoxTrial.VBox13364.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13364
/-- archive line 13364: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13364 : BoxMarginAt BoxTrial.VBox13364.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13364.whole_ok BoxTrial.VBox13364.node_checks (by decide +kernel)
theorem marginK_13364 : BoxMarginAt BoxTrial.VBox13364.target (floorOfK 4000 13364 BoxTrial.VBox13364.target) :=
  boxMarginAt_mono marginAt_13364 (by decide +kernel)
open private BoxTrial.VBox13366.whole_ok BoxTrial.VBox13366.node_checks BoxTrial.VBox13366.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13366
/-- archive line 13366: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13366 : BoxMarginAt BoxTrial.VBox13366.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13366.whole_ok BoxTrial.VBox13366.node_checks (by decide +kernel)
theorem marginK_13366 : BoxMarginAt BoxTrial.VBox13366.target (floorOfK 4000 13366 BoxTrial.VBox13366.target) :=
  boxMarginAt_mono marginAt_13366 (by decide +kernel)
open private BoxTrial.VBox13368.whole_ok BoxTrial.VBox13368.node_checks BoxTrial.VBox13368.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13368
/-- archive line 13368: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13368 : BoxMarginAt BoxTrial.VBox13368.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13368.whole_ok BoxTrial.VBox13368.node_checks (by decide +kernel)
theorem marginK_13368 : BoxMarginAt BoxTrial.VBox13368.target (floorOfK 4000 13368 BoxTrial.VBox13368.target) :=
  boxMarginAt_mono marginAt_13368 (by decide +kernel)
open private BoxTrial.VBox13369.whole_ok BoxTrial.VBox13369.node_checks BoxTrial.VBox13369.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13369
/-- archive line 13369: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13369 : BoxMarginAt BoxTrial.VBox13369.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13369.whole_ok BoxTrial.VBox13369.node_checks (by decide +kernel)
theorem marginK_13369 : BoxMarginAt BoxTrial.VBox13369.target (floorOfK 4000 13369 BoxTrial.VBox13369.target) :=
  boxMarginAt_mono marginAt_13369 (by decide +kernel)
open private BoxTrial.VBox13372.whole_ok BoxTrial.VBox13372.node_checks BoxTrial.VBox13372.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13372
/-- archive line 13372: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13372 : BoxMarginAt BoxTrial.VBox13372.target (1/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13372.whole_ok BoxTrial.VBox13372.node_checks (by decide +kernel)
theorem marginK_13372 : BoxMarginAt BoxTrial.VBox13372.target (floorOfK 4000 13372 BoxTrial.VBox13372.target) :=
  boxMarginAt_mono marginAt_13372 (by decide +kernel)
open private BoxTrial.VBox13374.whole_ok BoxTrial.VBox13374.node_checks BoxTrial.VBox13374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13374
/-- archive line 13374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13374 : BoxMarginAt BoxTrial.VBox13374.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13374.whole_ok BoxTrial.VBox13374.node_checks (by decide +kernel)
theorem marginK_13374 : BoxMarginAt BoxTrial.VBox13374.target (floorOfK 4000 13374 BoxTrial.VBox13374.target) :=
  boxMarginAt_mono marginAt_13374 (by decide +kernel)
open private BoxTrial.VBox13376.whole_ok BoxTrial.VBox13376.node_checks BoxTrial.VBox13376.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13376
/-- archive line 13376: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13376 : BoxMarginAt BoxTrial.VBox13376.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13376.whole_ok BoxTrial.VBox13376.node_checks (by decide +kernel)
theorem marginK_13376 : BoxMarginAt BoxTrial.VBox13376.target (floorOfK 4000 13376 BoxTrial.VBox13376.target) :=
  boxMarginAt_mono marginAt_13376 (by decide +kernel)
open private BoxTrial.VBox13377.whole_ok BoxTrial.VBox13377.node_checks BoxTrial.VBox13377.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13377
/-- archive line 13377: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13377 : BoxMarginAt BoxTrial.VBox13377.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13377.whole_ok BoxTrial.VBox13377.node_checks (by decide +kernel)
theorem marginK_13377 : BoxMarginAt BoxTrial.VBox13377.target (floorOfK 4000 13377 BoxTrial.VBox13377.target) :=
  boxMarginAt_mono marginAt_13377 (by decide +kernel)
open private BoxTrial.VBox13380.whole_ok BoxTrial.VBox13380.node_checks BoxTrial.VBox13380.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13380
/-- archive line 13380: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13380 : BoxMarginAt BoxTrial.VBox13380.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13380.whole_ok BoxTrial.VBox13380.node_checks (by decide +kernel)
theorem marginK_13380 : BoxMarginAt BoxTrial.VBox13380.target (floorOfK 4000 13380 BoxTrial.VBox13380.target) :=
  boxMarginAt_mono marginAt_13380 (by decide +kernel)
open private BoxTrial.VBox13381.whole_ok BoxTrial.VBox13381.node_checks BoxTrial.VBox13381.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13381
/-- archive line 13381: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13381 : BoxMarginAt BoxTrial.VBox13381.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13381.whole_ok BoxTrial.VBox13381.node_checks (by decide +kernel)
theorem marginK_13381 : BoxMarginAt BoxTrial.VBox13381.target (floorOfK 4000 13381 BoxTrial.VBox13381.target) :=
  boxMarginAt_mono marginAt_13381 (by decide +kernel)
open private BoxTrial.VBox13387.whole_ok BoxTrial.VBox13387.node_checks BoxTrial.VBox13387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13387
/-- archive line 13387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13387 : BoxMarginAt BoxTrial.VBox13387.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13387.whole_ok BoxTrial.VBox13387.node_checks (by decide +kernel)
theorem marginK_13387 : BoxMarginAt BoxTrial.VBox13387.target (floorOfK 4000 13387 BoxTrial.VBox13387.target) :=
  boxMarginAt_mono marginAt_13387 (by decide +kernel)
open private BoxTrial.VBox13388.whole_ok BoxTrial.VBox13388.node_checks BoxTrial.VBox13388.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13388
/-- archive line 13388: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13388 : BoxMarginAt BoxTrial.VBox13388.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13388.whole_ok BoxTrial.VBox13388.node_checks (by decide +kernel)
theorem marginK_13388 : BoxMarginAt BoxTrial.VBox13388.target (floorOfK 4000 13388 BoxTrial.VBox13388.target) :=
  boxMarginAt_mono marginAt_13388 (by decide +kernel)
open private BoxTrial.VBox13397.whole_ok BoxTrial.VBox13397.node_checks BoxTrial.VBox13397.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13397
/-- archive line 13397: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13397 : BoxMarginAt BoxTrial.VBox13397.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13397.whole_ok BoxTrial.VBox13397.node_checks (by decide +kernel)
theorem marginK_13397 : BoxMarginAt BoxTrial.VBox13397.target (floorOfK 4000 13397 BoxTrial.VBox13397.target) :=
  boxMarginAt_mono marginAt_13397 (by decide +kernel)
open private BoxTrial.VBox13398.whole_ok BoxTrial.VBox13398.node_checks BoxTrial.VBox13398.lower from PerBoxGainProof.Enclosures.ValueBoxes.R13.VBox13398
/-- archive line 13398: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_13398 : BoxMarginAt BoxTrial.VBox13398.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox13398.whole_ok BoxTrial.VBox13398.node_checks (by decide +kernel)
theorem marginK_13398 : BoxMarginAt BoxTrial.VBox13398.target (floorOfK 4000 13398 BoxTrial.VBox13398.target) :=
  boxMarginAt_mono marginAt_13398 (by decide +kernel)
end BoxTrial.VAt_c091
