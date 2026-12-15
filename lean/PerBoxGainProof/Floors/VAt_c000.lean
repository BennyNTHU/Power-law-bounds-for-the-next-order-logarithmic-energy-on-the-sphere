import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox47
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox48
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox55
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox59
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox62
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox63
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox122
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox125
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox126
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox134
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox157
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox164
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox165
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox170
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox177
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox178
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox181
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox191
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox194
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox195
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox197
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox199
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox200
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox214
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox217
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox230
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox239
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox240
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox246
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox252
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox255
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox256
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox261
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox262
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox264
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox265
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox270
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox274
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox277
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox278
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox289
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox290
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox292
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox293
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox296
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox297
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox299
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox300
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox304
import PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox306
namespace BoxTrial.VAt_c000
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox47.whole_ok BoxTrial.VBox47.node_checks BoxTrial.VBox47.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox47
/-- archive line 47: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_47 : BoxMarginAt BoxTrial.VBox47.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox47.whole_ok BoxTrial.VBox47.node_checks (by decide +kernel)
theorem marginK_47 : BoxMarginAt BoxTrial.VBox47.target (floorOfK 4000 47 BoxTrial.VBox47.target) :=
  boxMarginAt_mono marginAt_47 (by decide +kernel)
open private BoxTrial.VBox48.whole_ok BoxTrial.VBox48.node_checks BoxTrial.VBox48.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox48
/-- archive line 48: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_48 : BoxMarginAt BoxTrial.VBox48.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox48.whole_ok BoxTrial.VBox48.node_checks (by decide +kernel)
theorem marginK_48 : BoxMarginAt BoxTrial.VBox48.target (floorOfK 4000 48 BoxTrial.VBox48.target) :=
  boxMarginAt_mono marginAt_48 (by decide +kernel)
open private BoxTrial.VBox55.whole_ok BoxTrial.VBox55.node_checks BoxTrial.VBox55.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox55
/-- archive line 55: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_55 : BoxMarginAt BoxTrial.VBox55.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox55.whole_ok BoxTrial.VBox55.node_checks (by decide +kernel)
theorem marginK_55 : BoxMarginAt BoxTrial.VBox55.target (floorOfK 4000 55 BoxTrial.VBox55.target) :=
  boxMarginAt_mono marginAt_55 (by decide +kernel)
open private BoxTrial.VBox59.whole_ok BoxTrial.VBox59.node_checks BoxTrial.VBox59.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox59
/-- archive line 59: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_59 : BoxMarginAt BoxTrial.VBox59.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox59.whole_ok BoxTrial.VBox59.node_checks (by decide +kernel)
theorem marginK_59 : BoxMarginAt BoxTrial.VBox59.target (floorOfK 4000 59 BoxTrial.VBox59.target) :=
  boxMarginAt_mono marginAt_59 (by decide +kernel)
open private BoxTrial.VBox62.whole_ok BoxTrial.VBox62.node_checks BoxTrial.VBox62.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox62
/-- archive line 62: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_62 : BoxMarginAt BoxTrial.VBox62.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox62.whole_ok BoxTrial.VBox62.node_checks (by decide +kernel)
theorem marginK_62 : BoxMarginAt BoxTrial.VBox62.target (floorOfK 4000 62 BoxTrial.VBox62.target) :=
  boxMarginAt_mono marginAt_62 (by decide +kernel)
open private BoxTrial.VBox63.whole_ok BoxTrial.VBox63.node_checks BoxTrial.VBox63.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox63
/-- archive line 63: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_63 : BoxMarginAt BoxTrial.VBox63.target (7/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox63.whole_ok BoxTrial.VBox63.node_checks (by decide +kernel)
theorem marginK_63 : BoxMarginAt BoxTrial.VBox63.target (floorOfK 4000 63 BoxTrial.VBox63.target) :=
  boxMarginAt_mono marginAt_63 (by decide +kernel)
open private BoxTrial.VBox122.whole_ok BoxTrial.VBox122.node_checks BoxTrial.VBox122.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox122
/-- archive line 122: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_122 : BoxMarginAt BoxTrial.VBox122.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox122.whole_ok BoxTrial.VBox122.node_checks (by decide +kernel)
theorem marginK_122 : BoxMarginAt BoxTrial.VBox122.target (floorOfK 4000 122 BoxTrial.VBox122.target) :=
  boxMarginAt_mono marginAt_122 (by decide +kernel)
open private BoxTrial.VBox125.whole_ok BoxTrial.VBox125.node_checks BoxTrial.VBox125.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox125
/-- archive line 125: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_125 : BoxMarginAt BoxTrial.VBox125.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox125.whole_ok BoxTrial.VBox125.node_checks (by decide +kernel)
theorem marginK_125 : BoxMarginAt BoxTrial.VBox125.target (floorOfK 4000 125 BoxTrial.VBox125.target) :=
  boxMarginAt_mono marginAt_125 (by decide +kernel)
open private BoxTrial.VBox126.whole_ok BoxTrial.VBox126.node_checks BoxTrial.VBox126.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox126
/-- archive line 126: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_126 : BoxMarginAt BoxTrial.VBox126.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox126.whole_ok BoxTrial.VBox126.node_checks (by decide +kernel)
theorem marginK_126 : BoxMarginAt BoxTrial.VBox126.target (floorOfK 4000 126 BoxTrial.VBox126.target) :=
  boxMarginAt_mono marginAt_126 (by decide +kernel)
open private BoxTrial.VBox134.whole_ok BoxTrial.VBox134.node_checks BoxTrial.VBox134.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox134
/-- archive line 134: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_134 : BoxMarginAt BoxTrial.VBox134.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox134.whole_ok BoxTrial.VBox134.node_checks (by decide +kernel)
theorem marginK_134 : BoxMarginAt BoxTrial.VBox134.target (floorOfK 4000 134 BoxTrial.VBox134.target) :=
  boxMarginAt_mono marginAt_134 (by decide +kernel)
open private BoxTrial.VBox157.whole_ok BoxTrial.VBox157.node_checks BoxTrial.VBox157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox157
/-- archive line 157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_157 : BoxMarginAt BoxTrial.VBox157.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox157.whole_ok BoxTrial.VBox157.node_checks (by decide +kernel)
theorem marginK_157 : BoxMarginAt BoxTrial.VBox157.target (floorOfK 4000 157 BoxTrial.VBox157.target) :=
  boxMarginAt_mono marginAt_157 (by decide +kernel)
open private BoxTrial.VBox164.whole_ok BoxTrial.VBox164.node_checks BoxTrial.VBox164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox164
/-- archive line 164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_164 : BoxMarginAt BoxTrial.VBox164.target (7/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox164.whole_ok BoxTrial.VBox164.node_checks (by decide +kernel)
theorem marginK_164 : BoxMarginAt BoxTrial.VBox164.target (floorOfK 4000 164 BoxTrial.VBox164.target) :=
  boxMarginAt_mono marginAt_164 (by decide +kernel)
open private BoxTrial.VBox165.whole_ok BoxTrial.VBox165.node_checks BoxTrial.VBox165.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox165
/-- archive line 165: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_165 : BoxMarginAt BoxTrial.VBox165.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox165.whole_ok BoxTrial.VBox165.node_checks (by decide +kernel)
theorem marginK_165 : BoxMarginAt BoxTrial.VBox165.target (floorOfK 4000 165 BoxTrial.VBox165.target) :=
  boxMarginAt_mono marginAt_165 (by decide +kernel)
open private BoxTrial.VBox170.whole_ok BoxTrial.VBox170.node_checks BoxTrial.VBox170.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox170
/-- archive line 170: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_170 : BoxMarginAt BoxTrial.VBox170.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox170.whole_ok BoxTrial.VBox170.node_checks (by decide +kernel)
theorem marginK_170 : BoxMarginAt BoxTrial.VBox170.target (floorOfK 4000 170 BoxTrial.VBox170.target) :=
  boxMarginAt_mono marginAt_170 (by decide +kernel)
open private BoxTrial.VBox177.whole_ok BoxTrial.VBox177.node_checks BoxTrial.VBox177.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox177
/-- archive line 177: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_177 : BoxMarginAt BoxTrial.VBox177.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox177.whole_ok BoxTrial.VBox177.node_checks (by decide +kernel)
theorem marginK_177 : BoxMarginAt BoxTrial.VBox177.target (floorOfK 4000 177 BoxTrial.VBox177.target) :=
  boxMarginAt_mono marginAt_177 (by decide +kernel)
open private BoxTrial.VBox178.whole_ok BoxTrial.VBox178.node_checks BoxTrial.VBox178.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox178
/-- archive line 178: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_178 : BoxMarginAt BoxTrial.VBox178.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox178.whole_ok BoxTrial.VBox178.node_checks (by decide +kernel)
theorem marginK_178 : BoxMarginAt BoxTrial.VBox178.target (floorOfK 4000 178 BoxTrial.VBox178.target) :=
  boxMarginAt_mono marginAt_178 (by decide +kernel)
open private BoxTrial.VBox181.whole_ok BoxTrial.VBox181.node_checks BoxTrial.VBox181.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox181
/-- archive line 181: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_181 : BoxMarginAt BoxTrial.VBox181.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox181.whole_ok BoxTrial.VBox181.node_checks (by decide +kernel)
theorem marginK_181 : BoxMarginAt BoxTrial.VBox181.target (floorOfK 4000 181 BoxTrial.VBox181.target) :=
  boxMarginAt_mono marginAt_181 (by decide +kernel)
open private BoxTrial.VBox191.whole_ok BoxTrial.VBox191.node_checks BoxTrial.VBox191.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox191
/-- archive line 191: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_191 : BoxMarginAt BoxTrial.VBox191.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox191.whole_ok BoxTrial.VBox191.node_checks (by decide +kernel)
theorem marginK_191 : BoxMarginAt BoxTrial.VBox191.target (floorOfK 4000 191 BoxTrial.VBox191.target) :=
  boxMarginAt_mono marginAt_191 (by decide +kernel)
open private BoxTrial.VBox194.whole_ok BoxTrial.VBox194.node_checks BoxTrial.VBox194.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox194
/-- archive line 194: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_194 : BoxMarginAt BoxTrial.VBox194.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox194.whole_ok BoxTrial.VBox194.node_checks (by decide +kernel)
theorem marginK_194 : BoxMarginAt BoxTrial.VBox194.target (floorOfK 4000 194 BoxTrial.VBox194.target) :=
  boxMarginAt_mono marginAt_194 (by decide +kernel)
open private BoxTrial.VBox195.whole_ok BoxTrial.VBox195.node_checks BoxTrial.VBox195.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox195
/-- archive line 195: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_195 : BoxMarginAt BoxTrial.VBox195.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox195.whole_ok BoxTrial.VBox195.node_checks (by decide +kernel)
theorem marginK_195 : BoxMarginAt BoxTrial.VBox195.target (floorOfK 4000 195 BoxTrial.VBox195.target) :=
  boxMarginAt_mono marginAt_195 (by decide +kernel)
open private BoxTrial.VBox197.whole_ok BoxTrial.VBox197.node_checks BoxTrial.VBox197.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox197
/-- archive line 197: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_197 : BoxMarginAt BoxTrial.VBox197.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox197.whole_ok BoxTrial.VBox197.node_checks (by decide +kernel)
theorem marginK_197 : BoxMarginAt BoxTrial.VBox197.target (floorOfK 4000 197 BoxTrial.VBox197.target) :=
  boxMarginAt_mono marginAt_197 (by decide +kernel)
open private BoxTrial.VBox199.whole_ok BoxTrial.VBox199.node_checks BoxTrial.VBox199.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox199
/-- archive line 199: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_199 : BoxMarginAt BoxTrial.VBox199.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox199.whole_ok BoxTrial.VBox199.node_checks (by decide +kernel)
theorem marginK_199 : BoxMarginAt BoxTrial.VBox199.target (floorOfK 4000 199 BoxTrial.VBox199.target) :=
  boxMarginAt_mono marginAt_199 (by decide +kernel)
open private BoxTrial.VBox200.whole_ok BoxTrial.VBox200.node_checks BoxTrial.VBox200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox200
/-- archive line 200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_200 : BoxMarginAt BoxTrial.VBox200.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox200.whole_ok BoxTrial.VBox200.node_checks (by decide +kernel)
theorem marginK_200 : BoxMarginAt BoxTrial.VBox200.target (floorOfK 4000 200 BoxTrial.VBox200.target) :=
  boxMarginAt_mono marginAt_200 (by decide +kernel)
open private BoxTrial.VBox214.whole_ok BoxTrial.VBox214.node_checks BoxTrial.VBox214.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox214
/-- archive line 214: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_214 : BoxMarginAt BoxTrial.VBox214.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox214.whole_ok BoxTrial.VBox214.node_checks (by decide +kernel)
theorem marginK_214 : BoxMarginAt BoxTrial.VBox214.target (floorOfK 4000 214 BoxTrial.VBox214.target) :=
  boxMarginAt_mono marginAt_214 (by decide +kernel)
open private BoxTrial.VBox217.whole_ok BoxTrial.VBox217.node_checks BoxTrial.VBox217.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox217
/-- archive line 217: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_217 : BoxMarginAt BoxTrial.VBox217.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox217.whole_ok BoxTrial.VBox217.node_checks (by decide +kernel)
theorem marginK_217 : BoxMarginAt BoxTrial.VBox217.target (floorOfK 4000 217 BoxTrial.VBox217.target) :=
  boxMarginAt_mono marginAt_217 (by decide +kernel)
open private BoxTrial.VBox230.whole_ok BoxTrial.VBox230.node_checks BoxTrial.VBox230.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox230
/-- archive line 230: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_230 : BoxMarginAt BoxTrial.VBox230.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox230.whole_ok BoxTrial.VBox230.node_checks (by decide +kernel)
theorem marginK_230 : BoxMarginAt BoxTrial.VBox230.target (floorOfK 4000 230 BoxTrial.VBox230.target) :=
  boxMarginAt_mono marginAt_230 (by decide +kernel)
open private BoxTrial.VBox239.whole_ok BoxTrial.VBox239.node_checks BoxTrial.VBox239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox239
/-- archive line 239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_239 : BoxMarginAt BoxTrial.VBox239.target (31/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox239.whole_ok BoxTrial.VBox239.node_checks (by decide +kernel)
theorem marginK_239 : BoxMarginAt BoxTrial.VBox239.target (floorOfK 4000 239 BoxTrial.VBox239.target) :=
  boxMarginAt_mono marginAt_239 (by decide +kernel)
open private BoxTrial.VBox240.whole_ok BoxTrial.VBox240.node_checks BoxTrial.VBox240.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox240
/-- archive line 240: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_240 : BoxMarginAt BoxTrial.VBox240.target (7/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox240.whole_ok BoxTrial.VBox240.node_checks (by decide +kernel)
theorem marginK_240 : BoxMarginAt BoxTrial.VBox240.target (floorOfK 4000 240 BoxTrial.VBox240.target) :=
  boxMarginAt_mono marginAt_240 (by decide +kernel)
open private BoxTrial.VBox246.whole_ok BoxTrial.VBox246.node_checks BoxTrial.VBox246.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox246
/-- archive line 246: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_246 : BoxMarginAt BoxTrial.VBox246.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox246.whole_ok BoxTrial.VBox246.node_checks (by decide +kernel)
theorem marginK_246 : BoxMarginAt BoxTrial.VBox246.target (floorOfK 4000 246 BoxTrial.VBox246.target) :=
  boxMarginAt_mono marginAt_246 (by decide +kernel)
open private BoxTrial.VBox252.whole_ok BoxTrial.VBox252.node_checks BoxTrial.VBox252.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox252
/-- archive line 252: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_252 : BoxMarginAt BoxTrial.VBox252.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox252.whole_ok BoxTrial.VBox252.node_checks (by decide +kernel)
theorem marginK_252 : BoxMarginAt BoxTrial.VBox252.target (floorOfK 4000 252 BoxTrial.VBox252.target) :=
  boxMarginAt_mono marginAt_252 (by decide +kernel)
open private BoxTrial.VBox255.whole_ok BoxTrial.VBox255.node_checks BoxTrial.VBox255.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox255
/-- archive line 255: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_255 : BoxMarginAt BoxTrial.VBox255.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox255.whole_ok BoxTrial.VBox255.node_checks (by decide +kernel)
theorem marginK_255 : BoxMarginAt BoxTrial.VBox255.target (floorOfK 4000 255 BoxTrial.VBox255.target) :=
  boxMarginAt_mono marginAt_255 (by decide +kernel)
open private BoxTrial.VBox256.whole_ok BoxTrial.VBox256.node_checks BoxTrial.VBox256.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox256
/-- archive line 256: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_256 : BoxMarginAt BoxTrial.VBox256.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox256.whole_ok BoxTrial.VBox256.node_checks (by decide +kernel)
theorem marginK_256 : BoxMarginAt BoxTrial.VBox256.target (floorOfK 4000 256 BoxTrial.VBox256.target) :=
  boxMarginAt_mono marginAt_256 (by decide +kernel)
open private BoxTrial.VBox261.whole_ok BoxTrial.VBox261.node_checks BoxTrial.VBox261.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox261
/-- archive line 261: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_261 : BoxMarginAt BoxTrial.VBox261.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox261.whole_ok BoxTrial.VBox261.node_checks (by decide +kernel)
theorem marginK_261 : BoxMarginAt BoxTrial.VBox261.target (floorOfK 4000 261 BoxTrial.VBox261.target) :=
  boxMarginAt_mono marginAt_261 (by decide +kernel)
open private BoxTrial.VBox262.whole_ok BoxTrial.VBox262.node_checks BoxTrial.VBox262.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox262
/-- archive line 262: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_262 : BoxMarginAt BoxTrial.VBox262.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox262.whole_ok BoxTrial.VBox262.node_checks (by decide +kernel)
theorem marginK_262 : BoxMarginAt BoxTrial.VBox262.target (floorOfK 4000 262 BoxTrial.VBox262.target) :=
  boxMarginAt_mono marginAt_262 (by decide +kernel)
open private BoxTrial.VBox264.whole_ok BoxTrial.VBox264.node_checks BoxTrial.VBox264.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox264
/-- archive line 264: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_264 : BoxMarginAt BoxTrial.VBox264.target (11/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox264.whole_ok BoxTrial.VBox264.node_checks (by decide +kernel)
theorem marginK_264 : BoxMarginAt BoxTrial.VBox264.target (floorOfK 4000 264 BoxTrial.VBox264.target) :=
  boxMarginAt_mono marginAt_264 (by decide +kernel)
open private BoxTrial.VBox265.whole_ok BoxTrial.VBox265.node_checks BoxTrial.VBox265.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox265
/-- archive line 265: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_265 : BoxMarginAt BoxTrial.VBox265.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox265.whole_ok BoxTrial.VBox265.node_checks (by decide +kernel)
theorem marginK_265 : BoxMarginAt BoxTrial.VBox265.target (floorOfK 4000 265 BoxTrial.VBox265.target) :=
  boxMarginAt_mono marginAt_265 (by decide +kernel)
open private BoxTrial.VBox270.whole_ok BoxTrial.VBox270.node_checks BoxTrial.VBox270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox270
/-- archive line 270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_270 : BoxMarginAt BoxTrial.VBox270.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox270.whole_ok BoxTrial.VBox270.node_checks (by decide +kernel)
theorem marginK_270 : BoxMarginAt BoxTrial.VBox270.target (floorOfK 4000 270 BoxTrial.VBox270.target) :=
  boxMarginAt_mono marginAt_270 (by decide +kernel)
open private BoxTrial.VBox274.whole_ok BoxTrial.VBox274.node_checks BoxTrial.VBox274.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox274
/-- archive line 274: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_274 : BoxMarginAt BoxTrial.VBox274.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox274.whole_ok BoxTrial.VBox274.node_checks (by decide +kernel)
theorem marginK_274 : BoxMarginAt BoxTrial.VBox274.target (floorOfK 4000 274 BoxTrial.VBox274.target) :=
  boxMarginAt_mono marginAt_274 (by decide +kernel)
open private BoxTrial.VBox277.whole_ok BoxTrial.VBox277.node_checks BoxTrial.VBox277.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox277
/-- archive line 277: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_277 : BoxMarginAt BoxTrial.VBox277.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox277.whole_ok BoxTrial.VBox277.node_checks (by decide +kernel)
theorem marginK_277 : BoxMarginAt BoxTrial.VBox277.target (floorOfK 4000 277 BoxTrial.VBox277.target) :=
  boxMarginAt_mono marginAt_277 (by decide +kernel)
open private BoxTrial.VBox278.whole_ok BoxTrial.VBox278.node_checks BoxTrial.VBox278.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox278
/-- archive line 278: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_278 : BoxMarginAt BoxTrial.VBox278.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox278.whole_ok BoxTrial.VBox278.node_checks (by decide +kernel)
theorem marginK_278 : BoxMarginAt BoxTrial.VBox278.target (floorOfK 4000 278 BoxTrial.VBox278.target) :=
  boxMarginAt_mono marginAt_278 (by decide +kernel)
open private BoxTrial.VBox289.whole_ok BoxTrial.VBox289.node_checks BoxTrial.VBox289.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox289
/-- archive line 289: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_289 : BoxMarginAt BoxTrial.VBox289.target (1/20 : ℚ) :=
  valueMarginAt BoxTrial.VBox289.whole_ok BoxTrial.VBox289.node_checks (by decide +kernel)
theorem marginK_289 : BoxMarginAt BoxTrial.VBox289.target (floorOfK 4000 289 BoxTrial.VBox289.target) :=
  boxMarginAt_mono marginAt_289 (by decide +kernel)
open private BoxTrial.VBox290.whole_ok BoxTrial.VBox290.node_checks BoxTrial.VBox290.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox290
/-- archive line 290: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_290 : BoxMarginAt BoxTrial.VBox290.target (43/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox290.whole_ok BoxTrial.VBox290.node_checks (by decide +kernel)
theorem marginK_290 : BoxMarginAt BoxTrial.VBox290.target (floorOfK 4000 290 BoxTrial.VBox290.target) :=
  boxMarginAt_mono marginAt_290 (by decide +kernel)
open private BoxTrial.VBox292.whole_ok BoxTrial.VBox292.node_checks BoxTrial.VBox292.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox292
/-- archive line 292: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_292 : BoxMarginAt BoxTrial.VBox292.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox292.whole_ok BoxTrial.VBox292.node_checks (by decide +kernel)
theorem marginK_292 : BoxMarginAt BoxTrial.VBox292.target (floorOfK 4000 292 BoxTrial.VBox292.target) :=
  boxMarginAt_mono marginAt_292 (by decide +kernel)
open private BoxTrial.VBox293.whole_ok BoxTrial.VBox293.node_checks BoxTrial.VBox293.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox293
/-- archive line 293: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_293 : BoxMarginAt BoxTrial.VBox293.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox293.whole_ok BoxTrial.VBox293.node_checks (by decide +kernel)
theorem marginK_293 : BoxMarginAt BoxTrial.VBox293.target (floorOfK 4000 293 BoxTrial.VBox293.target) :=
  boxMarginAt_mono marginAt_293 (by decide +kernel)
open private BoxTrial.VBox296.whole_ok BoxTrial.VBox296.node_checks BoxTrial.VBox296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox296
/-- archive line 296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_296 : BoxMarginAt BoxTrial.VBox296.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox296.whole_ok BoxTrial.VBox296.node_checks (by decide +kernel)
theorem marginK_296 : BoxMarginAt BoxTrial.VBox296.target (floorOfK 4000 296 BoxTrial.VBox296.target) :=
  boxMarginAt_mono marginAt_296 (by decide +kernel)
open private BoxTrial.VBox297.whole_ok BoxTrial.VBox297.node_checks BoxTrial.VBox297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox297
/-- archive line 297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_297 : BoxMarginAt BoxTrial.VBox297.target (3/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox297.whole_ok BoxTrial.VBox297.node_checks (by decide +kernel)
theorem marginK_297 : BoxMarginAt BoxTrial.VBox297.target (floorOfK 4000 297 BoxTrial.VBox297.target) :=
  boxMarginAt_mono marginAt_297 (by decide +kernel)
open private BoxTrial.VBox299.whole_ok BoxTrial.VBox299.node_checks BoxTrial.VBox299.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox299
/-- archive line 299: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_299 : BoxMarginAt BoxTrial.VBox299.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox299.whole_ok BoxTrial.VBox299.node_checks (by decide +kernel)
theorem marginK_299 : BoxMarginAt BoxTrial.VBox299.target (floorOfK 4000 299 BoxTrial.VBox299.target) :=
  boxMarginAt_mono marginAt_299 (by decide +kernel)
open private BoxTrial.VBox300.whole_ok BoxTrial.VBox300.node_checks BoxTrial.VBox300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox300
/-- archive line 300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_300 : BoxMarginAt BoxTrial.VBox300.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox300.whole_ok BoxTrial.VBox300.node_checks (by decide +kernel)
theorem marginK_300 : BoxMarginAt BoxTrial.VBox300.target (floorOfK 4000 300 BoxTrial.VBox300.target) :=
  boxMarginAt_mono marginAt_300 (by decide +kernel)
open private BoxTrial.VBox304.whole_ok BoxTrial.VBox304.node_checks BoxTrial.VBox304.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox304
/-- archive line 304: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_304 : BoxMarginAt BoxTrial.VBox304.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox304.whole_ok BoxTrial.VBox304.node_checks (by decide +kernel)
theorem marginK_304 : BoxMarginAt BoxTrial.VBox304.target (floorOfK 4000 304 BoxTrial.VBox304.target) :=
  boxMarginAt_mono marginAt_304 (by decide +kernel)
open private BoxTrial.VBox306.whole_ok BoxTrial.VBox306.node_checks BoxTrial.VBox306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R00.VBox306
/-- archive line 306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_306 : BoxMarginAt BoxTrial.VBox306.target (21/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox306.whole_ok BoxTrial.VBox306.node_checks (by decide +kernel)
theorem marginK_306 : BoxMarginAt BoxTrial.VBox306.target (floorOfK 4000 306 BoxTrial.VBox306.target) :=
  boxMarginAt_mono marginAt_306 (by decide +kernel)
end BoxTrial.VAt_c000
