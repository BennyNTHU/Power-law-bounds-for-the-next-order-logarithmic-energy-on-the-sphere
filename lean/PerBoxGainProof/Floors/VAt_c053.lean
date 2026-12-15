import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7210
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7214
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7215
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7217
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7218
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7221
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7222
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7224
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7225
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7232
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7233
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7235
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7236
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7239
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7240
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7242
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7243
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7247
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7248
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7250
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7251
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7254
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7255
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7257
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7263
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7264
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7266
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7267
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7270
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7271
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7273
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7278
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7287
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7288
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7290
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7291
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7294
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7295
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7297
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7298
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7302
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7303
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7305
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7309
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7311
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7315
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7322
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7323
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7325
import PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7329
namespace BoxTrial.VAt_c053
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox7210.whole_ok BoxTrial.VBox7210.node_checks BoxTrial.VBox7210.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7210
/-- archive line 7210: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7210 : BoxMarginAt BoxTrial.VBox7210.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7210.whole_ok BoxTrial.VBox7210.node_checks (by decide +kernel)
theorem marginK_7210 : BoxMarginAt BoxTrial.VBox7210.target (floorOfK 4000 7210 BoxTrial.VBox7210.target) :=
  boxMarginAt_mono marginAt_7210 (by decide +kernel)
open private BoxTrial.VBox7214.whole_ok BoxTrial.VBox7214.node_checks BoxTrial.VBox7214.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7214
/-- archive line 7214: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7214 : BoxMarginAt BoxTrial.VBox7214.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7214.whole_ok BoxTrial.VBox7214.node_checks (by decide +kernel)
theorem marginK_7214 : BoxMarginAt BoxTrial.VBox7214.target (floorOfK 4000 7214 BoxTrial.VBox7214.target) :=
  boxMarginAt_mono marginAt_7214 (by decide +kernel)
open private BoxTrial.VBox7215.whole_ok BoxTrial.VBox7215.node_checks BoxTrial.VBox7215.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7215
/-- archive line 7215: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7215 : BoxMarginAt BoxTrial.VBox7215.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7215.whole_ok BoxTrial.VBox7215.node_checks (by decide +kernel)
theorem marginK_7215 : BoxMarginAt BoxTrial.VBox7215.target (floorOfK 4000 7215 BoxTrial.VBox7215.target) :=
  boxMarginAt_mono marginAt_7215 (by decide +kernel)
open private BoxTrial.VBox7217.whole_ok BoxTrial.VBox7217.node_checks BoxTrial.VBox7217.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7217
/-- archive line 7217: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7217 : BoxMarginAt BoxTrial.VBox7217.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7217.whole_ok BoxTrial.VBox7217.node_checks (by decide +kernel)
theorem marginK_7217 : BoxMarginAt BoxTrial.VBox7217.target (floorOfK 4000 7217 BoxTrial.VBox7217.target) :=
  boxMarginAt_mono marginAt_7217 (by decide +kernel)
open private BoxTrial.VBox7218.whole_ok BoxTrial.VBox7218.node_checks BoxTrial.VBox7218.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7218
/-- archive line 7218: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7218 : BoxMarginAt BoxTrial.VBox7218.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7218.whole_ok BoxTrial.VBox7218.node_checks (by decide +kernel)
theorem marginK_7218 : BoxMarginAt BoxTrial.VBox7218.target (floorOfK 4000 7218 BoxTrial.VBox7218.target) :=
  boxMarginAt_mono marginAt_7218 (by decide +kernel)
open private BoxTrial.VBox7221.whole_ok BoxTrial.VBox7221.node_checks BoxTrial.VBox7221.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7221
/-- archive line 7221: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7221 : BoxMarginAt BoxTrial.VBox7221.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7221.whole_ok BoxTrial.VBox7221.node_checks (by decide +kernel)
theorem marginK_7221 : BoxMarginAt BoxTrial.VBox7221.target (floorOfK 4000 7221 BoxTrial.VBox7221.target) :=
  boxMarginAt_mono marginAt_7221 (by decide +kernel)
open private BoxTrial.VBox7222.whole_ok BoxTrial.VBox7222.node_checks BoxTrial.VBox7222.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7222
/-- archive line 7222: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7222 : BoxMarginAt BoxTrial.VBox7222.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7222.whole_ok BoxTrial.VBox7222.node_checks (by decide +kernel)
theorem marginK_7222 : BoxMarginAt BoxTrial.VBox7222.target (floorOfK 4000 7222 BoxTrial.VBox7222.target) :=
  boxMarginAt_mono marginAt_7222 (by decide +kernel)
open private BoxTrial.VBox7224.whole_ok BoxTrial.VBox7224.node_checks BoxTrial.VBox7224.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7224
/-- archive line 7224: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7224 : BoxMarginAt BoxTrial.VBox7224.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7224.whole_ok BoxTrial.VBox7224.node_checks (by decide +kernel)
theorem marginK_7224 : BoxMarginAt BoxTrial.VBox7224.target (floorOfK 4000 7224 BoxTrial.VBox7224.target) :=
  boxMarginAt_mono marginAt_7224 (by decide +kernel)
open private BoxTrial.VBox7225.whole_ok BoxTrial.VBox7225.node_checks BoxTrial.VBox7225.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7225
/-- archive line 7225: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7225 : BoxMarginAt BoxTrial.VBox7225.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox7225.whole_ok BoxTrial.VBox7225.node_checks (by decide +kernel)
theorem marginK_7225 : BoxMarginAt BoxTrial.VBox7225.target (floorOfK 4000 7225 BoxTrial.VBox7225.target) :=
  boxMarginAt_mono marginAt_7225 (by decide +kernel)
open private BoxTrial.VBox7232.whole_ok BoxTrial.VBox7232.node_checks BoxTrial.VBox7232.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7232
/-- archive line 7232: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7232 : BoxMarginAt BoxTrial.VBox7232.target (1/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7232.whole_ok BoxTrial.VBox7232.node_checks (by decide +kernel)
theorem marginK_7232 : BoxMarginAt BoxTrial.VBox7232.target (floorOfK 4000 7232 BoxTrial.VBox7232.target) :=
  boxMarginAt_mono marginAt_7232 (by decide +kernel)
open private BoxTrial.VBox7233.whole_ok BoxTrial.VBox7233.node_checks BoxTrial.VBox7233.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7233
/-- archive line 7233: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7233 : BoxMarginAt BoxTrial.VBox7233.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7233.whole_ok BoxTrial.VBox7233.node_checks (by decide +kernel)
theorem marginK_7233 : BoxMarginAt BoxTrial.VBox7233.target (floorOfK 4000 7233 BoxTrial.VBox7233.target) :=
  boxMarginAt_mono marginAt_7233 (by decide +kernel)
open private BoxTrial.VBox7235.whole_ok BoxTrial.VBox7235.node_checks BoxTrial.VBox7235.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7235
/-- archive line 7235: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7235 : BoxMarginAt BoxTrial.VBox7235.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7235.whole_ok BoxTrial.VBox7235.node_checks (by decide +kernel)
theorem marginK_7235 : BoxMarginAt BoxTrial.VBox7235.target (floorOfK 4000 7235 BoxTrial.VBox7235.target) :=
  boxMarginAt_mono marginAt_7235 (by decide +kernel)
open private BoxTrial.VBox7236.whole_ok BoxTrial.VBox7236.node_checks BoxTrial.VBox7236.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7236
/-- archive line 7236: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7236 : BoxMarginAt BoxTrial.VBox7236.target (9/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7236.whole_ok BoxTrial.VBox7236.node_checks (by decide +kernel)
theorem marginK_7236 : BoxMarginAt BoxTrial.VBox7236.target (floorOfK 4000 7236 BoxTrial.VBox7236.target) :=
  boxMarginAt_mono marginAt_7236 (by decide +kernel)
open private BoxTrial.VBox7239.whole_ok BoxTrial.VBox7239.node_checks BoxTrial.VBox7239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7239
/-- archive line 7239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7239 : BoxMarginAt BoxTrial.VBox7239.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7239.whole_ok BoxTrial.VBox7239.node_checks (by decide +kernel)
theorem marginK_7239 : BoxMarginAt BoxTrial.VBox7239.target (floorOfK 4000 7239 BoxTrial.VBox7239.target) :=
  boxMarginAt_mono marginAt_7239 (by decide +kernel)
open private BoxTrial.VBox7240.whole_ok BoxTrial.VBox7240.node_checks BoxTrial.VBox7240.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7240
/-- archive line 7240: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7240 : BoxMarginAt BoxTrial.VBox7240.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7240.whole_ok BoxTrial.VBox7240.node_checks (by decide +kernel)
theorem marginK_7240 : BoxMarginAt BoxTrial.VBox7240.target (floorOfK 4000 7240 BoxTrial.VBox7240.target) :=
  boxMarginAt_mono marginAt_7240 (by decide +kernel)
open private BoxTrial.VBox7242.whole_ok BoxTrial.VBox7242.node_checks BoxTrial.VBox7242.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7242
/-- archive line 7242: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7242 : BoxMarginAt BoxTrial.VBox7242.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7242.whole_ok BoxTrial.VBox7242.node_checks (by decide +kernel)
theorem marginK_7242 : BoxMarginAt BoxTrial.VBox7242.target (floorOfK 4000 7242 BoxTrial.VBox7242.target) :=
  boxMarginAt_mono marginAt_7242 (by decide +kernel)
open private BoxTrial.VBox7243.whole_ok BoxTrial.VBox7243.node_checks BoxTrial.VBox7243.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7243
/-- archive line 7243: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7243 : BoxMarginAt BoxTrial.VBox7243.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7243.whole_ok BoxTrial.VBox7243.node_checks (by decide +kernel)
theorem marginK_7243 : BoxMarginAt BoxTrial.VBox7243.target (floorOfK 4000 7243 BoxTrial.VBox7243.target) :=
  boxMarginAt_mono marginAt_7243 (by decide +kernel)
open private BoxTrial.VBox7247.whole_ok BoxTrial.VBox7247.node_checks BoxTrial.VBox7247.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7247
/-- archive line 7247: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7247 : BoxMarginAt BoxTrial.VBox7247.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7247.whole_ok BoxTrial.VBox7247.node_checks (by decide +kernel)
theorem marginK_7247 : BoxMarginAt BoxTrial.VBox7247.target (floorOfK 4000 7247 BoxTrial.VBox7247.target) :=
  boxMarginAt_mono marginAt_7247 (by decide +kernel)
open private BoxTrial.VBox7248.whole_ok BoxTrial.VBox7248.node_checks BoxTrial.VBox7248.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7248
/-- archive line 7248: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7248 : BoxMarginAt BoxTrial.VBox7248.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7248.whole_ok BoxTrial.VBox7248.node_checks (by decide +kernel)
theorem marginK_7248 : BoxMarginAt BoxTrial.VBox7248.target (floorOfK 4000 7248 BoxTrial.VBox7248.target) :=
  boxMarginAt_mono marginAt_7248 (by decide +kernel)
open private BoxTrial.VBox7250.whole_ok BoxTrial.VBox7250.node_checks BoxTrial.VBox7250.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7250
/-- archive line 7250: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7250 : BoxMarginAt BoxTrial.VBox7250.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7250.whole_ok BoxTrial.VBox7250.node_checks (by decide +kernel)
theorem marginK_7250 : BoxMarginAt BoxTrial.VBox7250.target (floorOfK 4000 7250 BoxTrial.VBox7250.target) :=
  boxMarginAt_mono marginAt_7250 (by decide +kernel)
open private BoxTrial.VBox7251.whole_ok BoxTrial.VBox7251.node_checks BoxTrial.VBox7251.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7251
/-- archive line 7251: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7251 : BoxMarginAt BoxTrial.VBox7251.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7251.whole_ok BoxTrial.VBox7251.node_checks (by decide +kernel)
theorem marginK_7251 : BoxMarginAt BoxTrial.VBox7251.target (floorOfK 4000 7251 BoxTrial.VBox7251.target) :=
  boxMarginAt_mono marginAt_7251 (by decide +kernel)
open private BoxTrial.VBox7254.whole_ok BoxTrial.VBox7254.node_checks BoxTrial.VBox7254.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7254
/-- archive line 7254: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7254 : BoxMarginAt BoxTrial.VBox7254.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7254.whole_ok BoxTrial.VBox7254.node_checks (by decide +kernel)
theorem marginK_7254 : BoxMarginAt BoxTrial.VBox7254.target (floorOfK 4000 7254 BoxTrial.VBox7254.target) :=
  boxMarginAt_mono marginAt_7254 (by decide +kernel)
open private BoxTrial.VBox7255.whole_ok BoxTrial.VBox7255.node_checks BoxTrial.VBox7255.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7255
/-- archive line 7255: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7255 : BoxMarginAt BoxTrial.VBox7255.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7255.whole_ok BoxTrial.VBox7255.node_checks (by decide +kernel)
theorem marginK_7255 : BoxMarginAt BoxTrial.VBox7255.target (floorOfK 4000 7255 BoxTrial.VBox7255.target) :=
  boxMarginAt_mono marginAt_7255 (by decide +kernel)
open private BoxTrial.VBox7257.whole_ok BoxTrial.VBox7257.node_checks BoxTrial.VBox7257.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7257
/-- archive line 7257: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7257 : BoxMarginAt BoxTrial.VBox7257.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7257.whole_ok BoxTrial.VBox7257.node_checks (by decide +kernel)
theorem marginK_7257 : BoxMarginAt BoxTrial.VBox7257.target (floorOfK 4000 7257 BoxTrial.VBox7257.target) :=
  boxMarginAt_mono marginAt_7257 (by decide +kernel)
open private BoxTrial.VBox7263.whole_ok BoxTrial.VBox7263.node_checks BoxTrial.VBox7263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7263
/-- archive line 7263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7263 : BoxMarginAt BoxTrial.VBox7263.target (17/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7263.whole_ok BoxTrial.VBox7263.node_checks (by decide +kernel)
theorem marginK_7263 : BoxMarginAt BoxTrial.VBox7263.target (floorOfK 4000 7263 BoxTrial.VBox7263.target) :=
  boxMarginAt_mono marginAt_7263 (by decide +kernel)
open private BoxTrial.VBox7264.whole_ok BoxTrial.VBox7264.node_checks BoxTrial.VBox7264.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7264
/-- archive line 7264: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7264 : BoxMarginAt BoxTrial.VBox7264.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7264.whole_ok BoxTrial.VBox7264.node_checks (by decide +kernel)
theorem marginK_7264 : BoxMarginAt BoxTrial.VBox7264.target (floorOfK 4000 7264 BoxTrial.VBox7264.target) :=
  boxMarginAt_mono marginAt_7264 (by decide +kernel)
open private BoxTrial.VBox7266.whole_ok BoxTrial.VBox7266.node_checks BoxTrial.VBox7266.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7266
/-- archive line 7266: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7266 : BoxMarginAt BoxTrial.VBox7266.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7266.whole_ok BoxTrial.VBox7266.node_checks (by decide +kernel)
theorem marginK_7266 : BoxMarginAt BoxTrial.VBox7266.target (floorOfK 4000 7266 BoxTrial.VBox7266.target) :=
  boxMarginAt_mono marginAt_7266 (by decide +kernel)
open private BoxTrial.VBox7267.whole_ok BoxTrial.VBox7267.node_checks BoxTrial.VBox7267.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7267
/-- archive line 7267: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7267 : BoxMarginAt BoxTrial.VBox7267.target (3/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7267.whole_ok BoxTrial.VBox7267.node_checks (by decide +kernel)
theorem marginK_7267 : BoxMarginAt BoxTrial.VBox7267.target (floorOfK 4000 7267 BoxTrial.VBox7267.target) :=
  boxMarginAt_mono marginAt_7267 (by decide +kernel)
open private BoxTrial.VBox7270.whole_ok BoxTrial.VBox7270.node_checks BoxTrial.VBox7270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7270
/-- archive line 7270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7270 : BoxMarginAt BoxTrial.VBox7270.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7270.whole_ok BoxTrial.VBox7270.node_checks (by decide +kernel)
theorem marginK_7270 : BoxMarginAt BoxTrial.VBox7270.target (floorOfK 4000 7270 BoxTrial.VBox7270.target) :=
  boxMarginAt_mono marginAt_7270 (by decide +kernel)
open private BoxTrial.VBox7271.whole_ok BoxTrial.VBox7271.node_checks BoxTrial.VBox7271.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7271
/-- archive line 7271: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7271 : BoxMarginAt BoxTrial.VBox7271.target (3/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox7271.whole_ok BoxTrial.VBox7271.node_checks (by decide +kernel)
theorem marginK_7271 : BoxMarginAt BoxTrial.VBox7271.target (floorOfK 4000 7271 BoxTrial.VBox7271.target) :=
  boxMarginAt_mono marginAt_7271 (by decide +kernel)
open private BoxTrial.VBox7273.whole_ok BoxTrial.VBox7273.node_checks BoxTrial.VBox7273.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7273
/-- archive line 7273: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7273 : BoxMarginAt BoxTrial.VBox7273.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7273.whole_ok BoxTrial.VBox7273.node_checks (by decide +kernel)
theorem marginK_7273 : BoxMarginAt BoxTrial.VBox7273.target (floorOfK 4000 7273 BoxTrial.VBox7273.target) :=
  boxMarginAt_mono marginAt_7273 (by decide +kernel)
open private BoxTrial.VBox7278.whole_ok BoxTrial.VBox7278.node_checks BoxTrial.VBox7278.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7278
/-- archive line 7278: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7278 : BoxMarginAt BoxTrial.VBox7278.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox7278.whole_ok BoxTrial.VBox7278.node_checks (by decide +kernel)
theorem marginK_7278 : BoxMarginAt BoxTrial.VBox7278.target (floorOfK 4000 7278 BoxTrial.VBox7278.target) :=
  boxMarginAt_mono marginAt_7278 (by decide +kernel)
open private BoxTrial.VBox7287.whole_ok BoxTrial.VBox7287.node_checks BoxTrial.VBox7287.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7287
/-- archive line 7287: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7287 : BoxMarginAt BoxTrial.VBox7287.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7287.whole_ok BoxTrial.VBox7287.node_checks (by decide +kernel)
theorem marginK_7287 : BoxMarginAt BoxTrial.VBox7287.target (floorOfK 4000 7287 BoxTrial.VBox7287.target) :=
  boxMarginAt_mono marginAt_7287 (by decide +kernel)
open private BoxTrial.VBox7288.whole_ok BoxTrial.VBox7288.node_checks BoxTrial.VBox7288.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7288
/-- archive line 7288: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7288 : BoxMarginAt BoxTrial.VBox7288.target (97/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7288.whole_ok BoxTrial.VBox7288.node_checks (by decide +kernel)
theorem marginK_7288 : BoxMarginAt BoxTrial.VBox7288.target (floorOfK 4000 7288 BoxTrial.VBox7288.target) :=
  boxMarginAt_mono marginAt_7288 (by decide +kernel)
open private BoxTrial.VBox7290.whole_ok BoxTrial.VBox7290.node_checks BoxTrial.VBox7290.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7290
/-- archive line 7290: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7290 : BoxMarginAt BoxTrial.VBox7290.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7290.whole_ok BoxTrial.VBox7290.node_checks (by decide +kernel)
theorem marginK_7290 : BoxMarginAt BoxTrial.VBox7290.target (floorOfK 4000 7290 BoxTrial.VBox7290.target) :=
  boxMarginAt_mono marginAt_7290 (by decide +kernel)
open private BoxTrial.VBox7291.whole_ok BoxTrial.VBox7291.node_checks BoxTrial.VBox7291.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7291
/-- archive line 7291: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7291 : BoxMarginAt BoxTrial.VBox7291.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7291.whole_ok BoxTrial.VBox7291.node_checks (by decide +kernel)
theorem marginK_7291 : BoxMarginAt BoxTrial.VBox7291.target (floorOfK 4000 7291 BoxTrial.VBox7291.target) :=
  boxMarginAt_mono marginAt_7291 (by decide +kernel)
open private BoxTrial.VBox7294.whole_ok BoxTrial.VBox7294.node_checks BoxTrial.VBox7294.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7294
/-- archive line 7294: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7294 : BoxMarginAt BoxTrial.VBox7294.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7294.whole_ok BoxTrial.VBox7294.node_checks (by decide +kernel)
theorem marginK_7294 : BoxMarginAt BoxTrial.VBox7294.target (floorOfK 4000 7294 BoxTrial.VBox7294.target) :=
  boxMarginAt_mono marginAt_7294 (by decide +kernel)
open private BoxTrial.VBox7295.whole_ok BoxTrial.VBox7295.node_checks BoxTrial.VBox7295.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7295
/-- archive line 7295: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7295 : BoxMarginAt BoxTrial.VBox7295.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7295.whole_ok BoxTrial.VBox7295.node_checks (by decide +kernel)
theorem marginK_7295 : BoxMarginAt BoxTrial.VBox7295.target (floorOfK 4000 7295 BoxTrial.VBox7295.target) :=
  boxMarginAt_mono marginAt_7295 (by decide +kernel)
open private BoxTrial.VBox7297.whole_ok BoxTrial.VBox7297.node_checks BoxTrial.VBox7297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7297
/-- archive line 7297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7297 : BoxMarginAt BoxTrial.VBox7297.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7297.whole_ok BoxTrial.VBox7297.node_checks (by decide +kernel)
theorem marginK_7297 : BoxMarginAt BoxTrial.VBox7297.target (floorOfK 4000 7297 BoxTrial.VBox7297.target) :=
  boxMarginAt_mono marginAt_7297 (by decide +kernel)
open private BoxTrial.VBox7298.whole_ok BoxTrial.VBox7298.node_checks BoxTrial.VBox7298.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7298
/-- archive line 7298: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7298 : BoxMarginAt BoxTrial.VBox7298.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7298.whole_ok BoxTrial.VBox7298.node_checks (by decide +kernel)
theorem marginK_7298 : BoxMarginAt BoxTrial.VBox7298.target (floorOfK 4000 7298 BoxTrial.VBox7298.target) :=
  boxMarginAt_mono marginAt_7298 (by decide +kernel)
open private BoxTrial.VBox7302.whole_ok BoxTrial.VBox7302.node_checks BoxTrial.VBox7302.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7302
/-- archive line 7302: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7302 : BoxMarginAt BoxTrial.VBox7302.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7302.whole_ok BoxTrial.VBox7302.node_checks (by decide +kernel)
theorem marginK_7302 : BoxMarginAt BoxTrial.VBox7302.target (floorOfK 4000 7302 BoxTrial.VBox7302.target) :=
  boxMarginAt_mono marginAt_7302 (by decide +kernel)
open private BoxTrial.VBox7303.whole_ok BoxTrial.VBox7303.node_checks BoxTrial.VBox7303.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7303
/-- archive line 7303: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7303 : BoxMarginAt BoxTrial.VBox7303.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7303.whole_ok BoxTrial.VBox7303.node_checks (by decide +kernel)
theorem marginK_7303 : BoxMarginAt BoxTrial.VBox7303.target (floorOfK 4000 7303 BoxTrial.VBox7303.target) :=
  boxMarginAt_mono marginAt_7303 (by decide +kernel)
open private BoxTrial.VBox7305.whole_ok BoxTrial.VBox7305.node_checks BoxTrial.VBox7305.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7305
/-- archive line 7305: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7305 : BoxMarginAt BoxTrial.VBox7305.target (77/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7305.whole_ok BoxTrial.VBox7305.node_checks (by decide +kernel)
theorem marginK_7305 : BoxMarginAt BoxTrial.VBox7305.target (floorOfK 4000 7305 BoxTrial.VBox7305.target) :=
  boxMarginAt_mono marginAt_7305 (by decide +kernel)
open private BoxTrial.VBox7309.whole_ok BoxTrial.VBox7309.node_checks BoxTrial.VBox7309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7309
/-- archive line 7309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7309 : BoxMarginAt BoxTrial.VBox7309.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7309.whole_ok BoxTrial.VBox7309.node_checks (by decide +kernel)
theorem marginK_7309 : BoxMarginAt BoxTrial.VBox7309.target (floorOfK 4000 7309 BoxTrial.VBox7309.target) :=
  boxMarginAt_mono marginAt_7309 (by decide +kernel)
open private BoxTrial.VBox7311.whole_ok BoxTrial.VBox7311.node_checks BoxTrial.VBox7311.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7311
/-- archive line 7311: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7311 : BoxMarginAt BoxTrial.VBox7311.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7311.whole_ok BoxTrial.VBox7311.node_checks (by decide +kernel)
theorem marginK_7311 : BoxMarginAt BoxTrial.VBox7311.target (floorOfK 4000 7311 BoxTrial.VBox7311.target) :=
  boxMarginAt_mono marginAt_7311 (by decide +kernel)
open private BoxTrial.VBox7315.whole_ok BoxTrial.VBox7315.node_checks BoxTrial.VBox7315.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7315
/-- archive line 7315: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7315 : BoxMarginAt BoxTrial.VBox7315.target (7/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7315.whole_ok BoxTrial.VBox7315.node_checks (by decide +kernel)
theorem marginK_7315 : BoxMarginAt BoxTrial.VBox7315.target (floorOfK 4000 7315 BoxTrial.VBox7315.target) :=
  boxMarginAt_mono marginAt_7315 (by decide +kernel)
open private BoxTrial.VBox7322.whole_ok BoxTrial.VBox7322.node_checks BoxTrial.VBox7322.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7322
/-- archive line 7322: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7322 : BoxMarginAt BoxTrial.VBox7322.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7322.whole_ok BoxTrial.VBox7322.node_checks (by decide +kernel)
theorem marginK_7322 : BoxMarginAt BoxTrial.VBox7322.target (floorOfK 4000 7322 BoxTrial.VBox7322.target) :=
  boxMarginAt_mono marginAt_7322 (by decide +kernel)
open private BoxTrial.VBox7323.whole_ok BoxTrial.VBox7323.node_checks BoxTrial.VBox7323.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7323
/-- archive line 7323: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7323 : BoxMarginAt BoxTrial.VBox7323.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7323.whole_ok BoxTrial.VBox7323.node_checks (by decide +kernel)
theorem marginK_7323 : BoxMarginAt BoxTrial.VBox7323.target (floorOfK 4000 7323 BoxTrial.VBox7323.target) :=
  boxMarginAt_mono marginAt_7323 (by decide +kernel)
open private BoxTrial.VBox7325.whole_ok BoxTrial.VBox7325.node_checks BoxTrial.VBox7325.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7325
/-- archive line 7325: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7325 : BoxMarginAt BoxTrial.VBox7325.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7325.whole_ok BoxTrial.VBox7325.node_checks (by decide +kernel)
theorem marginK_7325 : BoxMarginAt BoxTrial.VBox7325.target (floorOfK 4000 7325 BoxTrial.VBox7325.target) :=
  boxMarginAt_mono marginAt_7325 (by decide +kernel)
open private BoxTrial.VBox7329.whole_ok BoxTrial.VBox7329.node_checks BoxTrial.VBox7329.lower from PerBoxGainProof.Enclosures.ValueBoxes.R07.VBox7329
/-- archive line 7329: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_7329 : BoxMarginAt BoxTrial.VBox7329.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox7329.whole_ok BoxTrial.VBox7329.node_checks (by decide +kernel)
theorem marginK_7329 : BoxMarginAt BoxTrial.VBox7329.target (floorOfK 4000 7329 BoxTrial.VBox7329.target) :=
  boxMarginAt_mono marginAt_7329 (by decide +kernel)
end BoxTrial.VAt_c053
