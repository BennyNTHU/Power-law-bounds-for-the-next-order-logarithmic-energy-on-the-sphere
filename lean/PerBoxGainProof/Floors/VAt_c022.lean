import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3226
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3227
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3229
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3231
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3232
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3236
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3237
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3239
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3243
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3244
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3246
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3252
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3253
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3255
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3257
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3258
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3262
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3263
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3265
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3266
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3269
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3270
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3272
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3273
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3278
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3279
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3281
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3282
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3285
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3286
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3288
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3289
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3293
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3294
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3296
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3300
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3313
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3317
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3318
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3322
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3323
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3331
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3332
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3338
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3339
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3350
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3352
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3353
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3357
import PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3360
namespace BoxTrial.VAt_c022
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox3226.whole_ok BoxTrial.VBox3226.node_checks BoxTrial.VBox3226.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3226
/-- archive line 3226: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3226 : BoxMarginAt BoxTrial.VBox3226.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3226.whole_ok BoxTrial.VBox3226.node_checks (by decide +kernel)
theorem marginK_3226 : BoxMarginAt BoxTrial.VBox3226.target (floorOfK 4000 3226 BoxTrial.VBox3226.target) :=
  boxMarginAt_mono marginAt_3226 (by decide +kernel)
open private BoxTrial.VBox3227.whole_ok BoxTrial.VBox3227.node_checks BoxTrial.VBox3227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3227
/-- archive line 3227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3227 : BoxMarginAt BoxTrial.VBox3227.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3227.whole_ok BoxTrial.VBox3227.node_checks (by decide +kernel)
theorem marginK_3227 : BoxMarginAt BoxTrial.VBox3227.target (floorOfK 4000 3227 BoxTrial.VBox3227.target) :=
  boxMarginAt_mono marginAt_3227 (by decide +kernel)
open private BoxTrial.VBox3229.whole_ok BoxTrial.VBox3229.node_checks BoxTrial.VBox3229.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3229
/-- archive line 3229: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3229 : BoxMarginAt BoxTrial.VBox3229.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3229.whole_ok BoxTrial.VBox3229.node_checks (by decide +kernel)
theorem marginK_3229 : BoxMarginAt BoxTrial.VBox3229.target (floorOfK 4000 3229 BoxTrial.VBox3229.target) :=
  boxMarginAt_mono marginAt_3229 (by decide +kernel)
open private BoxTrial.VBox3231.whole_ok BoxTrial.VBox3231.node_checks BoxTrial.VBox3231.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3231
/-- archive line 3231: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3231 : BoxMarginAt BoxTrial.VBox3231.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3231.whole_ok BoxTrial.VBox3231.node_checks (by decide +kernel)
theorem marginK_3231 : BoxMarginAt BoxTrial.VBox3231.target (floorOfK 4000 3231 BoxTrial.VBox3231.target) :=
  boxMarginAt_mono marginAt_3231 (by decide +kernel)
open private BoxTrial.VBox3232.whole_ok BoxTrial.VBox3232.node_checks BoxTrial.VBox3232.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3232
/-- archive line 3232: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3232 : BoxMarginAt BoxTrial.VBox3232.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3232.whole_ok BoxTrial.VBox3232.node_checks (by decide +kernel)
theorem marginK_3232 : BoxMarginAt BoxTrial.VBox3232.target (floorOfK 4000 3232 BoxTrial.VBox3232.target) :=
  boxMarginAt_mono marginAt_3232 (by decide +kernel)
open private BoxTrial.VBox3236.whole_ok BoxTrial.VBox3236.node_checks BoxTrial.VBox3236.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3236
/-- archive line 3236: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3236 : BoxMarginAt BoxTrial.VBox3236.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3236.whole_ok BoxTrial.VBox3236.node_checks (by decide +kernel)
theorem marginK_3236 : BoxMarginAt BoxTrial.VBox3236.target (floorOfK 4000 3236 BoxTrial.VBox3236.target) :=
  boxMarginAt_mono marginAt_3236 (by decide +kernel)
open private BoxTrial.VBox3237.whole_ok BoxTrial.VBox3237.node_checks BoxTrial.VBox3237.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3237
/-- archive line 3237: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3237 : BoxMarginAt BoxTrial.VBox3237.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3237.whole_ok BoxTrial.VBox3237.node_checks (by decide +kernel)
theorem marginK_3237 : BoxMarginAt BoxTrial.VBox3237.target (floorOfK 4000 3237 BoxTrial.VBox3237.target) :=
  boxMarginAt_mono marginAt_3237 (by decide +kernel)
open private BoxTrial.VBox3239.whole_ok BoxTrial.VBox3239.node_checks BoxTrial.VBox3239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3239
/-- archive line 3239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3239 : BoxMarginAt BoxTrial.VBox3239.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3239.whole_ok BoxTrial.VBox3239.node_checks (by decide +kernel)
theorem marginK_3239 : BoxMarginAt BoxTrial.VBox3239.target (floorOfK 4000 3239 BoxTrial.VBox3239.target) :=
  boxMarginAt_mono marginAt_3239 (by decide +kernel)
open private BoxTrial.VBox3243.whole_ok BoxTrial.VBox3243.node_checks BoxTrial.VBox3243.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3243
/-- archive line 3243: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3243 : BoxMarginAt BoxTrial.VBox3243.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3243.whole_ok BoxTrial.VBox3243.node_checks (by decide +kernel)
theorem marginK_3243 : BoxMarginAt BoxTrial.VBox3243.target (floorOfK 4000 3243 BoxTrial.VBox3243.target) :=
  boxMarginAt_mono marginAt_3243 (by decide +kernel)
open private BoxTrial.VBox3244.whole_ok BoxTrial.VBox3244.node_checks BoxTrial.VBox3244.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3244
/-- archive line 3244: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3244 : BoxMarginAt BoxTrial.VBox3244.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3244.whole_ok BoxTrial.VBox3244.node_checks (by decide +kernel)
theorem marginK_3244 : BoxMarginAt BoxTrial.VBox3244.target (floorOfK 4000 3244 BoxTrial.VBox3244.target) :=
  boxMarginAt_mono marginAt_3244 (by decide +kernel)
open private BoxTrial.VBox3246.whole_ok BoxTrial.VBox3246.node_checks BoxTrial.VBox3246.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3246
/-- archive line 3246: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3246 : BoxMarginAt BoxTrial.VBox3246.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3246.whole_ok BoxTrial.VBox3246.node_checks (by decide +kernel)
theorem marginK_3246 : BoxMarginAt BoxTrial.VBox3246.target (floorOfK 4000 3246 BoxTrial.VBox3246.target) :=
  boxMarginAt_mono marginAt_3246 (by decide +kernel)
open private BoxTrial.VBox3252.whole_ok BoxTrial.VBox3252.node_checks BoxTrial.VBox3252.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3252
/-- archive line 3252: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3252 : BoxMarginAt BoxTrial.VBox3252.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3252.whole_ok BoxTrial.VBox3252.node_checks (by decide +kernel)
theorem marginK_3252 : BoxMarginAt BoxTrial.VBox3252.target (floorOfK 4000 3252 BoxTrial.VBox3252.target) :=
  boxMarginAt_mono marginAt_3252 (by decide +kernel)
open private BoxTrial.VBox3253.whole_ok BoxTrial.VBox3253.node_checks BoxTrial.VBox3253.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3253
/-- archive line 3253: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3253 : BoxMarginAt BoxTrial.VBox3253.target (93/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3253.whole_ok BoxTrial.VBox3253.node_checks (by decide +kernel)
theorem marginK_3253 : BoxMarginAt BoxTrial.VBox3253.target (floorOfK 4000 3253 BoxTrial.VBox3253.target) :=
  boxMarginAt_mono marginAt_3253 (by decide +kernel)
open private BoxTrial.VBox3255.whole_ok BoxTrial.VBox3255.node_checks BoxTrial.VBox3255.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3255
/-- archive line 3255: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3255 : BoxMarginAt BoxTrial.VBox3255.target (93/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3255.whole_ok BoxTrial.VBox3255.node_checks (by decide +kernel)
theorem marginK_3255 : BoxMarginAt BoxTrial.VBox3255.target (floorOfK 4000 3255 BoxTrial.VBox3255.target) :=
  boxMarginAt_mono marginAt_3255 (by decide +kernel)
open private BoxTrial.VBox3257.whole_ok BoxTrial.VBox3257.node_checks BoxTrial.VBox3257.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3257
/-- archive line 3257: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3257 : BoxMarginAt BoxTrial.VBox3257.target (89/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3257.whole_ok BoxTrial.VBox3257.node_checks (by decide +kernel)
theorem marginK_3257 : BoxMarginAt BoxTrial.VBox3257.target (floorOfK 4000 3257 BoxTrial.VBox3257.target) :=
  boxMarginAt_mono marginAt_3257 (by decide +kernel)
open private BoxTrial.VBox3258.whole_ok BoxTrial.VBox3258.node_checks BoxTrial.VBox3258.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3258
/-- archive line 3258: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3258 : BoxMarginAt BoxTrial.VBox3258.target (19/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3258.whole_ok BoxTrial.VBox3258.node_checks (by decide +kernel)
theorem marginK_3258 : BoxMarginAt BoxTrial.VBox3258.target (floorOfK 4000 3258 BoxTrial.VBox3258.target) :=
  boxMarginAt_mono marginAt_3258 (by decide +kernel)
open private BoxTrial.VBox3262.whole_ok BoxTrial.VBox3262.node_checks BoxTrial.VBox3262.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3262
/-- archive line 3262: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3262 : BoxMarginAt BoxTrial.VBox3262.target (11/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3262.whole_ok BoxTrial.VBox3262.node_checks (by decide +kernel)
theorem marginK_3262 : BoxMarginAt BoxTrial.VBox3262.target (floorOfK 4000 3262 BoxTrial.VBox3262.target) :=
  boxMarginAt_mono marginAt_3262 (by decide +kernel)
open private BoxTrial.VBox3263.whole_ok BoxTrial.VBox3263.node_checks BoxTrial.VBox3263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3263
/-- archive line 3263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3263 : BoxMarginAt BoxTrial.VBox3263.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox3263.whole_ok BoxTrial.VBox3263.node_checks (by decide +kernel)
theorem marginK_3263 : BoxMarginAt BoxTrial.VBox3263.target (floorOfK 4000 3263 BoxTrial.VBox3263.target) :=
  boxMarginAt_mono marginAt_3263 (by decide +kernel)
open private BoxTrial.VBox3265.whole_ok BoxTrial.VBox3265.node_checks BoxTrial.VBox3265.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3265
/-- archive line 3265: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3265 : BoxMarginAt BoxTrial.VBox3265.target (19/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3265.whole_ok BoxTrial.VBox3265.node_checks (by decide +kernel)
theorem marginK_3265 : BoxMarginAt BoxTrial.VBox3265.target (floorOfK 4000 3265 BoxTrial.VBox3265.target) :=
  boxMarginAt_mono marginAt_3265 (by decide +kernel)
open private BoxTrial.VBox3266.whole_ok BoxTrial.VBox3266.node_checks BoxTrial.VBox3266.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3266
/-- archive line 3266: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3266 : BoxMarginAt BoxTrial.VBox3266.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3266.whole_ok BoxTrial.VBox3266.node_checks (by decide +kernel)
theorem marginK_3266 : BoxMarginAt BoxTrial.VBox3266.target (floorOfK 4000 3266 BoxTrial.VBox3266.target) :=
  boxMarginAt_mono marginAt_3266 (by decide +kernel)
open private BoxTrial.VBox3269.whole_ok BoxTrial.VBox3269.node_checks BoxTrial.VBox3269.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3269
/-- archive line 3269: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3269 : BoxMarginAt BoxTrial.VBox3269.target (77/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3269.whole_ok BoxTrial.VBox3269.node_checks (by decide +kernel)
theorem marginK_3269 : BoxMarginAt BoxTrial.VBox3269.target (floorOfK 4000 3269 BoxTrial.VBox3269.target) :=
  boxMarginAt_mono marginAt_3269 (by decide +kernel)
open private BoxTrial.VBox3270.whole_ok BoxTrial.VBox3270.node_checks BoxTrial.VBox3270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3270
/-- archive line 3270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3270 : BoxMarginAt BoxTrial.VBox3270.target (33/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3270.whole_ok BoxTrial.VBox3270.node_checks (by decide +kernel)
theorem marginK_3270 : BoxMarginAt BoxTrial.VBox3270.target (floorOfK 4000 3270 BoxTrial.VBox3270.target) :=
  boxMarginAt_mono marginAt_3270 (by decide +kernel)
open private BoxTrial.VBox3272.whole_ok BoxTrial.VBox3272.node_checks BoxTrial.VBox3272.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3272
/-- archive line 3272: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3272 : BoxMarginAt BoxTrial.VBox3272.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox3272.whole_ok BoxTrial.VBox3272.node_checks (by decide +kernel)
theorem marginK_3272 : BoxMarginAt BoxTrial.VBox3272.target (floorOfK 4000 3272 BoxTrial.VBox3272.target) :=
  boxMarginAt_mono marginAt_3272 (by decide +kernel)
open private BoxTrial.VBox3273.whole_ok BoxTrial.VBox3273.node_checks BoxTrial.VBox3273.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3273
/-- archive line 3273: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3273 : BoxMarginAt BoxTrial.VBox3273.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3273.whole_ok BoxTrial.VBox3273.node_checks (by decide +kernel)
theorem marginK_3273 : BoxMarginAt BoxTrial.VBox3273.target (floorOfK 4000 3273 BoxTrial.VBox3273.target) :=
  boxMarginAt_mono marginAt_3273 (by decide +kernel)
open private BoxTrial.VBox3278.whole_ok BoxTrial.VBox3278.node_checks BoxTrial.VBox3278.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3278
/-- archive line 3278: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3278 : BoxMarginAt BoxTrial.VBox3278.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3278.whole_ok BoxTrial.VBox3278.node_checks (by decide +kernel)
theorem marginK_3278 : BoxMarginAt BoxTrial.VBox3278.target (floorOfK 4000 3278 BoxTrial.VBox3278.target) :=
  boxMarginAt_mono marginAt_3278 (by decide +kernel)
open private BoxTrial.VBox3279.whole_ok BoxTrial.VBox3279.node_checks BoxTrial.VBox3279.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3279
/-- archive line 3279: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3279 : BoxMarginAt BoxTrial.VBox3279.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3279.whole_ok BoxTrial.VBox3279.node_checks (by decide +kernel)
theorem marginK_3279 : BoxMarginAt BoxTrial.VBox3279.target (floorOfK 4000 3279 BoxTrial.VBox3279.target) :=
  boxMarginAt_mono marginAt_3279 (by decide +kernel)
open private BoxTrial.VBox3281.whole_ok BoxTrial.VBox3281.node_checks BoxTrial.VBox3281.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3281
/-- archive line 3281: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3281 : BoxMarginAt BoxTrial.VBox3281.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3281.whole_ok BoxTrial.VBox3281.node_checks (by decide +kernel)
theorem marginK_3281 : BoxMarginAt BoxTrial.VBox3281.target (floorOfK 4000 3281 BoxTrial.VBox3281.target) :=
  boxMarginAt_mono marginAt_3281 (by decide +kernel)
open private BoxTrial.VBox3282.whole_ok BoxTrial.VBox3282.node_checks BoxTrial.VBox3282.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3282
/-- archive line 3282: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3282 : BoxMarginAt BoxTrial.VBox3282.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox3282.whole_ok BoxTrial.VBox3282.node_checks (by decide +kernel)
theorem marginK_3282 : BoxMarginAt BoxTrial.VBox3282.target (floorOfK 4000 3282 BoxTrial.VBox3282.target) :=
  boxMarginAt_mono marginAt_3282 (by decide +kernel)
open private BoxTrial.VBox3285.whole_ok BoxTrial.VBox3285.node_checks BoxTrial.VBox3285.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3285
/-- archive line 3285: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3285 : BoxMarginAt BoxTrial.VBox3285.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3285.whole_ok BoxTrial.VBox3285.node_checks (by decide +kernel)
theorem marginK_3285 : BoxMarginAt BoxTrial.VBox3285.target (floorOfK 4000 3285 BoxTrial.VBox3285.target) :=
  boxMarginAt_mono marginAt_3285 (by decide +kernel)
open private BoxTrial.VBox3286.whole_ok BoxTrial.VBox3286.node_checks BoxTrial.VBox3286.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3286
/-- archive line 3286: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3286 : BoxMarginAt BoxTrial.VBox3286.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3286.whole_ok BoxTrial.VBox3286.node_checks (by decide +kernel)
theorem marginK_3286 : BoxMarginAt BoxTrial.VBox3286.target (floorOfK 4000 3286 BoxTrial.VBox3286.target) :=
  boxMarginAt_mono marginAt_3286 (by decide +kernel)
open private BoxTrial.VBox3288.whole_ok BoxTrial.VBox3288.node_checks BoxTrial.VBox3288.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3288
/-- archive line 3288: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3288 : BoxMarginAt BoxTrial.VBox3288.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3288.whole_ok BoxTrial.VBox3288.node_checks (by decide +kernel)
theorem marginK_3288 : BoxMarginAt BoxTrial.VBox3288.target (floorOfK 4000 3288 BoxTrial.VBox3288.target) :=
  boxMarginAt_mono marginAt_3288 (by decide +kernel)
open private BoxTrial.VBox3289.whole_ok BoxTrial.VBox3289.node_checks BoxTrial.VBox3289.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3289
/-- archive line 3289: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3289 : BoxMarginAt BoxTrial.VBox3289.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3289.whole_ok BoxTrial.VBox3289.node_checks (by decide +kernel)
theorem marginK_3289 : BoxMarginAt BoxTrial.VBox3289.target (floorOfK 4000 3289 BoxTrial.VBox3289.target) :=
  boxMarginAt_mono marginAt_3289 (by decide +kernel)
open private BoxTrial.VBox3293.whole_ok BoxTrial.VBox3293.node_checks BoxTrial.VBox3293.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3293
/-- archive line 3293: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3293 : BoxMarginAt BoxTrial.VBox3293.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3293.whole_ok BoxTrial.VBox3293.node_checks (by decide +kernel)
theorem marginK_3293 : BoxMarginAt BoxTrial.VBox3293.target (floorOfK 4000 3293 BoxTrial.VBox3293.target) :=
  boxMarginAt_mono marginAt_3293 (by decide +kernel)
open private BoxTrial.VBox3294.whole_ok BoxTrial.VBox3294.node_checks BoxTrial.VBox3294.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3294
/-- archive line 3294: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3294 : BoxMarginAt BoxTrial.VBox3294.target (91/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3294.whole_ok BoxTrial.VBox3294.node_checks (by decide +kernel)
theorem marginK_3294 : BoxMarginAt BoxTrial.VBox3294.target (floorOfK 4000 3294 BoxTrial.VBox3294.target) :=
  boxMarginAt_mono marginAt_3294 (by decide +kernel)
open private BoxTrial.VBox3296.whole_ok BoxTrial.VBox3296.node_checks BoxTrial.VBox3296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3296
/-- archive line 3296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3296 : BoxMarginAt BoxTrial.VBox3296.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox3296.whole_ok BoxTrial.VBox3296.node_checks (by decide +kernel)
theorem marginK_3296 : BoxMarginAt BoxTrial.VBox3296.target (floorOfK 4000 3296 BoxTrial.VBox3296.target) :=
  boxMarginAt_mono marginAt_3296 (by decide +kernel)
open private BoxTrial.VBox3300.whole_ok BoxTrial.VBox3300.node_checks BoxTrial.VBox3300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3300
/-- archive line 3300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3300 : BoxMarginAt BoxTrial.VBox3300.target (91/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3300.whole_ok BoxTrial.VBox3300.node_checks (by decide +kernel)
theorem marginK_3300 : BoxMarginAt BoxTrial.VBox3300.target (floorOfK 4000 3300 BoxTrial.VBox3300.target) :=
  boxMarginAt_mono marginAt_3300 (by decide +kernel)
open private BoxTrial.VBox3313.whole_ok BoxTrial.VBox3313.node_checks BoxTrial.VBox3313.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3313
/-- archive line 3313: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3313 : BoxMarginAt BoxTrial.VBox3313.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3313.whole_ok BoxTrial.VBox3313.node_checks (by decide +kernel)
theorem marginK_3313 : BoxMarginAt BoxTrial.VBox3313.target (floorOfK 4000 3313 BoxTrial.VBox3313.target) :=
  boxMarginAt_mono marginAt_3313 (by decide +kernel)
open private BoxTrial.VBox3317.whole_ok BoxTrial.VBox3317.node_checks BoxTrial.VBox3317.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3317
/-- archive line 3317: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3317 : BoxMarginAt BoxTrial.VBox3317.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3317.whole_ok BoxTrial.VBox3317.node_checks (by decide +kernel)
theorem marginK_3317 : BoxMarginAt BoxTrial.VBox3317.target (floorOfK 4000 3317 BoxTrial.VBox3317.target) :=
  boxMarginAt_mono marginAt_3317 (by decide +kernel)
open private BoxTrial.VBox3318.whole_ok BoxTrial.VBox3318.node_checks BoxTrial.VBox3318.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3318
/-- archive line 3318: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3318 : BoxMarginAt BoxTrial.VBox3318.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3318.whole_ok BoxTrial.VBox3318.node_checks (by decide +kernel)
theorem marginK_3318 : BoxMarginAt BoxTrial.VBox3318.target (floorOfK 4000 3318 BoxTrial.VBox3318.target) :=
  boxMarginAt_mono marginAt_3318 (by decide +kernel)
open private BoxTrial.VBox3322.whole_ok BoxTrial.VBox3322.node_checks BoxTrial.VBox3322.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3322
/-- archive line 3322: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3322 : BoxMarginAt BoxTrial.VBox3322.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3322.whole_ok BoxTrial.VBox3322.node_checks (by decide +kernel)
theorem marginK_3322 : BoxMarginAt BoxTrial.VBox3322.target (floorOfK 4000 3322 BoxTrial.VBox3322.target) :=
  boxMarginAt_mono marginAt_3322 (by decide +kernel)
open private BoxTrial.VBox3323.whole_ok BoxTrial.VBox3323.node_checks BoxTrial.VBox3323.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3323
/-- archive line 3323: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3323 : BoxMarginAt BoxTrial.VBox3323.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3323.whole_ok BoxTrial.VBox3323.node_checks (by decide +kernel)
theorem marginK_3323 : BoxMarginAt BoxTrial.VBox3323.target (floorOfK 4000 3323 BoxTrial.VBox3323.target) :=
  boxMarginAt_mono marginAt_3323 (by decide +kernel)
open private BoxTrial.VBox3331.whole_ok BoxTrial.VBox3331.node_checks BoxTrial.VBox3331.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3331
/-- archive line 3331: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3331 : BoxMarginAt BoxTrial.VBox3331.target (1/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox3331.whole_ok BoxTrial.VBox3331.node_checks (by decide +kernel)
theorem marginK_3331 : BoxMarginAt BoxTrial.VBox3331.target (floorOfK 4000 3331 BoxTrial.VBox3331.target) :=
  boxMarginAt_mono marginAt_3331 (by decide +kernel)
open private BoxTrial.VBox3332.whole_ok BoxTrial.VBox3332.node_checks BoxTrial.VBox3332.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3332
/-- archive line 3332: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3332 : BoxMarginAt BoxTrial.VBox3332.target (91/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3332.whole_ok BoxTrial.VBox3332.node_checks (by decide +kernel)
theorem marginK_3332 : BoxMarginAt BoxTrial.VBox3332.target (floorOfK 4000 3332 BoxTrial.VBox3332.target) :=
  boxMarginAt_mono marginAt_3332 (by decide +kernel)
open private BoxTrial.VBox3338.whole_ok BoxTrial.VBox3338.node_checks BoxTrial.VBox3338.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3338
/-- archive line 3338: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3338 : BoxMarginAt BoxTrial.VBox3338.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3338.whole_ok BoxTrial.VBox3338.node_checks (by decide +kernel)
theorem marginK_3338 : BoxMarginAt BoxTrial.VBox3338.target (floorOfK 4000 3338 BoxTrial.VBox3338.target) :=
  boxMarginAt_mono marginAt_3338 (by decide +kernel)
open private BoxTrial.VBox3339.whole_ok BoxTrial.VBox3339.node_checks BoxTrial.VBox3339.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3339
/-- archive line 3339: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3339 : BoxMarginAt BoxTrial.VBox3339.target (81/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3339.whole_ok BoxTrial.VBox3339.node_checks (by decide +kernel)
theorem marginK_3339 : BoxMarginAt BoxTrial.VBox3339.target (floorOfK 4000 3339 BoxTrial.VBox3339.target) :=
  boxMarginAt_mono marginAt_3339 (by decide +kernel)
open private BoxTrial.VBox3350.whole_ok BoxTrial.VBox3350.node_checks BoxTrial.VBox3350.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3350
/-- archive line 3350: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3350 : BoxMarginAt BoxTrial.VBox3350.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3350.whole_ok BoxTrial.VBox3350.node_checks (by decide +kernel)
theorem marginK_3350 : BoxMarginAt BoxTrial.VBox3350.target (floorOfK 4000 3350 BoxTrial.VBox3350.target) :=
  boxMarginAt_mono marginAt_3350 (by decide +kernel)
open private BoxTrial.VBox3352.whole_ok BoxTrial.VBox3352.node_checks BoxTrial.VBox3352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3352
/-- archive line 3352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3352 : BoxMarginAt BoxTrial.VBox3352.target (79/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3352.whole_ok BoxTrial.VBox3352.node_checks (by decide +kernel)
theorem marginK_3352 : BoxMarginAt BoxTrial.VBox3352.target (floorOfK 4000 3352 BoxTrial.VBox3352.target) :=
  boxMarginAt_mono marginAt_3352 (by decide +kernel)
open private BoxTrial.VBox3353.whole_ok BoxTrial.VBox3353.node_checks BoxTrial.VBox3353.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3353
/-- archive line 3353: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3353 : BoxMarginAt BoxTrial.VBox3353.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3353.whole_ok BoxTrial.VBox3353.node_checks (by decide +kernel)
theorem marginK_3353 : BoxMarginAt BoxTrial.VBox3353.target (floorOfK 4000 3353 BoxTrial.VBox3353.target) :=
  boxMarginAt_mono marginAt_3353 (by decide +kernel)
open private BoxTrial.VBox3357.whole_ok BoxTrial.VBox3357.node_checks BoxTrial.VBox3357.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3357
/-- archive line 3357: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3357 : BoxMarginAt BoxTrial.VBox3357.target (69/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3357.whole_ok BoxTrial.VBox3357.node_checks (by decide +kernel)
theorem marginK_3357 : BoxMarginAt BoxTrial.VBox3357.target (floorOfK 4000 3357 BoxTrial.VBox3357.target) :=
  boxMarginAt_mono marginAt_3357 (by decide +kernel)
open private BoxTrial.VBox3360.whole_ok BoxTrial.VBox3360.node_checks BoxTrial.VBox3360.lower from PerBoxGainProof.Enclosures.ValueBoxes.R03.VBox3360
/-- archive line 3360: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_3360 : BoxMarginAt BoxTrial.VBox3360.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox3360.whole_ok BoxTrial.VBox3360.node_checks (by decide +kernel)
theorem marginK_3360 : BoxMarginAt BoxTrial.VBox3360.target (floorOfK 4000 3360 BoxTrial.VBox3360.target) :=
  boxMarginAt_mono marginAt_3360 (by decide +kernel)
end BoxTrial.VAt_c022
