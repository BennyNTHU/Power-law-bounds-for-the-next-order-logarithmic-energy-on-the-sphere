import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9262
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9266
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9267
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9269
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9270
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9276
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9277
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9279
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9280
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9283
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9286
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9291
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9294
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9306
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9307
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9309
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9310
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9313
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9319
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9327
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9328
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9330
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9331
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9345
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9346
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9348
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9349
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9352
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9353
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9355
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9356
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9360
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9361
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9363
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9365
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9366
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9369
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9370
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9373
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9374
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9380
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9383
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9384
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9386
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9387
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9390
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9391
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9394
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9397
import PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9402
namespace BoxTrial.VAt_c067
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox9262.whole_ok BoxTrial.VBox9262.node_checks BoxTrial.VBox9262.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9262
/-- archive line 9262: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9262 : BoxMarginAt BoxTrial.VBox9262.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9262.whole_ok BoxTrial.VBox9262.node_checks (by decide +kernel)
theorem marginK_9262 : BoxMarginAt BoxTrial.VBox9262.target (floorOfK 4000 9262 BoxTrial.VBox9262.target) :=
  boxMarginAt_mono marginAt_9262 (by decide +kernel)
open private BoxTrial.VBox9266.whole_ok BoxTrial.VBox9266.node_checks BoxTrial.VBox9266.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9266
/-- archive line 9266: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9266 : BoxMarginAt BoxTrial.VBox9266.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9266.whole_ok BoxTrial.VBox9266.node_checks (by decide +kernel)
theorem marginK_9266 : BoxMarginAt BoxTrial.VBox9266.target (floorOfK 4000 9266 BoxTrial.VBox9266.target) :=
  boxMarginAt_mono marginAt_9266 (by decide +kernel)
open private BoxTrial.VBox9267.whole_ok BoxTrial.VBox9267.node_checks BoxTrial.VBox9267.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9267
/-- archive line 9267: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9267 : BoxMarginAt BoxTrial.VBox9267.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9267.whole_ok BoxTrial.VBox9267.node_checks (by decide +kernel)
theorem marginK_9267 : BoxMarginAt BoxTrial.VBox9267.target (floorOfK 4000 9267 BoxTrial.VBox9267.target) :=
  boxMarginAt_mono marginAt_9267 (by decide +kernel)
open private BoxTrial.VBox9269.whole_ok BoxTrial.VBox9269.node_checks BoxTrial.VBox9269.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9269
/-- archive line 9269: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9269 : BoxMarginAt BoxTrial.VBox9269.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9269.whole_ok BoxTrial.VBox9269.node_checks (by decide +kernel)
theorem marginK_9269 : BoxMarginAt BoxTrial.VBox9269.target (floorOfK 4000 9269 BoxTrial.VBox9269.target) :=
  boxMarginAt_mono marginAt_9269 (by decide +kernel)
open private BoxTrial.VBox9270.whole_ok BoxTrial.VBox9270.node_checks BoxTrial.VBox9270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9270
/-- archive line 9270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9270 : BoxMarginAt BoxTrial.VBox9270.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9270.whole_ok BoxTrial.VBox9270.node_checks (by decide +kernel)
theorem marginK_9270 : BoxMarginAt BoxTrial.VBox9270.target (floorOfK 4000 9270 BoxTrial.VBox9270.target) :=
  boxMarginAt_mono marginAt_9270 (by decide +kernel)
open private BoxTrial.VBox9276.whole_ok BoxTrial.VBox9276.node_checks BoxTrial.VBox9276.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9276
/-- archive line 9276: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9276 : BoxMarginAt BoxTrial.VBox9276.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9276.whole_ok BoxTrial.VBox9276.node_checks (by decide +kernel)
theorem marginK_9276 : BoxMarginAt BoxTrial.VBox9276.target (floorOfK 4000 9276 BoxTrial.VBox9276.target) :=
  boxMarginAt_mono marginAt_9276 (by decide +kernel)
open private BoxTrial.VBox9277.whole_ok BoxTrial.VBox9277.node_checks BoxTrial.VBox9277.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9277
/-- archive line 9277: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9277 : BoxMarginAt BoxTrial.VBox9277.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9277.whole_ok BoxTrial.VBox9277.node_checks (by decide +kernel)
theorem marginK_9277 : BoxMarginAt BoxTrial.VBox9277.target (floorOfK 4000 9277 BoxTrial.VBox9277.target) :=
  boxMarginAt_mono marginAt_9277 (by decide +kernel)
open private BoxTrial.VBox9279.whole_ok BoxTrial.VBox9279.node_checks BoxTrial.VBox9279.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9279
/-- archive line 9279: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9279 : BoxMarginAt BoxTrial.VBox9279.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9279.whole_ok BoxTrial.VBox9279.node_checks (by decide +kernel)
theorem marginK_9279 : BoxMarginAt BoxTrial.VBox9279.target (floorOfK 4000 9279 BoxTrial.VBox9279.target) :=
  boxMarginAt_mono marginAt_9279 (by decide +kernel)
open private BoxTrial.VBox9280.whole_ok BoxTrial.VBox9280.node_checks BoxTrial.VBox9280.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9280
/-- archive line 9280: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9280 : BoxMarginAt BoxTrial.VBox9280.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9280.whole_ok BoxTrial.VBox9280.node_checks (by decide +kernel)
theorem marginK_9280 : BoxMarginAt BoxTrial.VBox9280.target (floorOfK 4000 9280 BoxTrial.VBox9280.target) :=
  boxMarginAt_mono marginAt_9280 (by decide +kernel)
open private BoxTrial.VBox9283.whole_ok BoxTrial.VBox9283.node_checks BoxTrial.VBox9283.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9283
/-- archive line 9283: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9283 : BoxMarginAt BoxTrial.VBox9283.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9283.whole_ok BoxTrial.VBox9283.node_checks (by decide +kernel)
theorem marginK_9283 : BoxMarginAt BoxTrial.VBox9283.target (floorOfK 4000 9283 BoxTrial.VBox9283.target) :=
  boxMarginAt_mono marginAt_9283 (by decide +kernel)
open private BoxTrial.VBox9286.whole_ok BoxTrial.VBox9286.node_checks BoxTrial.VBox9286.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9286
/-- archive line 9286: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9286 : BoxMarginAt BoxTrial.VBox9286.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9286.whole_ok BoxTrial.VBox9286.node_checks (by decide +kernel)
theorem marginK_9286 : BoxMarginAt BoxTrial.VBox9286.target (floorOfK 4000 9286 BoxTrial.VBox9286.target) :=
  boxMarginAt_mono marginAt_9286 (by decide +kernel)
open private BoxTrial.VBox9291.whole_ok BoxTrial.VBox9291.node_checks BoxTrial.VBox9291.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9291
/-- archive line 9291: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9291 : BoxMarginAt BoxTrial.VBox9291.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9291.whole_ok BoxTrial.VBox9291.node_checks (by decide +kernel)
theorem marginK_9291 : BoxMarginAt BoxTrial.VBox9291.target (floorOfK 4000 9291 BoxTrial.VBox9291.target) :=
  boxMarginAt_mono marginAt_9291 (by decide +kernel)
open private BoxTrial.VBox9294.whole_ok BoxTrial.VBox9294.node_checks BoxTrial.VBox9294.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9294
/-- archive line 9294: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9294 : BoxMarginAt BoxTrial.VBox9294.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9294.whole_ok BoxTrial.VBox9294.node_checks (by decide +kernel)
theorem marginK_9294 : BoxMarginAt BoxTrial.VBox9294.target (floorOfK 4000 9294 BoxTrial.VBox9294.target) :=
  boxMarginAt_mono marginAt_9294 (by decide +kernel)
open private BoxTrial.VBox9306.whole_ok BoxTrial.VBox9306.node_checks BoxTrial.VBox9306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9306
/-- archive line 9306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9306 : BoxMarginAt BoxTrial.VBox9306.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9306.whole_ok BoxTrial.VBox9306.node_checks (by decide +kernel)
theorem marginK_9306 : BoxMarginAt BoxTrial.VBox9306.target (floorOfK 4000 9306 BoxTrial.VBox9306.target) :=
  boxMarginAt_mono marginAt_9306 (by decide +kernel)
open private BoxTrial.VBox9307.whole_ok BoxTrial.VBox9307.node_checks BoxTrial.VBox9307.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9307
/-- archive line 9307: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9307 : BoxMarginAt BoxTrial.VBox9307.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9307.whole_ok BoxTrial.VBox9307.node_checks (by decide +kernel)
theorem marginK_9307 : BoxMarginAt BoxTrial.VBox9307.target (floorOfK 4000 9307 BoxTrial.VBox9307.target) :=
  boxMarginAt_mono marginAt_9307 (by decide +kernel)
open private BoxTrial.VBox9309.whole_ok BoxTrial.VBox9309.node_checks BoxTrial.VBox9309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9309
/-- archive line 9309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9309 : BoxMarginAt BoxTrial.VBox9309.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9309.whole_ok BoxTrial.VBox9309.node_checks (by decide +kernel)
theorem marginK_9309 : BoxMarginAt BoxTrial.VBox9309.target (floorOfK 4000 9309 BoxTrial.VBox9309.target) :=
  boxMarginAt_mono marginAt_9309 (by decide +kernel)
open private BoxTrial.VBox9310.whole_ok BoxTrial.VBox9310.node_checks BoxTrial.VBox9310.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9310
/-- archive line 9310: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9310 : BoxMarginAt BoxTrial.VBox9310.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9310.whole_ok BoxTrial.VBox9310.node_checks (by decide +kernel)
theorem marginK_9310 : BoxMarginAt BoxTrial.VBox9310.target (floorOfK 4000 9310 BoxTrial.VBox9310.target) :=
  boxMarginAt_mono marginAt_9310 (by decide +kernel)
open private BoxTrial.VBox9313.whole_ok BoxTrial.VBox9313.node_checks BoxTrial.VBox9313.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9313
/-- archive line 9313: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9313 : BoxMarginAt BoxTrial.VBox9313.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9313.whole_ok BoxTrial.VBox9313.node_checks (by decide +kernel)
theorem marginK_9313 : BoxMarginAt BoxTrial.VBox9313.target (floorOfK 4000 9313 BoxTrial.VBox9313.target) :=
  boxMarginAt_mono marginAt_9313 (by decide +kernel)
open private BoxTrial.VBox9319.whole_ok BoxTrial.VBox9319.node_checks BoxTrial.VBox9319.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9319
/-- archive line 9319: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9319 : BoxMarginAt BoxTrial.VBox9319.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9319.whole_ok BoxTrial.VBox9319.node_checks (by decide +kernel)
theorem marginK_9319 : BoxMarginAt BoxTrial.VBox9319.target (floorOfK 4000 9319 BoxTrial.VBox9319.target) :=
  boxMarginAt_mono marginAt_9319 (by decide +kernel)
open private BoxTrial.VBox9327.whole_ok BoxTrial.VBox9327.node_checks BoxTrial.VBox9327.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9327
/-- archive line 9327: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9327 : BoxMarginAt BoxTrial.VBox9327.target (3/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9327.whole_ok BoxTrial.VBox9327.node_checks (by decide +kernel)
theorem marginK_9327 : BoxMarginAt BoxTrial.VBox9327.target (floorOfK 4000 9327 BoxTrial.VBox9327.target) :=
  boxMarginAt_mono marginAt_9327 (by decide +kernel)
open private BoxTrial.VBox9328.whole_ok BoxTrial.VBox9328.node_checks BoxTrial.VBox9328.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9328
/-- archive line 9328: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9328 : BoxMarginAt BoxTrial.VBox9328.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9328.whole_ok BoxTrial.VBox9328.node_checks (by decide +kernel)
theorem marginK_9328 : BoxMarginAt BoxTrial.VBox9328.target (floorOfK 4000 9328 BoxTrial.VBox9328.target) :=
  boxMarginAt_mono marginAt_9328 (by decide +kernel)
open private BoxTrial.VBox9330.whole_ok BoxTrial.VBox9330.node_checks BoxTrial.VBox9330.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9330
/-- archive line 9330: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9330 : BoxMarginAt BoxTrial.VBox9330.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9330.whole_ok BoxTrial.VBox9330.node_checks (by decide +kernel)
theorem marginK_9330 : BoxMarginAt BoxTrial.VBox9330.target (floorOfK 4000 9330 BoxTrial.VBox9330.target) :=
  boxMarginAt_mono marginAt_9330 (by decide +kernel)
open private BoxTrial.VBox9331.whole_ok BoxTrial.VBox9331.node_checks BoxTrial.VBox9331.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9331
/-- archive line 9331: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9331 : BoxMarginAt BoxTrial.VBox9331.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9331.whole_ok BoxTrial.VBox9331.node_checks (by decide +kernel)
theorem marginK_9331 : BoxMarginAt BoxTrial.VBox9331.target (floorOfK 4000 9331 BoxTrial.VBox9331.target) :=
  boxMarginAt_mono marginAt_9331 (by decide +kernel)
open private BoxTrial.VBox9345.whole_ok BoxTrial.VBox9345.node_checks BoxTrial.VBox9345.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9345
/-- archive line 9345: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9345 : BoxMarginAt BoxTrial.VBox9345.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9345.whole_ok BoxTrial.VBox9345.node_checks (by decide +kernel)
theorem marginK_9345 : BoxMarginAt BoxTrial.VBox9345.target (floorOfK 4000 9345 BoxTrial.VBox9345.target) :=
  boxMarginAt_mono marginAt_9345 (by decide +kernel)
open private BoxTrial.VBox9346.whole_ok BoxTrial.VBox9346.node_checks BoxTrial.VBox9346.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9346
/-- archive line 9346: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9346 : BoxMarginAt BoxTrial.VBox9346.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9346.whole_ok BoxTrial.VBox9346.node_checks (by decide +kernel)
theorem marginK_9346 : BoxMarginAt BoxTrial.VBox9346.target (floorOfK 4000 9346 BoxTrial.VBox9346.target) :=
  boxMarginAt_mono marginAt_9346 (by decide +kernel)
open private BoxTrial.VBox9348.whole_ok BoxTrial.VBox9348.node_checks BoxTrial.VBox9348.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9348
/-- archive line 9348: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9348 : BoxMarginAt BoxTrial.VBox9348.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9348.whole_ok BoxTrial.VBox9348.node_checks (by decide +kernel)
theorem marginK_9348 : BoxMarginAt BoxTrial.VBox9348.target (floorOfK 4000 9348 BoxTrial.VBox9348.target) :=
  boxMarginAt_mono marginAt_9348 (by decide +kernel)
open private BoxTrial.VBox9349.whole_ok BoxTrial.VBox9349.node_checks BoxTrial.VBox9349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9349
/-- archive line 9349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9349 : BoxMarginAt BoxTrial.VBox9349.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9349.whole_ok BoxTrial.VBox9349.node_checks (by decide +kernel)
theorem marginK_9349 : BoxMarginAt BoxTrial.VBox9349.target (floorOfK 4000 9349 BoxTrial.VBox9349.target) :=
  boxMarginAt_mono marginAt_9349 (by decide +kernel)
open private BoxTrial.VBox9352.whole_ok BoxTrial.VBox9352.node_checks BoxTrial.VBox9352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9352
/-- archive line 9352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9352 : BoxMarginAt BoxTrial.VBox9352.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox9352.whole_ok BoxTrial.VBox9352.node_checks (by decide +kernel)
theorem marginK_9352 : BoxMarginAt BoxTrial.VBox9352.target (floorOfK 4000 9352 BoxTrial.VBox9352.target) :=
  boxMarginAt_mono marginAt_9352 (by decide +kernel)
open private BoxTrial.VBox9353.whole_ok BoxTrial.VBox9353.node_checks BoxTrial.VBox9353.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9353
/-- archive line 9353: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9353 : BoxMarginAt BoxTrial.VBox9353.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9353.whole_ok BoxTrial.VBox9353.node_checks (by decide +kernel)
theorem marginK_9353 : BoxMarginAt BoxTrial.VBox9353.target (floorOfK 4000 9353 BoxTrial.VBox9353.target) :=
  boxMarginAt_mono marginAt_9353 (by decide +kernel)
open private BoxTrial.VBox9355.whole_ok BoxTrial.VBox9355.node_checks BoxTrial.VBox9355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9355
/-- archive line 9355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9355 : BoxMarginAt BoxTrial.VBox9355.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9355.whole_ok BoxTrial.VBox9355.node_checks (by decide +kernel)
theorem marginK_9355 : BoxMarginAt BoxTrial.VBox9355.target (floorOfK 4000 9355 BoxTrial.VBox9355.target) :=
  boxMarginAt_mono marginAt_9355 (by decide +kernel)
open private BoxTrial.VBox9356.whole_ok BoxTrial.VBox9356.node_checks BoxTrial.VBox9356.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9356
/-- archive line 9356: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9356 : BoxMarginAt BoxTrial.VBox9356.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9356.whole_ok BoxTrial.VBox9356.node_checks (by decide +kernel)
theorem marginK_9356 : BoxMarginAt BoxTrial.VBox9356.target (floorOfK 4000 9356 BoxTrial.VBox9356.target) :=
  boxMarginAt_mono marginAt_9356 (by decide +kernel)
open private BoxTrial.VBox9360.whole_ok BoxTrial.VBox9360.node_checks BoxTrial.VBox9360.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9360
/-- archive line 9360: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9360 : BoxMarginAt BoxTrial.VBox9360.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9360.whole_ok BoxTrial.VBox9360.node_checks (by decide +kernel)
theorem marginK_9360 : BoxMarginAt BoxTrial.VBox9360.target (floorOfK 4000 9360 BoxTrial.VBox9360.target) :=
  boxMarginAt_mono marginAt_9360 (by decide +kernel)
open private BoxTrial.VBox9361.whole_ok BoxTrial.VBox9361.node_checks BoxTrial.VBox9361.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9361
/-- archive line 9361: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9361 : BoxMarginAt BoxTrial.VBox9361.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9361.whole_ok BoxTrial.VBox9361.node_checks (by decide +kernel)
theorem marginK_9361 : BoxMarginAt BoxTrial.VBox9361.target (floorOfK 4000 9361 BoxTrial.VBox9361.target) :=
  boxMarginAt_mono marginAt_9361 (by decide +kernel)
open private BoxTrial.VBox9363.whole_ok BoxTrial.VBox9363.node_checks BoxTrial.VBox9363.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9363
/-- archive line 9363: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9363 : BoxMarginAt BoxTrial.VBox9363.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9363.whole_ok BoxTrial.VBox9363.node_checks (by decide +kernel)
theorem marginK_9363 : BoxMarginAt BoxTrial.VBox9363.target (floorOfK 4000 9363 BoxTrial.VBox9363.target) :=
  boxMarginAt_mono marginAt_9363 (by decide +kernel)
open private BoxTrial.VBox9365.whole_ok BoxTrial.VBox9365.node_checks BoxTrial.VBox9365.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9365
/-- archive line 9365: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9365 : BoxMarginAt BoxTrial.VBox9365.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9365.whole_ok BoxTrial.VBox9365.node_checks (by decide +kernel)
theorem marginK_9365 : BoxMarginAt BoxTrial.VBox9365.target (floorOfK 4000 9365 BoxTrial.VBox9365.target) :=
  boxMarginAt_mono marginAt_9365 (by decide +kernel)
open private BoxTrial.VBox9366.whole_ok BoxTrial.VBox9366.node_checks BoxTrial.VBox9366.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9366
/-- archive line 9366: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9366 : BoxMarginAt BoxTrial.VBox9366.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9366.whole_ok BoxTrial.VBox9366.node_checks (by decide +kernel)
theorem marginK_9366 : BoxMarginAt BoxTrial.VBox9366.target (floorOfK 4000 9366 BoxTrial.VBox9366.target) :=
  boxMarginAt_mono marginAt_9366 (by decide +kernel)
open private BoxTrial.VBox9369.whole_ok BoxTrial.VBox9369.node_checks BoxTrial.VBox9369.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9369
/-- archive line 9369: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9369 : BoxMarginAt BoxTrial.VBox9369.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9369.whole_ok BoxTrial.VBox9369.node_checks (by decide +kernel)
theorem marginK_9369 : BoxMarginAt BoxTrial.VBox9369.target (floorOfK 4000 9369 BoxTrial.VBox9369.target) :=
  boxMarginAt_mono marginAt_9369 (by decide +kernel)
open private BoxTrial.VBox9370.whole_ok BoxTrial.VBox9370.node_checks BoxTrial.VBox9370.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9370
/-- archive line 9370: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9370 : BoxMarginAt BoxTrial.VBox9370.target (99/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9370.whole_ok BoxTrial.VBox9370.node_checks (by decide +kernel)
theorem marginK_9370 : BoxMarginAt BoxTrial.VBox9370.target (floorOfK 4000 9370 BoxTrial.VBox9370.target) :=
  boxMarginAt_mono marginAt_9370 (by decide +kernel)
open private BoxTrial.VBox9373.whole_ok BoxTrial.VBox9373.node_checks BoxTrial.VBox9373.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9373
/-- archive line 9373: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9373 : BoxMarginAt BoxTrial.VBox9373.target (93/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9373.whole_ok BoxTrial.VBox9373.node_checks (by decide +kernel)
theorem marginK_9373 : BoxMarginAt BoxTrial.VBox9373.target (floorOfK 4000 9373 BoxTrial.VBox9373.target) :=
  boxMarginAt_mono marginAt_9373 (by decide +kernel)
open private BoxTrial.VBox9374.whole_ok BoxTrial.VBox9374.node_checks BoxTrial.VBox9374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9374
/-- archive line 9374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9374 : BoxMarginAt BoxTrial.VBox9374.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9374.whole_ok BoxTrial.VBox9374.node_checks (by decide +kernel)
theorem marginK_9374 : BoxMarginAt BoxTrial.VBox9374.target (floorOfK 4000 9374 BoxTrial.VBox9374.target) :=
  boxMarginAt_mono marginAt_9374 (by decide +kernel)
open private BoxTrial.VBox9380.whole_ok BoxTrial.VBox9380.node_checks BoxTrial.VBox9380.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9380
/-- archive line 9380: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9380 : BoxMarginAt BoxTrial.VBox9380.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9380.whole_ok BoxTrial.VBox9380.node_checks (by decide +kernel)
theorem marginK_9380 : BoxMarginAt BoxTrial.VBox9380.target (floorOfK 4000 9380 BoxTrial.VBox9380.target) :=
  boxMarginAt_mono marginAt_9380 (by decide +kernel)
open private BoxTrial.VBox9383.whole_ok BoxTrial.VBox9383.node_checks BoxTrial.VBox9383.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9383
/-- archive line 9383: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9383 : BoxMarginAt BoxTrial.VBox9383.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9383.whole_ok BoxTrial.VBox9383.node_checks (by decide +kernel)
theorem marginK_9383 : BoxMarginAt BoxTrial.VBox9383.target (floorOfK 4000 9383 BoxTrial.VBox9383.target) :=
  boxMarginAt_mono marginAt_9383 (by decide +kernel)
open private BoxTrial.VBox9384.whole_ok BoxTrial.VBox9384.node_checks BoxTrial.VBox9384.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9384
/-- archive line 9384: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9384 : BoxMarginAt BoxTrial.VBox9384.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9384.whole_ok BoxTrial.VBox9384.node_checks (by decide +kernel)
theorem marginK_9384 : BoxMarginAt BoxTrial.VBox9384.target (floorOfK 4000 9384 BoxTrial.VBox9384.target) :=
  boxMarginAt_mono marginAt_9384 (by decide +kernel)
open private BoxTrial.VBox9386.whole_ok BoxTrial.VBox9386.node_checks BoxTrial.VBox9386.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9386
/-- archive line 9386: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9386 : BoxMarginAt BoxTrial.VBox9386.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9386.whole_ok BoxTrial.VBox9386.node_checks (by decide +kernel)
theorem marginK_9386 : BoxMarginAt BoxTrial.VBox9386.target (floorOfK 4000 9386 BoxTrial.VBox9386.target) :=
  boxMarginAt_mono marginAt_9386 (by decide +kernel)
open private BoxTrial.VBox9387.whole_ok BoxTrial.VBox9387.node_checks BoxTrial.VBox9387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9387
/-- archive line 9387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9387 : BoxMarginAt BoxTrial.VBox9387.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9387.whole_ok BoxTrial.VBox9387.node_checks (by decide +kernel)
theorem marginK_9387 : BoxMarginAt BoxTrial.VBox9387.target (floorOfK 4000 9387 BoxTrial.VBox9387.target) :=
  boxMarginAt_mono marginAt_9387 (by decide +kernel)
open private BoxTrial.VBox9390.whole_ok BoxTrial.VBox9390.node_checks BoxTrial.VBox9390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9390
/-- archive line 9390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9390 : BoxMarginAt BoxTrial.VBox9390.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox9390.whole_ok BoxTrial.VBox9390.node_checks (by decide +kernel)
theorem marginK_9390 : BoxMarginAt BoxTrial.VBox9390.target (floorOfK 4000 9390 BoxTrial.VBox9390.target) :=
  boxMarginAt_mono marginAt_9390 (by decide +kernel)
open private BoxTrial.VBox9391.whole_ok BoxTrial.VBox9391.node_checks BoxTrial.VBox9391.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9391
/-- archive line 9391: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9391 : BoxMarginAt BoxTrial.VBox9391.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9391.whole_ok BoxTrial.VBox9391.node_checks (by decide +kernel)
theorem marginK_9391 : BoxMarginAt BoxTrial.VBox9391.target (floorOfK 4000 9391 BoxTrial.VBox9391.target) :=
  boxMarginAt_mono marginAt_9391 (by decide +kernel)
open private BoxTrial.VBox9394.whole_ok BoxTrial.VBox9394.node_checks BoxTrial.VBox9394.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9394
/-- archive line 9394: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9394 : BoxMarginAt BoxTrial.VBox9394.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9394.whole_ok BoxTrial.VBox9394.node_checks (by decide +kernel)
theorem marginK_9394 : BoxMarginAt BoxTrial.VBox9394.target (floorOfK 4000 9394 BoxTrial.VBox9394.target) :=
  boxMarginAt_mono marginAt_9394 (by decide +kernel)
open private BoxTrial.VBox9397.whole_ok BoxTrial.VBox9397.node_checks BoxTrial.VBox9397.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9397
/-- archive line 9397: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9397 : BoxMarginAt BoxTrial.VBox9397.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox9397.whole_ok BoxTrial.VBox9397.node_checks (by decide +kernel)
theorem marginK_9397 : BoxMarginAt BoxTrial.VBox9397.target (floorOfK 4000 9397 BoxTrial.VBox9397.target) :=
  boxMarginAt_mono marginAt_9397 (by decide +kernel)
open private BoxTrial.VBox9402.whole_ok BoxTrial.VBox9402.node_checks BoxTrial.VBox9402.lower from PerBoxGainProof.Enclosures.ValueBoxes.R09.VBox9402
/-- archive line 9402: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_9402 : BoxMarginAt BoxTrial.VBox9402.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox9402.whole_ok BoxTrial.VBox9402.node_checks (by decide +kernel)
theorem marginK_9402 : BoxMarginAt BoxTrial.VBox9402.target (floorOfK 4000 9402 BoxTrial.VBox9402.target) :=
  boxMarginAt_mono marginAt_9402 (by decide +kernel)
end BoxTrial.VAt_c067
