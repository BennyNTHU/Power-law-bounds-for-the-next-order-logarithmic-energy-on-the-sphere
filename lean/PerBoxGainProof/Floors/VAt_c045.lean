import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6211
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6212
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6217
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6218
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6220
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6221
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6224
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6225
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6227
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6228
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6232
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6233
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6235
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6236
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6239
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6240
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6242
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6243
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6250
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6251
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6253
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6254
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6257
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6258
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6260
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6261
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6265
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6267
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6268
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6270
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6274
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6281
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6282
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6284
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6288
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6297
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6298
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6300
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6301
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6304
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6305
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6307
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6308
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6312
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6318
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6326
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6331
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6342
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6343
import PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6345
namespace BoxTrial.VAt_c045
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox6211.whole_ok BoxTrial.VBox6211.node_checks BoxTrial.VBox6211.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6211
/-- archive line 6211: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6211 : BoxMarginAt BoxTrial.VBox6211.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6211.whole_ok BoxTrial.VBox6211.node_checks (by decide +kernel)
theorem marginK_6211 : BoxMarginAt BoxTrial.VBox6211.target (floorOfK 4000 6211 BoxTrial.VBox6211.target) :=
  boxMarginAt_mono marginAt_6211 (by decide +kernel)
open private BoxTrial.VBox6212.whole_ok BoxTrial.VBox6212.node_checks BoxTrial.VBox6212.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6212
/-- archive line 6212: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6212 : BoxMarginAt BoxTrial.VBox6212.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6212.whole_ok BoxTrial.VBox6212.node_checks (by decide +kernel)
theorem marginK_6212 : BoxMarginAt BoxTrial.VBox6212.target (floorOfK 4000 6212 BoxTrial.VBox6212.target) :=
  boxMarginAt_mono marginAt_6212 (by decide +kernel)
open private BoxTrial.VBox6217.whole_ok BoxTrial.VBox6217.node_checks BoxTrial.VBox6217.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6217
/-- archive line 6217: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6217 : BoxMarginAt BoxTrial.VBox6217.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox6217.whole_ok BoxTrial.VBox6217.node_checks (by decide +kernel)
theorem marginK_6217 : BoxMarginAt BoxTrial.VBox6217.target (floorOfK 4000 6217 BoxTrial.VBox6217.target) :=
  boxMarginAt_mono marginAt_6217 (by decide +kernel)
open private BoxTrial.VBox6218.whole_ok BoxTrial.VBox6218.node_checks BoxTrial.VBox6218.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6218
/-- archive line 6218: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6218 : BoxMarginAt BoxTrial.VBox6218.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6218.whole_ok BoxTrial.VBox6218.node_checks (by decide +kernel)
theorem marginK_6218 : BoxMarginAt BoxTrial.VBox6218.target (floorOfK 4000 6218 BoxTrial.VBox6218.target) :=
  boxMarginAt_mono marginAt_6218 (by decide +kernel)
open private BoxTrial.VBox6220.whole_ok BoxTrial.VBox6220.node_checks BoxTrial.VBox6220.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6220
/-- archive line 6220: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6220 : BoxMarginAt BoxTrial.VBox6220.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox6220.whole_ok BoxTrial.VBox6220.node_checks (by decide +kernel)
theorem marginK_6220 : BoxMarginAt BoxTrial.VBox6220.target (floorOfK 4000 6220 BoxTrial.VBox6220.target) :=
  boxMarginAt_mono marginAt_6220 (by decide +kernel)
open private BoxTrial.VBox6221.whole_ok BoxTrial.VBox6221.node_checks BoxTrial.VBox6221.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6221
/-- archive line 6221: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6221 : BoxMarginAt BoxTrial.VBox6221.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6221.whole_ok BoxTrial.VBox6221.node_checks (by decide +kernel)
theorem marginK_6221 : BoxMarginAt BoxTrial.VBox6221.target (floorOfK 4000 6221 BoxTrial.VBox6221.target) :=
  boxMarginAt_mono marginAt_6221 (by decide +kernel)
open private BoxTrial.VBox6224.whole_ok BoxTrial.VBox6224.node_checks BoxTrial.VBox6224.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6224
/-- archive line 6224: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6224 : BoxMarginAt BoxTrial.VBox6224.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6224.whole_ok BoxTrial.VBox6224.node_checks (by decide +kernel)
theorem marginK_6224 : BoxMarginAt BoxTrial.VBox6224.target (floorOfK 4000 6224 BoxTrial.VBox6224.target) :=
  boxMarginAt_mono marginAt_6224 (by decide +kernel)
open private BoxTrial.VBox6225.whole_ok BoxTrial.VBox6225.node_checks BoxTrial.VBox6225.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6225
/-- archive line 6225: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6225 : BoxMarginAt BoxTrial.VBox6225.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6225.whole_ok BoxTrial.VBox6225.node_checks (by decide +kernel)
theorem marginK_6225 : BoxMarginAt BoxTrial.VBox6225.target (floorOfK 4000 6225 BoxTrial.VBox6225.target) :=
  boxMarginAt_mono marginAt_6225 (by decide +kernel)
open private BoxTrial.VBox6227.whole_ok BoxTrial.VBox6227.node_checks BoxTrial.VBox6227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6227
/-- archive line 6227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6227 : BoxMarginAt BoxTrial.VBox6227.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6227.whole_ok BoxTrial.VBox6227.node_checks (by decide +kernel)
theorem marginK_6227 : BoxMarginAt BoxTrial.VBox6227.target (floorOfK 4000 6227 BoxTrial.VBox6227.target) :=
  boxMarginAt_mono marginAt_6227 (by decide +kernel)
open private BoxTrial.VBox6228.whole_ok BoxTrial.VBox6228.node_checks BoxTrial.VBox6228.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6228
/-- archive line 6228: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6228 : BoxMarginAt BoxTrial.VBox6228.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6228.whole_ok BoxTrial.VBox6228.node_checks (by decide +kernel)
theorem marginK_6228 : BoxMarginAt BoxTrial.VBox6228.target (floorOfK 4000 6228 BoxTrial.VBox6228.target) :=
  boxMarginAt_mono marginAt_6228 (by decide +kernel)
open private BoxTrial.VBox6232.whole_ok BoxTrial.VBox6232.node_checks BoxTrial.VBox6232.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6232
/-- archive line 6232: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6232 : BoxMarginAt BoxTrial.VBox6232.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6232.whole_ok BoxTrial.VBox6232.node_checks (by decide +kernel)
theorem marginK_6232 : BoxMarginAt BoxTrial.VBox6232.target (floorOfK 4000 6232 BoxTrial.VBox6232.target) :=
  boxMarginAt_mono marginAt_6232 (by decide +kernel)
open private BoxTrial.VBox6233.whole_ok BoxTrial.VBox6233.node_checks BoxTrial.VBox6233.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6233
/-- archive line 6233: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6233 : BoxMarginAt BoxTrial.VBox6233.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6233.whole_ok BoxTrial.VBox6233.node_checks (by decide +kernel)
theorem marginK_6233 : BoxMarginAt BoxTrial.VBox6233.target (floorOfK 4000 6233 BoxTrial.VBox6233.target) :=
  boxMarginAt_mono marginAt_6233 (by decide +kernel)
open private BoxTrial.VBox6235.whole_ok BoxTrial.VBox6235.node_checks BoxTrial.VBox6235.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6235
/-- archive line 6235: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6235 : BoxMarginAt BoxTrial.VBox6235.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6235.whole_ok BoxTrial.VBox6235.node_checks (by decide +kernel)
theorem marginK_6235 : BoxMarginAt BoxTrial.VBox6235.target (floorOfK 4000 6235 BoxTrial.VBox6235.target) :=
  boxMarginAt_mono marginAt_6235 (by decide +kernel)
open private BoxTrial.VBox6236.whole_ok BoxTrial.VBox6236.node_checks BoxTrial.VBox6236.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6236
/-- archive line 6236: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6236 : BoxMarginAt BoxTrial.VBox6236.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6236.whole_ok BoxTrial.VBox6236.node_checks (by decide +kernel)
theorem marginK_6236 : BoxMarginAt BoxTrial.VBox6236.target (floorOfK 4000 6236 BoxTrial.VBox6236.target) :=
  boxMarginAt_mono marginAt_6236 (by decide +kernel)
open private BoxTrial.VBox6239.whole_ok BoxTrial.VBox6239.node_checks BoxTrial.VBox6239.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6239
/-- archive line 6239: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6239 : BoxMarginAt BoxTrial.VBox6239.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6239.whole_ok BoxTrial.VBox6239.node_checks (by decide +kernel)
theorem marginK_6239 : BoxMarginAt BoxTrial.VBox6239.target (floorOfK 4000 6239 BoxTrial.VBox6239.target) :=
  boxMarginAt_mono marginAt_6239 (by decide +kernel)
open private BoxTrial.VBox6240.whole_ok BoxTrial.VBox6240.node_checks BoxTrial.VBox6240.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6240
/-- archive line 6240: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6240 : BoxMarginAt BoxTrial.VBox6240.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6240.whole_ok BoxTrial.VBox6240.node_checks (by decide +kernel)
theorem marginK_6240 : BoxMarginAt BoxTrial.VBox6240.target (floorOfK 4000 6240 BoxTrial.VBox6240.target) :=
  boxMarginAt_mono marginAt_6240 (by decide +kernel)
open private BoxTrial.VBox6242.whole_ok BoxTrial.VBox6242.node_checks BoxTrial.VBox6242.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6242
/-- archive line 6242: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6242 : BoxMarginAt BoxTrial.VBox6242.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6242.whole_ok BoxTrial.VBox6242.node_checks (by decide +kernel)
theorem marginK_6242 : BoxMarginAt BoxTrial.VBox6242.target (floorOfK 4000 6242 BoxTrial.VBox6242.target) :=
  boxMarginAt_mono marginAt_6242 (by decide +kernel)
open private BoxTrial.VBox6243.whole_ok BoxTrial.VBox6243.node_checks BoxTrial.VBox6243.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6243
/-- archive line 6243: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6243 : BoxMarginAt BoxTrial.VBox6243.target (39/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6243.whole_ok BoxTrial.VBox6243.node_checks (by decide +kernel)
theorem marginK_6243 : BoxMarginAt BoxTrial.VBox6243.target (floorOfK 4000 6243 BoxTrial.VBox6243.target) :=
  boxMarginAt_mono marginAt_6243 (by decide +kernel)
open private BoxTrial.VBox6250.whole_ok BoxTrial.VBox6250.node_checks BoxTrial.VBox6250.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6250
/-- archive line 6250: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6250 : BoxMarginAt BoxTrial.VBox6250.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6250.whole_ok BoxTrial.VBox6250.node_checks (by decide +kernel)
theorem marginK_6250 : BoxMarginAt BoxTrial.VBox6250.target (floorOfK 4000 6250 BoxTrial.VBox6250.target) :=
  boxMarginAt_mono marginAt_6250 (by decide +kernel)
open private BoxTrial.VBox6251.whole_ok BoxTrial.VBox6251.node_checks BoxTrial.VBox6251.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6251
/-- archive line 6251: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6251 : BoxMarginAt BoxTrial.VBox6251.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6251.whole_ok BoxTrial.VBox6251.node_checks (by decide +kernel)
theorem marginK_6251 : BoxMarginAt BoxTrial.VBox6251.target (floorOfK 4000 6251 BoxTrial.VBox6251.target) :=
  boxMarginAt_mono marginAt_6251 (by decide +kernel)
open private BoxTrial.VBox6253.whole_ok BoxTrial.VBox6253.node_checks BoxTrial.VBox6253.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6253
/-- archive line 6253: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6253 : BoxMarginAt BoxTrial.VBox6253.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6253.whole_ok BoxTrial.VBox6253.node_checks (by decide +kernel)
theorem marginK_6253 : BoxMarginAt BoxTrial.VBox6253.target (floorOfK 4000 6253 BoxTrial.VBox6253.target) :=
  boxMarginAt_mono marginAt_6253 (by decide +kernel)
open private BoxTrial.VBox6254.whole_ok BoxTrial.VBox6254.node_checks BoxTrial.VBox6254.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6254
/-- archive line 6254: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6254 : BoxMarginAt BoxTrial.VBox6254.target (3/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6254.whole_ok BoxTrial.VBox6254.node_checks (by decide +kernel)
theorem marginK_6254 : BoxMarginAt BoxTrial.VBox6254.target (floorOfK 4000 6254 BoxTrial.VBox6254.target) :=
  boxMarginAt_mono marginAt_6254 (by decide +kernel)
open private BoxTrial.VBox6257.whole_ok BoxTrial.VBox6257.node_checks BoxTrial.VBox6257.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6257
/-- archive line 6257: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6257 : BoxMarginAt BoxTrial.VBox6257.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6257.whole_ok BoxTrial.VBox6257.node_checks (by decide +kernel)
theorem marginK_6257 : BoxMarginAt BoxTrial.VBox6257.target (floorOfK 4000 6257 BoxTrial.VBox6257.target) :=
  boxMarginAt_mono marginAt_6257 (by decide +kernel)
open private BoxTrial.VBox6258.whole_ok BoxTrial.VBox6258.node_checks BoxTrial.VBox6258.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6258
/-- archive line 6258: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6258 : BoxMarginAt BoxTrial.VBox6258.target (9/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6258.whole_ok BoxTrial.VBox6258.node_checks (by decide +kernel)
theorem marginK_6258 : BoxMarginAt BoxTrial.VBox6258.target (floorOfK 4000 6258 BoxTrial.VBox6258.target) :=
  boxMarginAt_mono marginAt_6258 (by decide +kernel)
open private BoxTrial.VBox6260.whole_ok BoxTrial.VBox6260.node_checks BoxTrial.VBox6260.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6260
/-- archive line 6260: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6260 : BoxMarginAt BoxTrial.VBox6260.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox6260.whole_ok BoxTrial.VBox6260.node_checks (by decide +kernel)
theorem marginK_6260 : BoxMarginAt BoxTrial.VBox6260.target (floorOfK 4000 6260 BoxTrial.VBox6260.target) :=
  boxMarginAt_mono marginAt_6260 (by decide +kernel)
open private BoxTrial.VBox6261.whole_ok BoxTrial.VBox6261.node_checks BoxTrial.VBox6261.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6261
/-- archive line 6261: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6261 : BoxMarginAt BoxTrial.VBox6261.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6261.whole_ok BoxTrial.VBox6261.node_checks (by decide +kernel)
theorem marginK_6261 : BoxMarginAt BoxTrial.VBox6261.target (floorOfK 4000 6261 BoxTrial.VBox6261.target) :=
  boxMarginAt_mono marginAt_6261 (by decide +kernel)
open private BoxTrial.VBox6265.whole_ok BoxTrial.VBox6265.node_checks BoxTrial.VBox6265.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6265
/-- archive line 6265: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6265 : BoxMarginAt BoxTrial.VBox6265.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6265.whole_ok BoxTrial.VBox6265.node_checks (by decide +kernel)
theorem marginK_6265 : BoxMarginAt BoxTrial.VBox6265.target (floorOfK 4000 6265 BoxTrial.VBox6265.target) :=
  boxMarginAt_mono marginAt_6265 (by decide +kernel)
open private BoxTrial.VBox6267.whole_ok BoxTrial.VBox6267.node_checks BoxTrial.VBox6267.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6267
/-- archive line 6267: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6267 : BoxMarginAt BoxTrial.VBox6267.target (23/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6267.whole_ok BoxTrial.VBox6267.node_checks (by decide +kernel)
theorem marginK_6267 : BoxMarginAt BoxTrial.VBox6267.target (floorOfK 4000 6267 BoxTrial.VBox6267.target) :=
  boxMarginAt_mono marginAt_6267 (by decide +kernel)
open private BoxTrial.VBox6268.whole_ok BoxTrial.VBox6268.node_checks BoxTrial.VBox6268.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6268
/-- archive line 6268: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6268 : BoxMarginAt BoxTrial.VBox6268.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6268.whole_ok BoxTrial.VBox6268.node_checks (by decide +kernel)
theorem marginK_6268 : BoxMarginAt BoxTrial.VBox6268.target (floorOfK 4000 6268 BoxTrial.VBox6268.target) :=
  boxMarginAt_mono marginAt_6268 (by decide +kernel)
open private BoxTrial.VBox6270.whole_ok BoxTrial.VBox6270.node_checks BoxTrial.VBox6270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6270
/-- archive line 6270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6270 : BoxMarginAt BoxTrial.VBox6270.target (43/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6270.whole_ok BoxTrial.VBox6270.node_checks (by decide +kernel)
theorem marginK_6270 : BoxMarginAt BoxTrial.VBox6270.target (floorOfK 4000 6270 BoxTrial.VBox6270.target) :=
  boxMarginAt_mono marginAt_6270 (by decide +kernel)
open private BoxTrial.VBox6274.whole_ok BoxTrial.VBox6274.node_checks BoxTrial.VBox6274.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6274
/-- archive line 6274: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6274 : BoxMarginAt BoxTrial.VBox6274.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6274.whole_ok BoxTrial.VBox6274.node_checks (by decide +kernel)
theorem marginK_6274 : BoxMarginAt BoxTrial.VBox6274.target (floorOfK 4000 6274 BoxTrial.VBox6274.target) :=
  boxMarginAt_mono marginAt_6274 (by decide +kernel)
open private BoxTrial.VBox6281.whole_ok BoxTrial.VBox6281.node_checks BoxTrial.VBox6281.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6281
/-- archive line 6281: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6281 : BoxMarginAt BoxTrial.VBox6281.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6281.whole_ok BoxTrial.VBox6281.node_checks (by decide +kernel)
theorem marginK_6281 : BoxMarginAt BoxTrial.VBox6281.target (floorOfK 4000 6281 BoxTrial.VBox6281.target) :=
  boxMarginAt_mono marginAt_6281 (by decide +kernel)
open private BoxTrial.VBox6282.whole_ok BoxTrial.VBox6282.node_checks BoxTrial.VBox6282.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6282
/-- archive line 6282: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6282 : BoxMarginAt BoxTrial.VBox6282.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6282.whole_ok BoxTrial.VBox6282.node_checks (by decide +kernel)
theorem marginK_6282 : BoxMarginAt BoxTrial.VBox6282.target (floorOfK 4000 6282 BoxTrial.VBox6282.target) :=
  boxMarginAt_mono marginAt_6282 (by decide +kernel)
open private BoxTrial.VBox6284.whole_ok BoxTrial.VBox6284.node_checks BoxTrial.VBox6284.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6284
/-- archive line 6284: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6284 : BoxMarginAt BoxTrial.VBox6284.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6284.whole_ok BoxTrial.VBox6284.node_checks (by decide +kernel)
theorem marginK_6284 : BoxMarginAt BoxTrial.VBox6284.target (floorOfK 4000 6284 BoxTrial.VBox6284.target) :=
  boxMarginAt_mono marginAt_6284 (by decide +kernel)
open private BoxTrial.VBox6288.whole_ok BoxTrial.VBox6288.node_checks BoxTrial.VBox6288.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6288
/-- archive line 6288: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6288 : BoxMarginAt BoxTrial.VBox6288.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6288.whole_ok BoxTrial.VBox6288.node_checks (by decide +kernel)
theorem marginK_6288 : BoxMarginAt BoxTrial.VBox6288.target (floorOfK 4000 6288 BoxTrial.VBox6288.target) :=
  boxMarginAt_mono marginAt_6288 (by decide +kernel)
open private BoxTrial.VBox6297.whole_ok BoxTrial.VBox6297.node_checks BoxTrial.VBox6297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6297
/-- archive line 6297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6297 : BoxMarginAt BoxTrial.VBox6297.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox6297.whole_ok BoxTrial.VBox6297.node_checks (by decide +kernel)
theorem marginK_6297 : BoxMarginAt BoxTrial.VBox6297.target (floorOfK 4000 6297 BoxTrial.VBox6297.target) :=
  boxMarginAt_mono marginAt_6297 (by decide +kernel)
open private BoxTrial.VBox6298.whole_ok BoxTrial.VBox6298.node_checks BoxTrial.VBox6298.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6298
/-- archive line 6298: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6298 : BoxMarginAt BoxTrial.VBox6298.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6298.whole_ok BoxTrial.VBox6298.node_checks (by decide +kernel)
theorem marginK_6298 : BoxMarginAt BoxTrial.VBox6298.target (floorOfK 4000 6298 BoxTrial.VBox6298.target) :=
  boxMarginAt_mono marginAt_6298 (by decide +kernel)
open private BoxTrial.VBox6300.whole_ok BoxTrial.VBox6300.node_checks BoxTrial.VBox6300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6300
/-- archive line 6300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6300 : BoxMarginAt BoxTrial.VBox6300.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6300.whole_ok BoxTrial.VBox6300.node_checks (by decide +kernel)
theorem marginK_6300 : BoxMarginAt BoxTrial.VBox6300.target (floorOfK 4000 6300 BoxTrial.VBox6300.target) :=
  boxMarginAt_mono marginAt_6300 (by decide +kernel)
open private BoxTrial.VBox6301.whole_ok BoxTrial.VBox6301.node_checks BoxTrial.VBox6301.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6301
/-- archive line 6301: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6301 : BoxMarginAt BoxTrial.VBox6301.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6301.whole_ok BoxTrial.VBox6301.node_checks (by decide +kernel)
theorem marginK_6301 : BoxMarginAt BoxTrial.VBox6301.target (floorOfK 4000 6301 BoxTrial.VBox6301.target) :=
  boxMarginAt_mono marginAt_6301 (by decide +kernel)
open private BoxTrial.VBox6304.whole_ok BoxTrial.VBox6304.node_checks BoxTrial.VBox6304.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6304
/-- archive line 6304: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6304 : BoxMarginAt BoxTrial.VBox6304.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox6304.whole_ok BoxTrial.VBox6304.node_checks (by decide +kernel)
theorem marginK_6304 : BoxMarginAt BoxTrial.VBox6304.target (floorOfK 4000 6304 BoxTrial.VBox6304.target) :=
  boxMarginAt_mono marginAt_6304 (by decide +kernel)
open private BoxTrial.VBox6305.whole_ok BoxTrial.VBox6305.node_checks BoxTrial.VBox6305.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6305
/-- archive line 6305: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6305 : BoxMarginAt BoxTrial.VBox6305.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6305.whole_ok BoxTrial.VBox6305.node_checks (by decide +kernel)
theorem marginK_6305 : BoxMarginAt BoxTrial.VBox6305.target (floorOfK 4000 6305 BoxTrial.VBox6305.target) :=
  boxMarginAt_mono marginAt_6305 (by decide +kernel)
open private BoxTrial.VBox6307.whole_ok BoxTrial.VBox6307.node_checks BoxTrial.VBox6307.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6307
/-- archive line 6307: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6307 : BoxMarginAt BoxTrial.VBox6307.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6307.whole_ok BoxTrial.VBox6307.node_checks (by decide +kernel)
theorem marginK_6307 : BoxMarginAt BoxTrial.VBox6307.target (floorOfK 4000 6307 BoxTrial.VBox6307.target) :=
  boxMarginAt_mono marginAt_6307 (by decide +kernel)
open private BoxTrial.VBox6308.whole_ok BoxTrial.VBox6308.node_checks BoxTrial.VBox6308.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6308
/-- archive line 6308: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6308 : BoxMarginAt BoxTrial.VBox6308.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6308.whole_ok BoxTrial.VBox6308.node_checks (by decide +kernel)
theorem marginK_6308 : BoxMarginAt BoxTrial.VBox6308.target (floorOfK 4000 6308 BoxTrial.VBox6308.target) :=
  boxMarginAt_mono marginAt_6308 (by decide +kernel)
open private BoxTrial.VBox6312.whole_ok BoxTrial.VBox6312.node_checks BoxTrial.VBox6312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6312
/-- archive line 6312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6312 : BoxMarginAt BoxTrial.VBox6312.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6312.whole_ok BoxTrial.VBox6312.node_checks (by decide +kernel)
theorem marginK_6312 : BoxMarginAt BoxTrial.VBox6312.target (floorOfK 4000 6312 BoxTrial.VBox6312.target) :=
  boxMarginAt_mono marginAt_6312 (by decide +kernel)
open private BoxTrial.VBox6318.whole_ok BoxTrial.VBox6318.node_checks BoxTrial.VBox6318.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6318
/-- archive line 6318: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6318 : BoxMarginAt BoxTrial.VBox6318.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6318.whole_ok BoxTrial.VBox6318.node_checks (by decide +kernel)
theorem marginK_6318 : BoxMarginAt BoxTrial.VBox6318.target (floorOfK 4000 6318 BoxTrial.VBox6318.target) :=
  boxMarginAt_mono marginAt_6318 (by decide +kernel)
open private BoxTrial.VBox6326.whole_ok BoxTrial.VBox6326.node_checks BoxTrial.VBox6326.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6326
/-- archive line 6326: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6326 : BoxMarginAt BoxTrial.VBox6326.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6326.whole_ok BoxTrial.VBox6326.node_checks (by decide +kernel)
theorem marginK_6326 : BoxMarginAt BoxTrial.VBox6326.target (floorOfK 4000 6326 BoxTrial.VBox6326.target) :=
  boxMarginAt_mono marginAt_6326 (by decide +kernel)
open private BoxTrial.VBox6331.whole_ok BoxTrial.VBox6331.node_checks BoxTrial.VBox6331.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6331
/-- archive line 6331: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6331 : BoxMarginAt BoxTrial.VBox6331.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6331.whole_ok BoxTrial.VBox6331.node_checks (by decide +kernel)
theorem marginK_6331 : BoxMarginAt BoxTrial.VBox6331.target (floorOfK 4000 6331 BoxTrial.VBox6331.target) :=
  boxMarginAt_mono marginAt_6331 (by decide +kernel)
open private BoxTrial.VBox6342.whole_ok BoxTrial.VBox6342.node_checks BoxTrial.VBox6342.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6342
/-- archive line 6342: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6342 : BoxMarginAt BoxTrial.VBox6342.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6342.whole_ok BoxTrial.VBox6342.node_checks (by decide +kernel)
theorem marginK_6342 : BoxMarginAt BoxTrial.VBox6342.target (floorOfK 4000 6342 BoxTrial.VBox6342.target) :=
  boxMarginAt_mono marginAt_6342 (by decide +kernel)
open private BoxTrial.VBox6343.whole_ok BoxTrial.VBox6343.node_checks BoxTrial.VBox6343.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6343
/-- archive line 6343: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6343 : BoxMarginAt BoxTrial.VBox6343.target (69/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox6343.whole_ok BoxTrial.VBox6343.node_checks (by decide +kernel)
theorem marginK_6343 : BoxMarginAt BoxTrial.VBox6343.target (floorOfK 4000 6343 BoxTrial.VBox6343.target) :=
  boxMarginAt_mono marginAt_6343 (by decide +kernel)
open private BoxTrial.VBox6345.whole_ok BoxTrial.VBox6345.node_checks BoxTrial.VBox6345.lower from PerBoxGainProof.Enclosures.ValueBoxes.R06.VBox6345
/-- archive line 6345: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_6345 : BoxMarginAt BoxTrial.VBox6345.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox6345.whole_ok BoxTrial.VBox6345.node_checks (by decide +kernel)
theorem marginK_6345 : BoxMarginAt BoxTrial.VBox6345.target (floorOfK 4000 6345 BoxTrial.VBox6345.target) :=
  boxMarginAt_mono marginAt_6345 (by decide +kernel)
end BoxTrial.VAt_c045
