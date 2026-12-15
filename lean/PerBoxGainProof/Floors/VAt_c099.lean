import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16157
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16164
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16165
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16167
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16175
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16187
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16207
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16208
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16211
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16217
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16224
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16225
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16234
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16236
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16237
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16241
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16242
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16244
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16245
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16248
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16253
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16255
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16256
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16260
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16261
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16263
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16282
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16297
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16298
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16302
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16305
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16308
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16309
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16311
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16312
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16336
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16337
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16348
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16349
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16355
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16356
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16360
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16361
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16362
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16365
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16366
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16368
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16374
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16375
import PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16379
namespace BoxTrial.VAt_c099
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox16157.whole_ok BoxTrial.VBox16157.node_checks BoxTrial.VBox16157.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16157
/-- archive line 16157: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16157 : BoxMarginAt BoxTrial.VBox16157.target (9/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16157.whole_ok BoxTrial.VBox16157.node_checks (by decide +kernel)
theorem marginK_16157 : BoxMarginAt BoxTrial.VBox16157.target (floorOfK 4000 16157 BoxTrial.VBox16157.target) :=
  boxMarginAt_mono marginAt_16157 (by decide +kernel)
open private BoxTrial.VBox16164.whole_ok BoxTrial.VBox16164.node_checks BoxTrial.VBox16164.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16164
/-- archive line 16164: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16164 : BoxMarginAt BoxTrial.VBox16164.target (17/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16164.whole_ok BoxTrial.VBox16164.node_checks (by decide +kernel)
theorem marginK_16164 : BoxMarginAt BoxTrial.VBox16164.target (floorOfK 4000 16164 BoxTrial.VBox16164.target) :=
  boxMarginAt_mono marginAt_16164 (by decide +kernel)
open private BoxTrial.VBox16165.whole_ok BoxTrial.VBox16165.node_checks BoxTrial.VBox16165.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16165
/-- archive line 16165: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16165 : BoxMarginAt BoxTrial.VBox16165.target (83/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16165.whole_ok BoxTrial.VBox16165.node_checks (by decide +kernel)
theorem marginK_16165 : BoxMarginAt BoxTrial.VBox16165.target (floorOfK 4000 16165 BoxTrial.VBox16165.target) :=
  boxMarginAt_mono marginAt_16165 (by decide +kernel)
open private BoxTrial.VBox16167.whole_ok BoxTrial.VBox16167.node_checks BoxTrial.VBox16167.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16167
/-- archive line 16167: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16167 : BoxMarginAt BoxTrial.VBox16167.target (57/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16167.whole_ok BoxTrial.VBox16167.node_checks (by decide +kernel)
theorem marginK_16167 : BoxMarginAt BoxTrial.VBox16167.target (floorOfK 4000 16167 BoxTrial.VBox16167.target) :=
  boxMarginAt_mono marginAt_16167 (by decide +kernel)
open private BoxTrial.VBox16175.whole_ok BoxTrial.VBox16175.node_checks BoxTrial.VBox16175.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16175
/-- archive line 16175: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16175 : BoxMarginAt BoxTrial.VBox16175.target (43/10000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16175.whole_ok BoxTrial.VBox16175.node_checks (by decide +kernel)
theorem marginK_16175 : BoxMarginAt BoxTrial.VBox16175.target (floorOfK 4000 16175 BoxTrial.VBox16175.target) :=
  boxMarginAt_mono marginAt_16175 (by decide +kernel)
open private BoxTrial.VBox16187.whole_ok BoxTrial.VBox16187.node_checks BoxTrial.VBox16187.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16187
/-- archive line 16187: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16187 : BoxMarginAt BoxTrial.VBox16187.target (1/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16187.whole_ok BoxTrial.VBox16187.node_checks (by decide +kernel)
theorem marginK_16187 : BoxMarginAt BoxTrial.VBox16187.target (floorOfK 4000 16187 BoxTrial.VBox16187.target) :=
  boxMarginAt_mono marginAt_16187 (by decide +kernel)
open private BoxTrial.VBox16207.whole_ok BoxTrial.VBox16207.node_checks BoxTrial.VBox16207.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16207
/-- archive line 16207: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16207 : BoxMarginAt BoxTrial.VBox16207.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16207.whole_ok BoxTrial.VBox16207.node_checks (by decide +kernel)
theorem marginK_16207 : BoxMarginAt BoxTrial.VBox16207.target (floorOfK 4000 16207 BoxTrial.VBox16207.target) :=
  boxMarginAt_mono marginAt_16207 (by decide +kernel)
open private BoxTrial.VBox16208.whole_ok BoxTrial.VBox16208.node_checks BoxTrial.VBox16208.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16208
/-- archive line 16208: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16208 : BoxMarginAt BoxTrial.VBox16208.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16208.whole_ok BoxTrial.VBox16208.node_checks (by decide +kernel)
theorem marginK_16208 : BoxMarginAt BoxTrial.VBox16208.target (floorOfK 4000 16208 BoxTrial.VBox16208.target) :=
  boxMarginAt_mono marginAt_16208 (by decide +kernel)
open private BoxTrial.VBox16211.whole_ok BoxTrial.VBox16211.node_checks BoxTrial.VBox16211.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16211
/-- archive line 16211: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16211 : BoxMarginAt BoxTrial.VBox16211.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16211.whole_ok BoxTrial.VBox16211.node_checks (by decide +kernel)
theorem marginK_16211 : BoxMarginAt BoxTrial.VBox16211.target (floorOfK 4000 16211 BoxTrial.VBox16211.target) :=
  boxMarginAt_mono marginAt_16211 (by decide +kernel)
open private BoxTrial.VBox16217.whole_ok BoxTrial.VBox16217.node_checks BoxTrial.VBox16217.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16217
/-- archive line 16217: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16217 : BoxMarginAt BoxTrial.VBox16217.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16217.whole_ok BoxTrial.VBox16217.node_checks (by decide +kernel)
theorem marginK_16217 : BoxMarginAt BoxTrial.VBox16217.target (floorOfK 4000 16217 BoxTrial.VBox16217.target) :=
  boxMarginAt_mono marginAt_16217 (by decide +kernel)
open private BoxTrial.VBox16224.whole_ok BoxTrial.VBox16224.node_checks BoxTrial.VBox16224.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16224
/-- archive line 16224: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16224 : BoxMarginAt BoxTrial.VBox16224.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16224.whole_ok BoxTrial.VBox16224.node_checks (by decide +kernel)
theorem marginK_16224 : BoxMarginAt BoxTrial.VBox16224.target (floorOfK 4000 16224 BoxTrial.VBox16224.target) :=
  boxMarginAt_mono marginAt_16224 (by decide +kernel)
open private BoxTrial.VBox16225.whole_ok BoxTrial.VBox16225.node_checks BoxTrial.VBox16225.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16225
/-- archive line 16225: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16225 : BoxMarginAt BoxTrial.VBox16225.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16225.whole_ok BoxTrial.VBox16225.node_checks (by decide +kernel)
theorem marginK_16225 : BoxMarginAt BoxTrial.VBox16225.target (floorOfK 4000 16225 BoxTrial.VBox16225.target) :=
  boxMarginAt_mono marginAt_16225 (by decide +kernel)
open private BoxTrial.VBox16234.whole_ok BoxTrial.VBox16234.node_checks BoxTrial.VBox16234.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16234
/-- archive line 16234: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16234 : BoxMarginAt BoxTrial.VBox16234.target (51/10000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16234.whole_ok BoxTrial.VBox16234.node_checks (by decide +kernel)
theorem marginK_16234 : BoxMarginAt BoxTrial.VBox16234.target (floorOfK 4000 16234 BoxTrial.VBox16234.target) :=
  boxMarginAt_mono marginAt_16234 (by decide +kernel)
open private BoxTrial.VBox16236.whole_ok BoxTrial.VBox16236.node_checks BoxTrial.VBox16236.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16236
/-- archive line 16236: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16236 : BoxMarginAt BoxTrial.VBox16236.target (9/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16236.whole_ok BoxTrial.VBox16236.node_checks (by decide +kernel)
theorem marginK_16236 : BoxMarginAt BoxTrial.VBox16236.target (floorOfK 4000 16236 BoxTrial.VBox16236.target) :=
  boxMarginAt_mono marginAt_16236 (by decide +kernel)
open private BoxTrial.VBox16237.whole_ok BoxTrial.VBox16237.node_checks BoxTrial.VBox16237.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16237
/-- archive line 16237: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16237 : BoxMarginAt BoxTrial.VBox16237.target (91/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16237.whole_ok BoxTrial.VBox16237.node_checks (by decide +kernel)
theorem marginK_16237 : BoxMarginAt BoxTrial.VBox16237.target (floorOfK 4000 16237 BoxTrial.VBox16237.target) :=
  boxMarginAt_mono marginAt_16237 (by decide +kernel)
open private BoxTrial.VBox16241.whole_ok BoxTrial.VBox16241.node_checks BoxTrial.VBox16241.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16241
/-- archive line 16241: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16241 : BoxMarginAt BoxTrial.VBox16241.target (39/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16241.whole_ok BoxTrial.VBox16241.node_checks (by decide +kernel)
theorem marginK_16241 : BoxMarginAt BoxTrial.VBox16241.target (floorOfK 4000 16241 BoxTrial.VBox16241.target) :=
  boxMarginAt_mono marginAt_16241 (by decide +kernel)
open private BoxTrial.VBox16242.whole_ok BoxTrial.VBox16242.node_checks BoxTrial.VBox16242.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16242
/-- archive line 16242: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16242 : BoxMarginAt BoxTrial.VBox16242.target (7/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16242.whole_ok BoxTrial.VBox16242.node_checks (by decide +kernel)
theorem marginK_16242 : BoxMarginAt BoxTrial.VBox16242.target (floorOfK 4000 16242 BoxTrial.VBox16242.target) :=
  boxMarginAt_mono marginAt_16242 (by decide +kernel)
open private BoxTrial.VBox16244.whole_ok BoxTrial.VBox16244.node_checks BoxTrial.VBox16244.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16244
/-- archive line 16244: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16244 : BoxMarginAt BoxTrial.VBox16244.target (9/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16244.whole_ok BoxTrial.VBox16244.node_checks (by decide +kernel)
theorem marginK_16244 : BoxMarginAt BoxTrial.VBox16244.target (floorOfK 4000 16244 BoxTrial.VBox16244.target) :=
  boxMarginAt_mono marginAt_16244 (by decide +kernel)
open private BoxTrial.VBox16245.whole_ok BoxTrial.VBox16245.node_checks BoxTrial.VBox16245.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16245
/-- archive line 16245: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16245 : BoxMarginAt BoxTrial.VBox16245.target (3/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16245.whole_ok BoxTrial.VBox16245.node_checks (by decide +kernel)
theorem marginK_16245 : BoxMarginAt BoxTrial.VBox16245.target (floorOfK 4000 16245 BoxTrial.VBox16245.target) :=
  boxMarginAt_mono marginAt_16245 (by decide +kernel)
open private BoxTrial.VBox16248.whole_ok BoxTrial.VBox16248.node_checks BoxTrial.VBox16248.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16248
/-- archive line 16248: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16248 : BoxMarginAt BoxTrial.VBox16248.target (1/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16248.whole_ok BoxTrial.VBox16248.node_checks (by decide +kernel)
theorem marginK_16248 : BoxMarginAt BoxTrial.VBox16248.target (floorOfK 4000 16248 BoxTrial.VBox16248.target) :=
  boxMarginAt_mono marginAt_16248 (by decide +kernel)
open private BoxTrial.VBox16253.whole_ok BoxTrial.VBox16253.node_checks BoxTrial.VBox16253.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16253
/-- archive line 16253: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16253 : BoxMarginAt BoxTrial.VBox16253.target (23/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16253.whole_ok BoxTrial.VBox16253.node_checks (by decide +kernel)
theorem marginK_16253 : BoxMarginAt BoxTrial.VBox16253.target (floorOfK 4000 16253 BoxTrial.VBox16253.target) :=
  boxMarginAt_mono marginAt_16253 (by decide +kernel)
open private BoxTrial.VBox16255.whole_ok BoxTrial.VBox16255.node_checks BoxTrial.VBox16255.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16255
/-- archive line 16255: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16255 : BoxMarginAt BoxTrial.VBox16255.target (99/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16255.whole_ok BoxTrial.VBox16255.node_checks (by decide +kernel)
theorem marginK_16255 : BoxMarginAt BoxTrial.VBox16255.target (floorOfK 4000 16255 BoxTrial.VBox16255.target) :=
  boxMarginAt_mono marginAt_16255 (by decide +kernel)
open private BoxTrial.VBox16256.whole_ok BoxTrial.VBox16256.node_checks BoxTrial.VBox16256.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16256
/-- archive line 16256: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16256 : BoxMarginAt BoxTrial.VBox16256.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16256.whole_ok BoxTrial.VBox16256.node_checks (by decide +kernel)
theorem marginK_16256 : BoxMarginAt BoxTrial.VBox16256.target (floorOfK 4000 16256 BoxTrial.VBox16256.target) :=
  boxMarginAt_mono marginAt_16256 (by decide +kernel)
open private BoxTrial.VBox16260.whole_ok BoxTrial.VBox16260.node_checks BoxTrial.VBox16260.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16260
/-- archive line 16260: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16260 : BoxMarginAt BoxTrial.VBox16260.target (33/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16260.whole_ok BoxTrial.VBox16260.node_checks (by decide +kernel)
theorem marginK_16260 : BoxMarginAt BoxTrial.VBox16260.target (floorOfK 4000 16260 BoxTrial.VBox16260.target) :=
  boxMarginAt_mono marginAt_16260 (by decide +kernel)
open private BoxTrial.VBox16261.whole_ok BoxTrial.VBox16261.node_checks BoxTrial.VBox16261.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16261
/-- archive line 16261: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16261 : BoxMarginAt BoxTrial.VBox16261.target (7/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16261.whole_ok BoxTrial.VBox16261.node_checks (by decide +kernel)
theorem marginK_16261 : BoxMarginAt BoxTrial.VBox16261.target (floorOfK 4000 16261 BoxTrial.VBox16261.target) :=
  boxMarginAt_mono marginAt_16261 (by decide +kernel)
open private BoxTrial.VBox16263.whole_ok BoxTrial.VBox16263.node_checks BoxTrial.VBox16263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16263
/-- archive line 16263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16263 : BoxMarginAt BoxTrial.VBox16263.target (7/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16263.whole_ok BoxTrial.VBox16263.node_checks (by decide +kernel)
theorem marginK_16263 : BoxMarginAt BoxTrial.VBox16263.target (floorOfK 4000 16263 BoxTrial.VBox16263.target) :=
  boxMarginAt_mono marginAt_16263 (by decide +kernel)
open private BoxTrial.VBox16282.whole_ok BoxTrial.VBox16282.node_checks BoxTrial.VBox16282.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16282
/-- archive line 16282: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16282 : BoxMarginAt BoxTrial.VBox16282.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16282.whole_ok BoxTrial.VBox16282.node_checks (by decide +kernel)
theorem marginK_16282 : BoxMarginAt BoxTrial.VBox16282.target (floorOfK 4000 16282 BoxTrial.VBox16282.target) :=
  boxMarginAt_mono marginAt_16282 (by decide +kernel)
open private BoxTrial.VBox16297.whole_ok BoxTrial.VBox16297.node_checks BoxTrial.VBox16297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16297
/-- archive line 16297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16297 : BoxMarginAt BoxTrial.VBox16297.target (41/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16297.whole_ok BoxTrial.VBox16297.node_checks (by decide +kernel)
theorem marginK_16297 : BoxMarginAt BoxTrial.VBox16297.target (floorOfK 4000 16297 BoxTrial.VBox16297.target) :=
  boxMarginAt_mono marginAt_16297 (by decide +kernel)
open private BoxTrial.VBox16298.whole_ok BoxTrial.VBox16298.node_checks BoxTrial.VBox16298.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16298
/-- archive line 16298: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16298 : BoxMarginAt BoxTrial.VBox16298.target (49/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16298.whole_ok BoxTrial.VBox16298.node_checks (by decide +kernel)
theorem marginK_16298 : BoxMarginAt BoxTrial.VBox16298.target (floorOfK 4000 16298 BoxTrial.VBox16298.target) :=
  boxMarginAt_mono marginAt_16298 (by decide +kernel)
open private BoxTrial.VBox16302.whole_ok BoxTrial.VBox16302.node_checks BoxTrial.VBox16302.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16302
/-- archive line 16302: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16302 : BoxMarginAt BoxTrial.VBox16302.target (17/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16302.whole_ok BoxTrial.VBox16302.node_checks (by decide +kernel)
theorem marginK_16302 : BoxMarginAt BoxTrial.VBox16302.target (floorOfK 4000 16302 BoxTrial.VBox16302.target) :=
  boxMarginAt_mono marginAt_16302 (by decide +kernel)
open private BoxTrial.VBox16305.whole_ok BoxTrial.VBox16305.node_checks BoxTrial.VBox16305.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16305
/-- archive line 16305: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16305 : BoxMarginAt BoxTrial.VBox16305.target (9/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16305.whole_ok BoxTrial.VBox16305.node_checks (by decide +kernel)
theorem marginK_16305 : BoxMarginAt BoxTrial.VBox16305.target (floorOfK 4000 16305 BoxTrial.VBox16305.target) :=
  boxMarginAt_mono marginAt_16305 (by decide +kernel)
open private BoxTrial.VBox16308.whole_ok BoxTrial.VBox16308.node_checks BoxTrial.VBox16308.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16308
/-- archive line 16308: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16308 : BoxMarginAt BoxTrial.VBox16308.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16308.whole_ok BoxTrial.VBox16308.node_checks (by decide +kernel)
theorem marginK_16308 : BoxMarginAt BoxTrial.VBox16308.target (floorOfK 4000 16308 BoxTrial.VBox16308.target) :=
  boxMarginAt_mono marginAt_16308 (by decide +kernel)
open private BoxTrial.VBox16309.whole_ok BoxTrial.VBox16309.node_checks BoxTrial.VBox16309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16309
/-- archive line 16309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16309 : BoxMarginAt BoxTrial.VBox16309.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox16309.whole_ok BoxTrial.VBox16309.node_checks (by decide +kernel)
theorem marginK_16309 : BoxMarginAt BoxTrial.VBox16309.target (floorOfK 4000 16309 BoxTrial.VBox16309.target) :=
  boxMarginAt_mono marginAt_16309 (by decide +kernel)
open private BoxTrial.VBox16311.whole_ok BoxTrial.VBox16311.node_checks BoxTrial.VBox16311.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16311
/-- archive line 16311: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16311 : BoxMarginAt BoxTrial.VBox16311.target (71/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16311.whole_ok BoxTrial.VBox16311.node_checks (by decide +kernel)
theorem marginK_16311 : BoxMarginAt BoxTrial.VBox16311.target (floorOfK 4000 16311 BoxTrial.VBox16311.target) :=
  boxMarginAt_mono marginAt_16311 (by decide +kernel)
open private BoxTrial.VBox16312.whole_ok BoxTrial.VBox16312.node_checks BoxTrial.VBox16312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16312
/-- archive line 16312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16312 : BoxMarginAt BoxTrial.VBox16312.target (81/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16312.whole_ok BoxTrial.VBox16312.node_checks (by decide +kernel)
theorem marginK_16312 : BoxMarginAt BoxTrial.VBox16312.target (floorOfK 4000 16312 BoxTrial.VBox16312.target) :=
  boxMarginAt_mono marginAt_16312 (by decide +kernel)
open private BoxTrial.VBox16336.whole_ok BoxTrial.VBox16336.node_checks BoxTrial.VBox16336.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16336
/-- archive line 16336: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16336 : BoxMarginAt BoxTrial.VBox16336.target (19/5000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16336.whole_ok BoxTrial.VBox16336.node_checks (by decide +kernel)
theorem marginK_16336 : BoxMarginAt BoxTrial.VBox16336.target (floorOfK 4000 16336 BoxTrial.VBox16336.target) :=
  boxMarginAt_mono marginAt_16336 (by decide +kernel)
open private BoxTrial.VBox16337.whole_ok BoxTrial.VBox16337.node_checks BoxTrial.VBox16337.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16337
/-- archive line 16337: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16337 : BoxMarginAt BoxTrial.VBox16337.target (3/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16337.whole_ok BoxTrial.VBox16337.node_checks (by decide +kernel)
theorem marginK_16337 : BoxMarginAt BoxTrial.VBox16337.target (floorOfK 4000 16337 BoxTrial.VBox16337.target) :=
  boxMarginAt_mono marginAt_16337 (by decide +kernel)
open private BoxTrial.VBox16348.whole_ok BoxTrial.VBox16348.node_checks BoxTrial.VBox16348.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16348
/-- archive line 16348: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16348 : BoxMarginAt BoxTrial.VBox16348.target (1/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16348.whole_ok BoxTrial.VBox16348.node_checks (by decide +kernel)
theorem marginK_16348 : BoxMarginAt BoxTrial.VBox16348.target (floorOfK 4000 16348 BoxTrial.VBox16348.target) :=
  boxMarginAt_mono marginAt_16348 (by decide +kernel)
open private BoxTrial.VBox16349.whole_ok BoxTrial.VBox16349.node_checks BoxTrial.VBox16349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16349
/-- archive line 16349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16349 : BoxMarginAt BoxTrial.VBox16349.target (1/15625 : ℚ) :=
  valueMarginAt BoxTrial.VBox16349.whole_ok BoxTrial.VBox16349.node_checks (by decide +kernel)
theorem marginK_16349 : BoxMarginAt BoxTrial.VBox16349.target (floorOfK 4000 16349 BoxTrial.VBox16349.target) :=
  boxMarginAt_mono marginAt_16349 (by decide +kernel)
open private BoxTrial.VBox16355.whole_ok BoxTrial.VBox16355.node_checks BoxTrial.VBox16355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16355
/-- archive line 16355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16355 : BoxMarginAt BoxTrial.VBox16355.target (13/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16355.whole_ok BoxTrial.VBox16355.node_checks (by decide +kernel)
theorem marginK_16355 : BoxMarginAt BoxTrial.VBox16355.target (floorOfK 4000 16355 BoxTrial.VBox16355.target) :=
  boxMarginAt_mono marginAt_16355 (by decide +kernel)
open private BoxTrial.VBox16356.whole_ok BoxTrial.VBox16356.node_checks BoxTrial.VBox16356.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16356
/-- archive line 16356: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16356 : BoxMarginAt BoxTrial.VBox16356.target (11/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16356.whole_ok BoxTrial.VBox16356.node_checks (by decide +kernel)
theorem marginK_16356 : BoxMarginAt BoxTrial.VBox16356.target (floorOfK 4000 16356 BoxTrial.VBox16356.target) :=
  boxMarginAt_mono marginAt_16356 (by decide +kernel)
open private BoxTrial.VBox16360.whole_ok BoxTrial.VBox16360.node_checks BoxTrial.VBox16360.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16360
/-- archive line 16360: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16360 : BoxMarginAt BoxTrial.VBox16360.target (7/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16360.whole_ok BoxTrial.VBox16360.node_checks (by decide +kernel)
theorem marginK_16360 : BoxMarginAt BoxTrial.VBox16360.target (floorOfK 4000 16360 BoxTrial.VBox16360.target) :=
  boxMarginAt_mono marginAt_16360 (by decide +kernel)
open private BoxTrial.VBox16361.whole_ok BoxTrial.VBox16361.node_checks BoxTrial.VBox16361.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16361
/-- archive line 16361: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16361 : BoxMarginAt BoxTrial.VBox16361.target (13/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16361.whole_ok BoxTrial.VBox16361.node_checks (by decide +kernel)
theorem marginK_16361 : BoxMarginAt BoxTrial.VBox16361.target (floorOfK 4000 16361 BoxTrial.VBox16361.target) :=
  boxMarginAt_mono marginAt_16361 (by decide +kernel)
open private BoxTrial.VBox16362.whole_ok BoxTrial.VBox16362.node_checks BoxTrial.VBox16362.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16362
/-- archive line 16362: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16362 : BoxMarginAt BoxTrial.VBox16362.target (37/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16362.whole_ok BoxTrial.VBox16362.node_checks (by decide +kernel)
theorem marginK_16362 : BoxMarginAt BoxTrial.VBox16362.target (floorOfK 4000 16362 BoxTrial.VBox16362.target) :=
  boxMarginAt_mono marginAt_16362 (by decide +kernel)
open private BoxTrial.VBox16365.whole_ok BoxTrial.VBox16365.node_checks BoxTrial.VBox16365.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16365
/-- archive line 16365: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16365 : BoxMarginAt BoxTrial.VBox16365.target (9/2500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16365.whole_ok BoxTrial.VBox16365.node_checks (by decide +kernel)
theorem marginK_16365 : BoxMarginAt BoxTrial.VBox16365.target (floorOfK 4000 16365 BoxTrial.VBox16365.target) :=
  boxMarginAt_mono marginAt_16365 (by decide +kernel)
open private BoxTrial.VBox16366.whole_ok BoxTrial.VBox16366.node_checks BoxTrial.VBox16366.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16366
/-- archive line 16366: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16366 : BoxMarginAt BoxTrial.VBox16366.target (13/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16366.whole_ok BoxTrial.VBox16366.node_checks (by decide +kernel)
theorem marginK_16366 : BoxMarginAt BoxTrial.VBox16366.target (floorOfK 4000 16366 BoxTrial.VBox16366.target) :=
  boxMarginAt_mono marginAt_16366 (by decide +kernel)
open private BoxTrial.VBox16368.whole_ok BoxTrial.VBox16368.node_checks BoxTrial.VBox16368.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16368
/-- archive line 16368: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16368 : BoxMarginAt BoxTrial.VBox16368.target (31/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16368.whole_ok BoxTrial.VBox16368.node_checks (by decide +kernel)
theorem marginK_16368 : BoxMarginAt BoxTrial.VBox16368.target (floorOfK 4000 16368 BoxTrial.VBox16368.target) :=
  boxMarginAt_mono marginAt_16368 (by decide +kernel)
open private BoxTrial.VBox16374.whole_ok BoxTrial.VBox16374.node_checks BoxTrial.VBox16374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16374
/-- archive line 16374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16374 : BoxMarginAt BoxTrial.VBox16374.target (1/15625 : ℚ) :=
  valueMarginAt BoxTrial.VBox16374.whole_ok BoxTrial.VBox16374.node_checks (by decide +kernel)
theorem marginK_16374 : BoxMarginAt BoxTrial.VBox16374.target (floorOfK 4000 16374 BoxTrial.VBox16374.target) :=
  boxMarginAt_mono marginAt_16374 (by decide +kernel)
open private BoxTrial.VBox16375.whole_ok BoxTrial.VBox16375.node_checks BoxTrial.VBox16375.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16375
/-- archive line 16375: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16375 : BoxMarginAt BoxTrial.VBox16375.target (43/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox16375.whole_ok BoxTrial.VBox16375.node_checks (by decide +kernel)
theorem marginK_16375 : BoxMarginAt BoxTrial.VBox16375.target (floorOfK 4000 16375 BoxTrial.VBox16375.target) :=
  boxMarginAt_mono marginAt_16375 (by decide +kernel)
open private BoxTrial.VBox16379.whole_ok BoxTrial.VBox16379.node_checks BoxTrial.VBox16379.lower from PerBoxGainProof.Enclosures.ValueBoxes.R16.VBox16379
/-- archive line 16379: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_16379 : BoxMarginAt BoxTrial.VBox16379.target (1/15625 : ℚ) :=
  valueMarginAt BoxTrial.VBox16379.whole_ok BoxTrial.VBox16379.node_checks (by decide +kernel)
theorem marginK_16379 : BoxMarginAt BoxTrial.VBox16379.target (floorOfK 4000 16379 BoxTrial.VBox16379.target) :=
  boxMarginAt_mono marginAt_16379 (by decide +kernel)
end BoxTrial.VAt_c099
