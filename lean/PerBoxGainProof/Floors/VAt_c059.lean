import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8247
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8248
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8254
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8256
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8257
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8259
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8261
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8262
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8266
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8267
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8269
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8270
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8273
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8274
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8276
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8278
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8279
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8284
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8285
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8287
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8288
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8291
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8292
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8294
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8295
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8299
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8301
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8302
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8304
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8306
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8308
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8309
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8312
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8314
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8317
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8320
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8321
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8323
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8324
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8329
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8331
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8332
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8335
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8336
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8338
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8339
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8343
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8344
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8346
import PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8348
namespace BoxTrial.VAt_c059
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox8247.whole_ok BoxTrial.VBox8247.node_checks BoxTrial.VBox8247.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8247
/-- archive line 8247: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8247 : BoxMarginAt BoxTrial.VBox8247.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8247.whole_ok BoxTrial.VBox8247.node_checks (by decide +kernel)
theorem marginK_8247 : BoxMarginAt BoxTrial.VBox8247.target (floorOfK 4000 8247 BoxTrial.VBox8247.target) :=
  boxMarginAt_mono marginAt_8247 (by decide +kernel)
open private BoxTrial.VBox8248.whole_ok BoxTrial.VBox8248.node_checks BoxTrial.VBox8248.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8248
/-- archive line 8248: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8248 : BoxMarginAt BoxTrial.VBox8248.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8248.whole_ok BoxTrial.VBox8248.node_checks (by decide +kernel)
theorem marginK_8248 : BoxMarginAt BoxTrial.VBox8248.target (floorOfK 4000 8248 BoxTrial.VBox8248.target) :=
  boxMarginAt_mono marginAt_8248 (by decide +kernel)
open private BoxTrial.VBox8254.whole_ok BoxTrial.VBox8254.node_checks BoxTrial.VBox8254.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8254
/-- archive line 8254: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8254 : BoxMarginAt BoxTrial.VBox8254.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8254.whole_ok BoxTrial.VBox8254.node_checks (by decide +kernel)
theorem marginK_8254 : BoxMarginAt BoxTrial.VBox8254.target (floorOfK 4000 8254 BoxTrial.VBox8254.target) :=
  boxMarginAt_mono marginAt_8254 (by decide +kernel)
open private BoxTrial.VBox8256.whole_ok BoxTrial.VBox8256.node_checks BoxTrial.VBox8256.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8256
/-- archive line 8256: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8256 : BoxMarginAt BoxTrial.VBox8256.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8256.whole_ok BoxTrial.VBox8256.node_checks (by decide +kernel)
theorem marginK_8256 : BoxMarginAt BoxTrial.VBox8256.target (floorOfK 4000 8256 BoxTrial.VBox8256.target) :=
  boxMarginAt_mono marginAt_8256 (by decide +kernel)
open private BoxTrial.VBox8257.whole_ok BoxTrial.VBox8257.node_checks BoxTrial.VBox8257.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8257
/-- archive line 8257: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8257 : BoxMarginAt BoxTrial.VBox8257.target (61/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8257.whole_ok BoxTrial.VBox8257.node_checks (by decide +kernel)
theorem marginK_8257 : BoxMarginAt BoxTrial.VBox8257.target (floorOfK 4000 8257 BoxTrial.VBox8257.target) :=
  boxMarginAt_mono marginAt_8257 (by decide +kernel)
open private BoxTrial.VBox8259.whole_ok BoxTrial.VBox8259.node_checks BoxTrial.VBox8259.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8259
/-- archive line 8259: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8259 : BoxMarginAt BoxTrial.VBox8259.target (59/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8259.whole_ok BoxTrial.VBox8259.node_checks (by decide +kernel)
theorem marginK_8259 : BoxMarginAt BoxTrial.VBox8259.target (floorOfK 4000 8259 BoxTrial.VBox8259.target) :=
  boxMarginAt_mono marginAt_8259 (by decide +kernel)
open private BoxTrial.VBox8261.whole_ok BoxTrial.VBox8261.node_checks BoxTrial.VBox8261.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8261
/-- archive line 8261: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8261 : BoxMarginAt BoxTrial.VBox8261.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8261.whole_ok BoxTrial.VBox8261.node_checks (by decide +kernel)
theorem marginK_8261 : BoxMarginAt BoxTrial.VBox8261.target (floorOfK 4000 8261 BoxTrial.VBox8261.target) :=
  boxMarginAt_mono marginAt_8261 (by decide +kernel)
open private BoxTrial.VBox8262.whole_ok BoxTrial.VBox8262.node_checks BoxTrial.VBox8262.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8262
/-- archive line 8262: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8262 : BoxMarginAt BoxTrial.VBox8262.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8262.whole_ok BoxTrial.VBox8262.node_checks (by decide +kernel)
theorem marginK_8262 : BoxMarginAt BoxTrial.VBox8262.target (floorOfK 4000 8262 BoxTrial.VBox8262.target) :=
  boxMarginAt_mono marginAt_8262 (by decide +kernel)
open private BoxTrial.VBox8266.whole_ok BoxTrial.VBox8266.node_checks BoxTrial.VBox8266.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8266
/-- archive line 8266: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8266 : BoxMarginAt BoxTrial.VBox8266.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8266.whole_ok BoxTrial.VBox8266.node_checks (by decide +kernel)
theorem marginK_8266 : BoxMarginAt BoxTrial.VBox8266.target (floorOfK 4000 8266 BoxTrial.VBox8266.target) :=
  boxMarginAt_mono marginAt_8266 (by decide +kernel)
open private BoxTrial.VBox8267.whole_ok BoxTrial.VBox8267.node_checks BoxTrial.VBox8267.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8267
/-- archive line 8267: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8267 : BoxMarginAt BoxTrial.VBox8267.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8267.whole_ok BoxTrial.VBox8267.node_checks (by decide +kernel)
theorem marginK_8267 : BoxMarginAt BoxTrial.VBox8267.target (floorOfK 4000 8267 BoxTrial.VBox8267.target) :=
  boxMarginAt_mono marginAt_8267 (by decide +kernel)
open private BoxTrial.VBox8269.whole_ok BoxTrial.VBox8269.node_checks BoxTrial.VBox8269.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8269
/-- archive line 8269: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8269 : BoxMarginAt BoxTrial.VBox8269.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8269.whole_ok BoxTrial.VBox8269.node_checks (by decide +kernel)
theorem marginK_8269 : BoxMarginAt BoxTrial.VBox8269.target (floorOfK 4000 8269 BoxTrial.VBox8269.target) :=
  boxMarginAt_mono marginAt_8269 (by decide +kernel)
open private BoxTrial.VBox8270.whole_ok BoxTrial.VBox8270.node_checks BoxTrial.VBox8270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8270
/-- archive line 8270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8270 : BoxMarginAt BoxTrial.VBox8270.target (3/625000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8270.whole_ok BoxTrial.VBox8270.node_checks (by decide +kernel)
theorem marginK_8270 : BoxMarginAt BoxTrial.VBox8270.target (floorOfK 4000 8270 BoxTrial.VBox8270.target) :=
  boxMarginAt_mono marginAt_8270 (by decide +kernel)
open private BoxTrial.VBox8273.whole_ok BoxTrial.VBox8273.node_checks BoxTrial.VBox8273.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8273
/-- archive line 8273: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8273 : BoxMarginAt BoxTrial.VBox8273.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8273.whole_ok BoxTrial.VBox8273.node_checks (by decide +kernel)
theorem marginK_8273 : BoxMarginAt BoxTrial.VBox8273.target (floorOfK 4000 8273 BoxTrial.VBox8273.target) :=
  boxMarginAt_mono marginAt_8273 (by decide +kernel)
open private BoxTrial.VBox8274.whole_ok BoxTrial.VBox8274.node_checks BoxTrial.VBox8274.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8274
/-- archive line 8274: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8274 : BoxMarginAt BoxTrial.VBox8274.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8274.whole_ok BoxTrial.VBox8274.node_checks (by decide +kernel)
theorem marginK_8274 : BoxMarginAt BoxTrial.VBox8274.target (floorOfK 4000 8274 BoxTrial.VBox8274.target) :=
  boxMarginAt_mono marginAt_8274 (by decide +kernel)
open private BoxTrial.VBox8276.whole_ok BoxTrial.VBox8276.node_checks BoxTrial.VBox8276.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8276
/-- archive line 8276: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8276 : BoxMarginAt BoxTrial.VBox8276.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8276.whole_ok BoxTrial.VBox8276.node_checks (by decide +kernel)
theorem marginK_8276 : BoxMarginAt BoxTrial.VBox8276.target (floorOfK 4000 8276 BoxTrial.VBox8276.target) :=
  boxMarginAt_mono marginAt_8276 (by decide +kernel)
open private BoxTrial.VBox8278.whole_ok BoxTrial.VBox8278.node_checks BoxTrial.VBox8278.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8278
/-- archive line 8278: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8278 : BoxMarginAt BoxTrial.VBox8278.target (3/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8278.whole_ok BoxTrial.VBox8278.node_checks (by decide +kernel)
theorem marginK_8278 : BoxMarginAt BoxTrial.VBox8278.target (floorOfK 4000 8278 BoxTrial.VBox8278.target) :=
  boxMarginAt_mono marginAt_8278 (by decide +kernel)
open private BoxTrial.VBox8279.whole_ok BoxTrial.VBox8279.node_checks BoxTrial.VBox8279.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8279
/-- archive line 8279: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8279 : BoxMarginAt BoxTrial.VBox8279.target (53/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8279.whole_ok BoxTrial.VBox8279.node_checks (by decide +kernel)
theorem marginK_8279 : BoxMarginAt BoxTrial.VBox8279.target (floorOfK 4000 8279 BoxTrial.VBox8279.target) :=
  boxMarginAt_mono marginAt_8279 (by decide +kernel)
open private BoxTrial.VBox8284.whole_ok BoxTrial.VBox8284.node_checks BoxTrial.VBox8284.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8284
/-- archive line 8284: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8284 : BoxMarginAt BoxTrial.VBox8284.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8284.whole_ok BoxTrial.VBox8284.node_checks (by decide +kernel)
theorem marginK_8284 : BoxMarginAt BoxTrial.VBox8284.target (floorOfK 4000 8284 BoxTrial.VBox8284.target) :=
  boxMarginAt_mono marginAt_8284 (by decide +kernel)
open private BoxTrial.VBox8285.whole_ok BoxTrial.VBox8285.node_checks BoxTrial.VBox8285.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8285
/-- archive line 8285: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8285 : BoxMarginAt BoxTrial.VBox8285.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8285.whole_ok BoxTrial.VBox8285.node_checks (by decide +kernel)
theorem marginK_8285 : BoxMarginAt BoxTrial.VBox8285.target (floorOfK 4000 8285 BoxTrial.VBox8285.target) :=
  boxMarginAt_mono marginAt_8285 (by decide +kernel)
open private BoxTrial.VBox8287.whole_ok BoxTrial.VBox8287.node_checks BoxTrial.VBox8287.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8287
/-- archive line 8287: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8287 : BoxMarginAt BoxTrial.VBox8287.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8287.whole_ok BoxTrial.VBox8287.node_checks (by decide +kernel)
theorem marginK_8287 : BoxMarginAt BoxTrial.VBox8287.target (floorOfK 4000 8287 BoxTrial.VBox8287.target) :=
  boxMarginAt_mono marginAt_8287 (by decide +kernel)
open private BoxTrial.VBox8288.whole_ok BoxTrial.VBox8288.node_checks BoxTrial.VBox8288.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8288
/-- archive line 8288: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8288 : BoxMarginAt BoxTrial.VBox8288.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8288.whole_ok BoxTrial.VBox8288.node_checks (by decide +kernel)
theorem marginK_8288 : BoxMarginAt BoxTrial.VBox8288.target (floorOfK 4000 8288 BoxTrial.VBox8288.target) :=
  boxMarginAt_mono marginAt_8288 (by decide +kernel)
open private BoxTrial.VBox8291.whole_ok BoxTrial.VBox8291.node_checks BoxTrial.VBox8291.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8291
/-- archive line 8291: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8291 : BoxMarginAt BoxTrial.VBox8291.target (3/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8291.whole_ok BoxTrial.VBox8291.node_checks (by decide +kernel)
theorem marginK_8291 : BoxMarginAt BoxTrial.VBox8291.target (floorOfK 4000 8291 BoxTrial.VBox8291.target) :=
  boxMarginAt_mono marginAt_8291 (by decide +kernel)
open private BoxTrial.VBox8292.whole_ok BoxTrial.VBox8292.node_checks BoxTrial.VBox8292.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8292
/-- archive line 8292: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8292 : BoxMarginAt BoxTrial.VBox8292.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8292.whole_ok BoxTrial.VBox8292.node_checks (by decide +kernel)
theorem marginK_8292 : BoxMarginAt BoxTrial.VBox8292.target (floorOfK 4000 8292 BoxTrial.VBox8292.target) :=
  boxMarginAt_mono marginAt_8292 (by decide +kernel)
open private BoxTrial.VBox8294.whole_ok BoxTrial.VBox8294.node_checks BoxTrial.VBox8294.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8294
/-- archive line 8294: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8294 : BoxMarginAt BoxTrial.VBox8294.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8294.whole_ok BoxTrial.VBox8294.node_checks (by decide +kernel)
theorem marginK_8294 : BoxMarginAt BoxTrial.VBox8294.target (floorOfK 4000 8294 BoxTrial.VBox8294.target) :=
  boxMarginAt_mono marginAt_8294 (by decide +kernel)
open private BoxTrial.VBox8295.whole_ok BoxTrial.VBox8295.node_checks BoxTrial.VBox8295.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8295
/-- archive line 8295: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8295 : BoxMarginAt BoxTrial.VBox8295.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8295.whole_ok BoxTrial.VBox8295.node_checks (by decide +kernel)
theorem marginK_8295 : BoxMarginAt BoxTrial.VBox8295.target (floorOfK 4000 8295 BoxTrial.VBox8295.target) :=
  boxMarginAt_mono marginAt_8295 (by decide +kernel)
open private BoxTrial.VBox8299.whole_ok BoxTrial.VBox8299.node_checks BoxTrial.VBox8299.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8299
/-- archive line 8299: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8299 : BoxMarginAt BoxTrial.VBox8299.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8299.whole_ok BoxTrial.VBox8299.node_checks (by decide +kernel)
theorem marginK_8299 : BoxMarginAt BoxTrial.VBox8299.target (floorOfK 4000 8299 BoxTrial.VBox8299.target) :=
  boxMarginAt_mono marginAt_8299 (by decide +kernel)
open private BoxTrial.VBox8301.whole_ok BoxTrial.VBox8301.node_checks BoxTrial.VBox8301.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8301
/-- archive line 8301: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8301 : BoxMarginAt BoxTrial.VBox8301.target (19/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8301.whole_ok BoxTrial.VBox8301.node_checks (by decide +kernel)
theorem marginK_8301 : BoxMarginAt BoxTrial.VBox8301.target (floorOfK 4000 8301 BoxTrial.VBox8301.target) :=
  boxMarginAt_mono marginAt_8301 (by decide +kernel)
open private BoxTrial.VBox8302.whole_ok BoxTrial.VBox8302.node_checks BoxTrial.VBox8302.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8302
/-- archive line 8302: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8302 : BoxMarginAt BoxTrial.VBox8302.target (13/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8302.whole_ok BoxTrial.VBox8302.node_checks (by decide +kernel)
theorem marginK_8302 : BoxMarginAt BoxTrial.VBox8302.target (floorOfK 4000 8302 BoxTrial.VBox8302.target) :=
  boxMarginAt_mono marginAt_8302 (by decide +kernel)
open private BoxTrial.VBox8304.whole_ok BoxTrial.VBox8304.node_checks BoxTrial.VBox8304.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8304
/-- archive line 8304: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8304 : BoxMarginAt BoxTrial.VBox8304.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8304.whole_ok BoxTrial.VBox8304.node_checks (by decide +kernel)
theorem marginK_8304 : BoxMarginAt BoxTrial.VBox8304.target (floorOfK 4000 8304 BoxTrial.VBox8304.target) :=
  boxMarginAt_mono marginAt_8304 (by decide +kernel)
open private BoxTrial.VBox8306.whole_ok BoxTrial.VBox8306.node_checks BoxTrial.VBox8306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8306
/-- archive line 8306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8306 : BoxMarginAt BoxTrial.VBox8306.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8306.whole_ok BoxTrial.VBox8306.node_checks (by decide +kernel)
theorem marginK_8306 : BoxMarginAt BoxTrial.VBox8306.target (floorOfK 4000 8306 BoxTrial.VBox8306.target) :=
  boxMarginAt_mono marginAt_8306 (by decide +kernel)
open private BoxTrial.VBox8308.whole_ok BoxTrial.VBox8308.node_checks BoxTrial.VBox8308.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8308
/-- archive line 8308: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8308 : BoxMarginAt BoxTrial.VBox8308.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8308.whole_ok BoxTrial.VBox8308.node_checks (by decide +kernel)
theorem marginK_8308 : BoxMarginAt BoxTrial.VBox8308.target (floorOfK 4000 8308 BoxTrial.VBox8308.target) :=
  boxMarginAt_mono marginAt_8308 (by decide +kernel)
open private BoxTrial.VBox8309.whole_ok BoxTrial.VBox8309.node_checks BoxTrial.VBox8309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8309
/-- archive line 8309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8309 : BoxMarginAt BoxTrial.VBox8309.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8309.whole_ok BoxTrial.VBox8309.node_checks (by decide +kernel)
theorem marginK_8309 : BoxMarginAt BoxTrial.VBox8309.target (floorOfK 4000 8309 BoxTrial.VBox8309.target) :=
  boxMarginAt_mono marginAt_8309 (by decide +kernel)
open private BoxTrial.VBox8312.whole_ok BoxTrial.VBox8312.node_checks BoxTrial.VBox8312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8312
/-- archive line 8312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8312 : BoxMarginAt BoxTrial.VBox8312.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8312.whole_ok BoxTrial.VBox8312.node_checks (by decide +kernel)
theorem marginK_8312 : BoxMarginAt BoxTrial.VBox8312.target (floorOfK 4000 8312 BoxTrial.VBox8312.target) :=
  boxMarginAt_mono marginAt_8312 (by decide +kernel)
open private BoxTrial.VBox8314.whole_ok BoxTrial.VBox8314.node_checks BoxTrial.VBox8314.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8314
/-- archive line 8314: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8314 : BoxMarginAt BoxTrial.VBox8314.target (1/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8314.whole_ok BoxTrial.VBox8314.node_checks (by decide +kernel)
theorem marginK_8314 : BoxMarginAt BoxTrial.VBox8314.target (floorOfK 4000 8314 BoxTrial.VBox8314.target) :=
  boxMarginAt_mono marginAt_8314 (by decide +kernel)
open private BoxTrial.VBox8317.whole_ok BoxTrial.VBox8317.node_checks BoxTrial.VBox8317.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8317
/-- archive line 8317: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8317 : BoxMarginAt BoxTrial.VBox8317.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8317.whole_ok BoxTrial.VBox8317.node_checks (by decide +kernel)
theorem marginK_8317 : BoxMarginAt BoxTrial.VBox8317.target (floorOfK 4000 8317 BoxTrial.VBox8317.target) :=
  boxMarginAt_mono marginAt_8317 (by decide +kernel)
open private BoxTrial.VBox8320.whole_ok BoxTrial.VBox8320.node_checks BoxTrial.VBox8320.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8320
/-- archive line 8320: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8320 : BoxMarginAt BoxTrial.VBox8320.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8320.whole_ok BoxTrial.VBox8320.node_checks (by decide +kernel)
theorem marginK_8320 : BoxMarginAt BoxTrial.VBox8320.target (floorOfK 4000 8320 BoxTrial.VBox8320.target) :=
  boxMarginAt_mono marginAt_8320 (by decide +kernel)
open private BoxTrial.VBox8321.whole_ok BoxTrial.VBox8321.node_checks BoxTrial.VBox8321.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8321
/-- archive line 8321: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8321 : BoxMarginAt BoxTrial.VBox8321.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8321.whole_ok BoxTrial.VBox8321.node_checks (by decide +kernel)
theorem marginK_8321 : BoxMarginAt BoxTrial.VBox8321.target (floorOfK 4000 8321 BoxTrial.VBox8321.target) :=
  boxMarginAt_mono marginAt_8321 (by decide +kernel)
open private BoxTrial.VBox8323.whole_ok BoxTrial.VBox8323.node_checks BoxTrial.VBox8323.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8323
/-- archive line 8323: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8323 : BoxMarginAt BoxTrial.VBox8323.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8323.whole_ok BoxTrial.VBox8323.node_checks (by decide +kernel)
theorem marginK_8323 : BoxMarginAt BoxTrial.VBox8323.target (floorOfK 4000 8323 BoxTrial.VBox8323.target) :=
  boxMarginAt_mono marginAt_8323 (by decide +kernel)
open private BoxTrial.VBox8324.whole_ok BoxTrial.VBox8324.node_checks BoxTrial.VBox8324.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8324
/-- archive line 8324: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8324 : BoxMarginAt BoxTrial.VBox8324.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox8324.whole_ok BoxTrial.VBox8324.node_checks (by decide +kernel)
theorem marginK_8324 : BoxMarginAt BoxTrial.VBox8324.target (floorOfK 4000 8324 BoxTrial.VBox8324.target) :=
  boxMarginAt_mono marginAt_8324 (by decide +kernel)
open private BoxTrial.VBox8329.whole_ok BoxTrial.VBox8329.node_checks BoxTrial.VBox8329.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8329
/-- archive line 8329: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8329 : BoxMarginAt BoxTrial.VBox8329.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8329.whole_ok BoxTrial.VBox8329.node_checks (by decide +kernel)
theorem marginK_8329 : BoxMarginAt BoxTrial.VBox8329.target (floorOfK 4000 8329 BoxTrial.VBox8329.target) :=
  boxMarginAt_mono marginAt_8329 (by decide +kernel)
open private BoxTrial.VBox8331.whole_ok BoxTrial.VBox8331.node_checks BoxTrial.VBox8331.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8331
/-- archive line 8331: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8331 : BoxMarginAt BoxTrial.VBox8331.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8331.whole_ok BoxTrial.VBox8331.node_checks (by decide +kernel)
theorem marginK_8331 : BoxMarginAt BoxTrial.VBox8331.target (floorOfK 4000 8331 BoxTrial.VBox8331.target) :=
  boxMarginAt_mono marginAt_8331 (by decide +kernel)
open private BoxTrial.VBox8332.whole_ok BoxTrial.VBox8332.node_checks BoxTrial.VBox8332.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8332
/-- archive line 8332: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8332 : BoxMarginAt BoxTrial.VBox8332.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8332.whole_ok BoxTrial.VBox8332.node_checks (by decide +kernel)
theorem marginK_8332 : BoxMarginAt BoxTrial.VBox8332.target (floorOfK 4000 8332 BoxTrial.VBox8332.target) :=
  boxMarginAt_mono marginAt_8332 (by decide +kernel)
open private BoxTrial.VBox8335.whole_ok BoxTrial.VBox8335.node_checks BoxTrial.VBox8335.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8335
/-- archive line 8335: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8335 : BoxMarginAt BoxTrial.VBox8335.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8335.whole_ok BoxTrial.VBox8335.node_checks (by decide +kernel)
theorem marginK_8335 : BoxMarginAt BoxTrial.VBox8335.target (floorOfK 4000 8335 BoxTrial.VBox8335.target) :=
  boxMarginAt_mono marginAt_8335 (by decide +kernel)
open private BoxTrial.VBox8336.whole_ok BoxTrial.VBox8336.node_checks BoxTrial.VBox8336.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8336
/-- archive line 8336: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8336 : BoxMarginAt BoxTrial.VBox8336.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8336.whole_ok BoxTrial.VBox8336.node_checks (by decide +kernel)
theorem marginK_8336 : BoxMarginAt BoxTrial.VBox8336.target (floorOfK 4000 8336 BoxTrial.VBox8336.target) :=
  boxMarginAt_mono marginAt_8336 (by decide +kernel)
open private BoxTrial.VBox8338.whole_ok BoxTrial.VBox8338.node_checks BoxTrial.VBox8338.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8338
/-- archive line 8338: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8338 : BoxMarginAt BoxTrial.VBox8338.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8338.whole_ok BoxTrial.VBox8338.node_checks (by decide +kernel)
theorem marginK_8338 : BoxMarginAt BoxTrial.VBox8338.target (floorOfK 4000 8338 BoxTrial.VBox8338.target) :=
  boxMarginAt_mono marginAt_8338 (by decide +kernel)
open private BoxTrial.VBox8339.whole_ok BoxTrial.VBox8339.node_checks BoxTrial.VBox8339.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8339
/-- archive line 8339: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8339 : BoxMarginAt BoxTrial.VBox8339.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8339.whole_ok BoxTrial.VBox8339.node_checks (by decide +kernel)
theorem marginK_8339 : BoxMarginAt BoxTrial.VBox8339.target (floorOfK 4000 8339 BoxTrial.VBox8339.target) :=
  boxMarginAt_mono marginAt_8339 (by decide +kernel)
open private BoxTrial.VBox8343.whole_ok BoxTrial.VBox8343.node_checks BoxTrial.VBox8343.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8343
/-- archive line 8343: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8343 : BoxMarginAt BoxTrial.VBox8343.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8343.whole_ok BoxTrial.VBox8343.node_checks (by decide +kernel)
theorem marginK_8343 : BoxMarginAt BoxTrial.VBox8343.target (floorOfK 4000 8343 BoxTrial.VBox8343.target) :=
  boxMarginAt_mono marginAt_8343 (by decide +kernel)
open private BoxTrial.VBox8344.whole_ok BoxTrial.VBox8344.node_checks BoxTrial.VBox8344.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8344
/-- archive line 8344: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8344 : BoxMarginAt BoxTrial.VBox8344.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8344.whole_ok BoxTrial.VBox8344.node_checks (by decide +kernel)
theorem marginK_8344 : BoxMarginAt BoxTrial.VBox8344.target (floorOfK 4000 8344 BoxTrial.VBox8344.target) :=
  boxMarginAt_mono marginAt_8344 (by decide +kernel)
open private BoxTrial.VBox8346.whole_ok BoxTrial.VBox8346.node_checks BoxTrial.VBox8346.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8346
/-- archive line 8346: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8346 : BoxMarginAt BoxTrial.VBox8346.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8346.whole_ok BoxTrial.VBox8346.node_checks (by decide +kernel)
theorem marginK_8346 : BoxMarginAt BoxTrial.VBox8346.target (floorOfK 4000 8346 BoxTrial.VBox8346.target) :=
  boxMarginAt_mono marginAt_8346 (by decide +kernel)
open private BoxTrial.VBox8348.whole_ok BoxTrial.VBox8348.node_checks BoxTrial.VBox8348.lower from PerBoxGainProof.Enclosures.ValueBoxes.R08.VBox8348
/-- archive line 8348: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_8348 : BoxMarginAt BoxTrial.VBox8348.target (3/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox8348.whole_ok BoxTrial.VBox8348.node_checks (by decide +kernel)
theorem marginK_8348 : BoxMarginAt BoxTrial.VBox8348.target (floorOfK 4000 8348 BoxTrial.VBox8348.target) :=
  boxMarginAt_mono marginAt_8348 (by decide +kernel)
end BoxTrial.VAt_c059
