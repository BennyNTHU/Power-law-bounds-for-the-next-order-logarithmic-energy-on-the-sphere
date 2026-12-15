import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10143
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10146
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10148
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10149
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10152
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10154
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10157
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10159
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10160
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10213
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10215
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10216
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10219
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10220
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10222
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10223
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10227
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10228
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10237
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10244
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10266
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10268
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10269
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10272
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10273
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10275
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10276
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10280
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10281
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10283
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10284
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10287
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10288
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10290
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10291
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10296
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10297
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10299
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10300
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10303
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10304
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10306
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10307
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10311
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10312
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10314
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10316
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10317
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10320
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10321
namespace BoxTrial.VAt_c074
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox10143.whole_ok BoxTrial.VBox10143.node_checks BoxTrial.VBox10143.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10143
/-- archive line 10143: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10143 : BoxMarginAt BoxTrial.VBox10143.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10143.whole_ok BoxTrial.VBox10143.node_checks (by decide +kernel)
theorem marginK_10143 : BoxMarginAt BoxTrial.VBox10143.target (floorOfK 4000 10143 BoxTrial.VBox10143.target) :=
  boxMarginAt_mono marginAt_10143 (by decide +kernel)
open private BoxTrial.VBox10146.whole_ok BoxTrial.VBox10146.node_checks BoxTrial.VBox10146.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10146
/-- archive line 10146: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10146 : BoxMarginAt BoxTrial.VBox10146.target (3/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10146.whole_ok BoxTrial.VBox10146.node_checks (by decide +kernel)
theorem marginK_10146 : BoxMarginAt BoxTrial.VBox10146.target (floorOfK 4000 10146 BoxTrial.VBox10146.target) :=
  boxMarginAt_mono marginAt_10146 (by decide +kernel)
open private BoxTrial.VBox10148.whole_ok BoxTrial.VBox10148.node_checks BoxTrial.VBox10148.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10148
/-- archive line 10148: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10148 : BoxMarginAt BoxTrial.VBox10148.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10148.whole_ok BoxTrial.VBox10148.node_checks (by decide +kernel)
theorem marginK_10148 : BoxMarginAt BoxTrial.VBox10148.target (floorOfK 4000 10148 BoxTrial.VBox10148.target) :=
  boxMarginAt_mono marginAt_10148 (by decide +kernel)
open private BoxTrial.VBox10149.whole_ok BoxTrial.VBox10149.node_checks BoxTrial.VBox10149.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10149
/-- archive line 10149: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10149 : BoxMarginAt BoxTrial.VBox10149.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10149.whole_ok BoxTrial.VBox10149.node_checks (by decide +kernel)
theorem marginK_10149 : BoxMarginAt BoxTrial.VBox10149.target (floorOfK 4000 10149 BoxTrial.VBox10149.target) :=
  boxMarginAt_mono marginAt_10149 (by decide +kernel)
open private BoxTrial.VBox10152.whole_ok BoxTrial.VBox10152.node_checks BoxTrial.VBox10152.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10152
/-- archive line 10152: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10152 : BoxMarginAt BoxTrial.VBox10152.target (3/1250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10152.whole_ok BoxTrial.VBox10152.node_checks (by decide +kernel)
theorem marginK_10152 : BoxMarginAt BoxTrial.VBox10152.target (floorOfK 4000 10152 BoxTrial.VBox10152.target) :=
  boxMarginAt_mono marginAt_10152 (by decide +kernel)
open private BoxTrial.VBox10154.whole_ok BoxTrial.VBox10154.node_checks BoxTrial.VBox10154.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10154
/-- archive line 10154: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10154 : BoxMarginAt BoxTrial.VBox10154.target (1/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10154.whole_ok BoxTrial.VBox10154.node_checks (by decide +kernel)
theorem marginK_10154 : BoxMarginAt BoxTrial.VBox10154.target (floorOfK 4000 10154 BoxTrial.VBox10154.target) :=
  boxMarginAt_mono marginAt_10154 (by decide +kernel)
open private BoxTrial.VBox10157.whole_ok BoxTrial.VBox10157.node_checks BoxTrial.VBox10157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10157
/-- archive line 10157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10157 : BoxMarginAt BoxTrial.VBox10157.target (3/62500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10157.whole_ok BoxTrial.VBox10157.node_checks (by decide +kernel)
theorem marginK_10157 : BoxMarginAt BoxTrial.VBox10157.target (floorOfK 4000 10157 BoxTrial.VBox10157.target) :=
  boxMarginAt_mono marginAt_10157 (by decide +kernel)
open private BoxTrial.VBox10159.whole_ok BoxTrial.VBox10159.node_checks BoxTrial.VBox10159.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10159
/-- archive line 10159: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10159 : BoxMarginAt BoxTrial.VBox10159.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10159.whole_ok BoxTrial.VBox10159.node_checks (by decide +kernel)
theorem marginK_10159 : BoxMarginAt BoxTrial.VBox10159.target (floorOfK 4000 10159 BoxTrial.VBox10159.target) :=
  boxMarginAt_mono marginAt_10159 (by decide +kernel)
open private BoxTrial.VBox10160.whole_ok BoxTrial.VBox10160.node_checks BoxTrial.VBox10160.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10160
/-- archive line 10160: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10160 : BoxMarginAt BoxTrial.VBox10160.target (51/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10160.whole_ok BoxTrial.VBox10160.node_checks (by decide +kernel)
theorem marginK_10160 : BoxMarginAt BoxTrial.VBox10160.target (floorOfK 4000 10160 BoxTrial.VBox10160.target) :=
  boxMarginAt_mono marginAt_10160 (by decide +kernel)
open private BoxTrial.VBox10213.whole_ok BoxTrial.VBox10213.node_checks BoxTrial.VBox10213.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10213
/-- archive line 10213: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10213 : BoxMarginAt BoxTrial.VBox10213.target (39/10000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10213.whole_ok BoxTrial.VBox10213.node_checks (by decide +kernel)
theorem marginK_10213 : BoxMarginAt BoxTrial.VBox10213.target (floorOfK 4000 10213 BoxTrial.VBox10213.target) :=
  boxMarginAt_mono marginAt_10213 (by decide +kernel)
open private BoxTrial.VBox10215.whole_ok BoxTrial.VBox10215.node_checks BoxTrial.VBox10215.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10215
/-- archive line 10215: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10215 : BoxMarginAt BoxTrial.VBox10215.target (49/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10215.whole_ok BoxTrial.VBox10215.node_checks (by decide +kernel)
theorem marginK_10215 : BoxMarginAt BoxTrial.VBox10215.target (floorOfK 4000 10215 BoxTrial.VBox10215.target) :=
  boxMarginAt_mono marginAt_10215 (by decide +kernel)
open private BoxTrial.VBox10216.whole_ok BoxTrial.VBox10216.node_checks BoxTrial.VBox10216.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10216
/-- archive line 10216: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10216 : BoxMarginAt BoxTrial.VBox10216.target (3/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10216.whole_ok BoxTrial.VBox10216.node_checks (by decide +kernel)
theorem marginK_10216 : BoxMarginAt BoxTrial.VBox10216.target (floorOfK 4000 10216 BoxTrial.VBox10216.target) :=
  boxMarginAt_mono marginAt_10216 (by decide +kernel)
open private BoxTrial.VBox10219.whole_ok BoxTrial.VBox10219.node_checks BoxTrial.VBox10219.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10219
/-- archive line 10219: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10219 : BoxMarginAt BoxTrial.VBox10219.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10219.whole_ok BoxTrial.VBox10219.node_checks (by decide +kernel)
theorem marginK_10219 : BoxMarginAt BoxTrial.VBox10219.target (floorOfK 4000 10219 BoxTrial.VBox10219.target) :=
  boxMarginAt_mono marginAt_10219 (by decide +kernel)
open private BoxTrial.VBox10220.whole_ok BoxTrial.VBox10220.node_checks BoxTrial.VBox10220.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10220
/-- archive line 10220: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10220 : BoxMarginAt BoxTrial.VBox10220.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10220.whole_ok BoxTrial.VBox10220.node_checks (by decide +kernel)
theorem marginK_10220 : BoxMarginAt BoxTrial.VBox10220.target (floorOfK 4000 10220 BoxTrial.VBox10220.target) :=
  boxMarginAt_mono marginAt_10220 (by decide +kernel)
open private BoxTrial.VBox10222.whole_ok BoxTrial.VBox10222.node_checks BoxTrial.VBox10222.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10222
/-- archive line 10222: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10222 : BoxMarginAt BoxTrial.VBox10222.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10222.whole_ok BoxTrial.VBox10222.node_checks (by decide +kernel)
theorem marginK_10222 : BoxMarginAt BoxTrial.VBox10222.target (floorOfK 4000 10222 BoxTrial.VBox10222.target) :=
  boxMarginAt_mono marginAt_10222 (by decide +kernel)
open private BoxTrial.VBox10223.whole_ok BoxTrial.VBox10223.node_checks BoxTrial.VBox10223.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10223
/-- archive line 10223: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10223 : BoxMarginAt BoxTrial.VBox10223.target (37/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10223.whole_ok BoxTrial.VBox10223.node_checks (by decide +kernel)
theorem marginK_10223 : BoxMarginAt BoxTrial.VBox10223.target (floorOfK 4000 10223 BoxTrial.VBox10223.target) :=
  boxMarginAt_mono marginAt_10223 (by decide +kernel)
open private BoxTrial.VBox10227.whole_ok BoxTrial.VBox10227.node_checks BoxTrial.VBox10227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10227
/-- archive line 10227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10227 : BoxMarginAt BoxTrial.VBox10227.target (21/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10227.whole_ok BoxTrial.VBox10227.node_checks (by decide +kernel)
theorem marginK_10227 : BoxMarginAt BoxTrial.VBox10227.target (floorOfK 4000 10227 BoxTrial.VBox10227.target) :=
  boxMarginAt_mono marginAt_10227 (by decide +kernel)
open private BoxTrial.VBox10228.whole_ok BoxTrial.VBox10228.node_checks BoxTrial.VBox10228.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10228
/-- archive line 10228: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10228 : BoxMarginAt BoxTrial.VBox10228.target (27/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10228.whole_ok BoxTrial.VBox10228.node_checks (by decide +kernel)
theorem marginK_10228 : BoxMarginAt BoxTrial.VBox10228.target (floorOfK 4000 10228 BoxTrial.VBox10228.target) :=
  boxMarginAt_mono marginAt_10228 (by decide +kernel)
open private BoxTrial.VBox10237.whole_ok BoxTrial.VBox10237.node_checks BoxTrial.VBox10237.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10237
/-- archive line 10237: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10237 : BoxMarginAt BoxTrial.VBox10237.target (11/2500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10237.whole_ok BoxTrial.VBox10237.node_checks (by decide +kernel)
theorem marginK_10237 : BoxMarginAt BoxTrial.VBox10237.target (floorOfK 4000 10237 BoxTrial.VBox10237.target) :=
  boxMarginAt_mono marginAt_10237 (by decide +kernel)
open private BoxTrial.VBox10244.whole_ok BoxTrial.VBox10244.node_checks BoxTrial.VBox10244.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10244
/-- archive line 10244: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10244 : BoxMarginAt BoxTrial.VBox10244.target (63/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10244.whole_ok BoxTrial.VBox10244.node_checks (by decide +kernel)
theorem marginK_10244 : BoxMarginAt BoxTrial.VBox10244.target (floorOfK 4000 10244 BoxTrial.VBox10244.target) :=
  boxMarginAt_mono marginAt_10244 (by decide +kernel)
open private BoxTrial.VBox10266.whole_ok BoxTrial.VBox10266.node_checks BoxTrial.VBox10266.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10266
/-- archive line 10266: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10266 : BoxMarginAt BoxTrial.VBox10266.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10266.whole_ok BoxTrial.VBox10266.node_checks (by decide +kernel)
theorem marginK_10266 : BoxMarginAt BoxTrial.VBox10266.target (floorOfK 4000 10266 BoxTrial.VBox10266.target) :=
  boxMarginAt_mono marginAt_10266 (by decide +kernel)
open private BoxTrial.VBox10268.whole_ok BoxTrial.VBox10268.node_checks BoxTrial.VBox10268.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10268
/-- archive line 10268: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10268 : BoxMarginAt BoxTrial.VBox10268.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10268.whole_ok BoxTrial.VBox10268.node_checks (by decide +kernel)
theorem marginK_10268 : BoxMarginAt BoxTrial.VBox10268.target (floorOfK 4000 10268 BoxTrial.VBox10268.target) :=
  boxMarginAt_mono marginAt_10268 (by decide +kernel)
open private BoxTrial.VBox10269.whole_ok BoxTrial.VBox10269.node_checks BoxTrial.VBox10269.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10269
/-- archive line 10269: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10269 : BoxMarginAt BoxTrial.VBox10269.target (33/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10269.whole_ok BoxTrial.VBox10269.node_checks (by decide +kernel)
theorem marginK_10269 : BoxMarginAt BoxTrial.VBox10269.target (floorOfK 4000 10269 BoxTrial.VBox10269.target) :=
  boxMarginAt_mono marginAt_10269 (by decide +kernel)
open private BoxTrial.VBox10272.whole_ok BoxTrial.VBox10272.node_checks BoxTrial.VBox10272.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10272
/-- archive line 10272: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10272 : BoxMarginAt BoxTrial.VBox10272.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10272.whole_ok BoxTrial.VBox10272.node_checks (by decide +kernel)
theorem marginK_10272 : BoxMarginAt BoxTrial.VBox10272.target (floorOfK 4000 10272 BoxTrial.VBox10272.target) :=
  boxMarginAt_mono marginAt_10272 (by decide +kernel)
open private BoxTrial.VBox10273.whole_ok BoxTrial.VBox10273.node_checks BoxTrial.VBox10273.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10273
/-- archive line 10273: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10273 : BoxMarginAt BoxTrial.VBox10273.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10273.whole_ok BoxTrial.VBox10273.node_checks (by decide +kernel)
theorem marginK_10273 : BoxMarginAt BoxTrial.VBox10273.target (floorOfK 4000 10273 BoxTrial.VBox10273.target) :=
  boxMarginAt_mono marginAt_10273 (by decide +kernel)
open private BoxTrial.VBox10275.whole_ok BoxTrial.VBox10275.node_checks BoxTrial.VBox10275.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10275
/-- archive line 10275: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10275 : BoxMarginAt BoxTrial.VBox10275.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10275.whole_ok BoxTrial.VBox10275.node_checks (by decide +kernel)
theorem marginK_10275 : BoxMarginAt BoxTrial.VBox10275.target (floorOfK 4000 10275 BoxTrial.VBox10275.target) :=
  boxMarginAt_mono marginAt_10275 (by decide +kernel)
open private BoxTrial.VBox10276.whole_ok BoxTrial.VBox10276.node_checks BoxTrial.VBox10276.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10276
/-- archive line 10276: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10276 : BoxMarginAt BoxTrial.VBox10276.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10276.whole_ok BoxTrial.VBox10276.node_checks (by decide +kernel)
theorem marginK_10276 : BoxMarginAt BoxTrial.VBox10276.target (floorOfK 4000 10276 BoxTrial.VBox10276.target) :=
  boxMarginAt_mono marginAt_10276 (by decide +kernel)
open private BoxTrial.VBox10280.whole_ok BoxTrial.VBox10280.node_checks BoxTrial.VBox10280.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10280
/-- archive line 10280: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10280 : BoxMarginAt BoxTrial.VBox10280.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10280.whole_ok BoxTrial.VBox10280.node_checks (by decide +kernel)
theorem marginK_10280 : BoxMarginAt BoxTrial.VBox10280.target (floorOfK 4000 10280 BoxTrial.VBox10280.target) :=
  boxMarginAt_mono marginAt_10280 (by decide +kernel)
open private BoxTrial.VBox10281.whole_ok BoxTrial.VBox10281.node_checks BoxTrial.VBox10281.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10281
/-- archive line 10281: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10281 : BoxMarginAt BoxTrial.VBox10281.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10281.whole_ok BoxTrial.VBox10281.node_checks (by decide +kernel)
theorem marginK_10281 : BoxMarginAt BoxTrial.VBox10281.target (floorOfK 4000 10281 BoxTrial.VBox10281.target) :=
  boxMarginAt_mono marginAt_10281 (by decide +kernel)
open private BoxTrial.VBox10283.whole_ok BoxTrial.VBox10283.node_checks BoxTrial.VBox10283.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10283
/-- archive line 10283: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10283 : BoxMarginAt BoxTrial.VBox10283.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox10283.whole_ok BoxTrial.VBox10283.node_checks (by decide +kernel)
theorem marginK_10283 : BoxMarginAt BoxTrial.VBox10283.target (floorOfK 4000 10283 BoxTrial.VBox10283.target) :=
  boxMarginAt_mono marginAt_10283 (by decide +kernel)
open private BoxTrial.VBox10284.whole_ok BoxTrial.VBox10284.node_checks BoxTrial.VBox10284.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10284
/-- archive line 10284: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10284 : BoxMarginAt BoxTrial.VBox10284.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10284.whole_ok BoxTrial.VBox10284.node_checks (by decide +kernel)
theorem marginK_10284 : BoxMarginAt BoxTrial.VBox10284.target (floorOfK 4000 10284 BoxTrial.VBox10284.target) :=
  boxMarginAt_mono marginAt_10284 (by decide +kernel)
open private BoxTrial.VBox10287.whole_ok BoxTrial.VBox10287.node_checks BoxTrial.VBox10287.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10287
/-- archive line 10287: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10287 : BoxMarginAt BoxTrial.VBox10287.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10287.whole_ok BoxTrial.VBox10287.node_checks (by decide +kernel)
theorem marginK_10287 : BoxMarginAt BoxTrial.VBox10287.target (floorOfK 4000 10287 BoxTrial.VBox10287.target) :=
  boxMarginAt_mono marginAt_10287 (by decide +kernel)
open private BoxTrial.VBox10288.whole_ok BoxTrial.VBox10288.node_checks BoxTrial.VBox10288.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10288
/-- archive line 10288: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10288 : BoxMarginAt BoxTrial.VBox10288.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10288.whole_ok BoxTrial.VBox10288.node_checks (by decide +kernel)
theorem marginK_10288 : BoxMarginAt BoxTrial.VBox10288.target (floorOfK 4000 10288 BoxTrial.VBox10288.target) :=
  boxMarginAt_mono marginAt_10288 (by decide +kernel)
open private BoxTrial.VBox10290.whole_ok BoxTrial.VBox10290.node_checks BoxTrial.VBox10290.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10290
/-- archive line 10290: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10290 : BoxMarginAt BoxTrial.VBox10290.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10290.whole_ok BoxTrial.VBox10290.node_checks (by decide +kernel)
theorem marginK_10290 : BoxMarginAt BoxTrial.VBox10290.target (floorOfK 4000 10290 BoxTrial.VBox10290.target) :=
  boxMarginAt_mono marginAt_10290 (by decide +kernel)
open private BoxTrial.VBox10291.whole_ok BoxTrial.VBox10291.node_checks BoxTrial.VBox10291.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10291
/-- archive line 10291: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10291 : BoxMarginAt BoxTrial.VBox10291.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10291.whole_ok BoxTrial.VBox10291.node_checks (by decide +kernel)
theorem marginK_10291 : BoxMarginAt BoxTrial.VBox10291.target (floorOfK 4000 10291 BoxTrial.VBox10291.target) :=
  boxMarginAt_mono marginAt_10291 (by decide +kernel)
open private BoxTrial.VBox10296.whole_ok BoxTrial.VBox10296.node_checks BoxTrial.VBox10296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10296
/-- archive line 10296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10296 : BoxMarginAt BoxTrial.VBox10296.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10296.whole_ok BoxTrial.VBox10296.node_checks (by decide +kernel)
theorem marginK_10296 : BoxMarginAt BoxTrial.VBox10296.target (floorOfK 4000 10296 BoxTrial.VBox10296.target) :=
  boxMarginAt_mono marginAt_10296 (by decide +kernel)
open private BoxTrial.VBox10297.whole_ok BoxTrial.VBox10297.node_checks BoxTrial.VBox10297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10297
/-- archive line 10297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10297 : BoxMarginAt BoxTrial.VBox10297.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10297.whole_ok BoxTrial.VBox10297.node_checks (by decide +kernel)
theorem marginK_10297 : BoxMarginAt BoxTrial.VBox10297.target (floorOfK 4000 10297 BoxTrial.VBox10297.target) :=
  boxMarginAt_mono marginAt_10297 (by decide +kernel)
open private BoxTrial.VBox10299.whole_ok BoxTrial.VBox10299.node_checks BoxTrial.VBox10299.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10299
/-- archive line 10299: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10299 : BoxMarginAt BoxTrial.VBox10299.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10299.whole_ok BoxTrial.VBox10299.node_checks (by decide +kernel)
theorem marginK_10299 : BoxMarginAt BoxTrial.VBox10299.target (floorOfK 4000 10299 BoxTrial.VBox10299.target) :=
  boxMarginAt_mono marginAt_10299 (by decide +kernel)
open private BoxTrial.VBox10300.whole_ok BoxTrial.VBox10300.node_checks BoxTrial.VBox10300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10300
/-- archive line 10300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10300 : BoxMarginAt BoxTrial.VBox10300.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10300.whole_ok BoxTrial.VBox10300.node_checks (by decide +kernel)
theorem marginK_10300 : BoxMarginAt BoxTrial.VBox10300.target (floorOfK 4000 10300 BoxTrial.VBox10300.target) :=
  boxMarginAt_mono marginAt_10300 (by decide +kernel)
open private BoxTrial.VBox10303.whole_ok BoxTrial.VBox10303.node_checks BoxTrial.VBox10303.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10303
/-- archive line 10303: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10303 : BoxMarginAt BoxTrial.VBox10303.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10303.whole_ok BoxTrial.VBox10303.node_checks (by decide +kernel)
theorem marginK_10303 : BoxMarginAt BoxTrial.VBox10303.target (floorOfK 4000 10303 BoxTrial.VBox10303.target) :=
  boxMarginAt_mono marginAt_10303 (by decide +kernel)
open private BoxTrial.VBox10304.whole_ok BoxTrial.VBox10304.node_checks BoxTrial.VBox10304.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10304
/-- archive line 10304: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10304 : BoxMarginAt BoxTrial.VBox10304.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10304.whole_ok BoxTrial.VBox10304.node_checks (by decide +kernel)
theorem marginK_10304 : BoxMarginAt BoxTrial.VBox10304.target (floorOfK 4000 10304 BoxTrial.VBox10304.target) :=
  boxMarginAt_mono marginAt_10304 (by decide +kernel)
open private BoxTrial.VBox10306.whole_ok BoxTrial.VBox10306.node_checks BoxTrial.VBox10306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10306
/-- archive line 10306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10306 : BoxMarginAt BoxTrial.VBox10306.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10306.whole_ok BoxTrial.VBox10306.node_checks (by decide +kernel)
theorem marginK_10306 : BoxMarginAt BoxTrial.VBox10306.target (floorOfK 4000 10306 BoxTrial.VBox10306.target) :=
  boxMarginAt_mono marginAt_10306 (by decide +kernel)
open private BoxTrial.VBox10307.whole_ok BoxTrial.VBox10307.node_checks BoxTrial.VBox10307.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10307
/-- archive line 10307: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10307 : BoxMarginAt BoxTrial.VBox10307.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10307.whole_ok BoxTrial.VBox10307.node_checks (by decide +kernel)
theorem marginK_10307 : BoxMarginAt BoxTrial.VBox10307.target (floorOfK 4000 10307 BoxTrial.VBox10307.target) :=
  boxMarginAt_mono marginAt_10307 (by decide +kernel)
open private BoxTrial.VBox10311.whole_ok BoxTrial.VBox10311.node_checks BoxTrial.VBox10311.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10311
/-- archive line 10311: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10311 : BoxMarginAt BoxTrial.VBox10311.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10311.whole_ok BoxTrial.VBox10311.node_checks (by decide +kernel)
theorem marginK_10311 : BoxMarginAt BoxTrial.VBox10311.target (floorOfK 4000 10311 BoxTrial.VBox10311.target) :=
  boxMarginAt_mono marginAt_10311 (by decide +kernel)
open private BoxTrial.VBox10312.whole_ok BoxTrial.VBox10312.node_checks BoxTrial.VBox10312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10312
/-- archive line 10312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10312 : BoxMarginAt BoxTrial.VBox10312.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10312.whole_ok BoxTrial.VBox10312.node_checks (by decide +kernel)
theorem marginK_10312 : BoxMarginAt BoxTrial.VBox10312.target (floorOfK 4000 10312 BoxTrial.VBox10312.target) :=
  boxMarginAt_mono marginAt_10312 (by decide +kernel)
open private BoxTrial.VBox10314.whole_ok BoxTrial.VBox10314.node_checks BoxTrial.VBox10314.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10314
/-- archive line 10314: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10314 : BoxMarginAt BoxTrial.VBox10314.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10314.whole_ok BoxTrial.VBox10314.node_checks (by decide +kernel)
theorem marginK_10314 : BoxMarginAt BoxTrial.VBox10314.target (floorOfK 4000 10314 BoxTrial.VBox10314.target) :=
  boxMarginAt_mono marginAt_10314 (by decide +kernel)
open private BoxTrial.VBox10316.whole_ok BoxTrial.VBox10316.node_checks BoxTrial.VBox10316.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10316
/-- archive line 10316: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10316 : BoxMarginAt BoxTrial.VBox10316.target (23/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10316.whole_ok BoxTrial.VBox10316.node_checks (by decide +kernel)
theorem marginK_10316 : BoxMarginAt BoxTrial.VBox10316.target (floorOfK 4000 10316 BoxTrial.VBox10316.target) :=
  boxMarginAt_mono marginAt_10316 (by decide +kernel)
open private BoxTrial.VBox10317.whole_ok BoxTrial.VBox10317.node_checks BoxTrial.VBox10317.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10317
/-- archive line 10317: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10317 : BoxMarginAt BoxTrial.VBox10317.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10317.whole_ok BoxTrial.VBox10317.node_checks (by decide +kernel)
theorem marginK_10317 : BoxMarginAt BoxTrial.VBox10317.target (floorOfK 4000 10317 BoxTrial.VBox10317.target) :=
  boxMarginAt_mono marginAt_10317 (by decide +kernel)
open private BoxTrial.VBox10320.whole_ok BoxTrial.VBox10320.node_checks BoxTrial.VBox10320.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10320
/-- archive line 10320: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10320 : BoxMarginAt BoxTrial.VBox10320.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10320.whole_ok BoxTrial.VBox10320.node_checks (by decide +kernel)
theorem marginK_10320 : BoxMarginAt BoxTrial.VBox10320.target (floorOfK 4000 10320 BoxTrial.VBox10320.target) :=
  boxMarginAt_mono marginAt_10320 (by decide +kernel)
open private BoxTrial.VBox10321.whole_ok BoxTrial.VBox10321.node_checks BoxTrial.VBox10321.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10321
/-- archive line 10321: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10321 : BoxMarginAt BoxTrial.VBox10321.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10321.whole_ok BoxTrial.VBox10321.node_checks (by decide +kernel)
theorem marginK_10321 : BoxMarginAt BoxTrial.VBox10321.target (floorOfK 4000 10321 BoxTrial.VBox10321.target) :=
  boxMarginAt_mono marginAt_10321 (by decide +kernel)
end BoxTrial.VAt_c074
