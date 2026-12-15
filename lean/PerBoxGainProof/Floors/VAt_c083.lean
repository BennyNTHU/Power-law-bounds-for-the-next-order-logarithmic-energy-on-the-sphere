import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12190
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12192
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12193
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12196
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12199
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12200
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12202
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12203
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12206
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12207
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12210
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12213
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12220
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12221
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12223
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12224
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12227
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12228
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12230
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12231
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12235
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12236
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12238
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12240
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12241
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12244
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12245
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12247
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12249
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12250
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12255
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12256
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12258
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12259
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12262
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12263
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12265
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12266
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12270
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12273
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12274
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12276
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12277
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12280
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12281
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12285
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12288
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12289
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12291
import PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12295
namespace BoxTrial.VAt_c083
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox12190.whole_ok BoxTrial.VBox12190.node_checks BoxTrial.VBox12190.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12190
/-- archive line 12190: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12190 : BoxMarginAt BoxTrial.VBox12190.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12190.whole_ok BoxTrial.VBox12190.node_checks (by decide +kernel)
theorem marginK_12190 : BoxMarginAt BoxTrial.VBox12190.target (floorOfK 4000 12190 BoxTrial.VBox12190.target) :=
  boxMarginAt_mono marginAt_12190 (by decide +kernel)
open private BoxTrial.VBox12192.whole_ok BoxTrial.VBox12192.node_checks BoxTrial.VBox12192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12192
/-- archive line 12192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12192 : BoxMarginAt BoxTrial.VBox12192.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12192.whole_ok BoxTrial.VBox12192.node_checks (by decide +kernel)
theorem marginK_12192 : BoxMarginAt BoxTrial.VBox12192.target (floorOfK 4000 12192 BoxTrial.VBox12192.target) :=
  boxMarginAt_mono marginAt_12192 (by decide +kernel)
open private BoxTrial.VBox12193.whole_ok BoxTrial.VBox12193.node_checks BoxTrial.VBox12193.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12193
/-- archive line 12193: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12193 : BoxMarginAt BoxTrial.VBox12193.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12193.whole_ok BoxTrial.VBox12193.node_checks (by decide +kernel)
theorem marginK_12193 : BoxMarginAt BoxTrial.VBox12193.target (floorOfK 4000 12193 BoxTrial.VBox12193.target) :=
  boxMarginAt_mono marginAt_12193 (by decide +kernel)
open private BoxTrial.VBox12196.whole_ok BoxTrial.VBox12196.node_checks BoxTrial.VBox12196.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12196
/-- archive line 12196: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12196 : BoxMarginAt BoxTrial.VBox12196.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12196.whole_ok BoxTrial.VBox12196.node_checks (by decide +kernel)
theorem marginK_12196 : BoxMarginAt BoxTrial.VBox12196.target (floorOfK 4000 12196 BoxTrial.VBox12196.target) :=
  boxMarginAt_mono marginAt_12196 (by decide +kernel)
open private BoxTrial.VBox12199.whole_ok BoxTrial.VBox12199.node_checks BoxTrial.VBox12199.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12199
/-- archive line 12199: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12199 : BoxMarginAt BoxTrial.VBox12199.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12199.whole_ok BoxTrial.VBox12199.node_checks (by decide +kernel)
theorem marginK_12199 : BoxMarginAt BoxTrial.VBox12199.target (floorOfK 4000 12199 BoxTrial.VBox12199.target) :=
  boxMarginAt_mono marginAt_12199 (by decide +kernel)
open private BoxTrial.VBox12200.whole_ok BoxTrial.VBox12200.node_checks BoxTrial.VBox12200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12200
/-- archive line 12200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12200 : BoxMarginAt BoxTrial.VBox12200.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12200.whole_ok BoxTrial.VBox12200.node_checks (by decide +kernel)
theorem marginK_12200 : BoxMarginAt BoxTrial.VBox12200.target (floorOfK 4000 12200 BoxTrial.VBox12200.target) :=
  boxMarginAt_mono marginAt_12200 (by decide +kernel)
open private BoxTrial.VBox12202.whole_ok BoxTrial.VBox12202.node_checks BoxTrial.VBox12202.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12202
/-- archive line 12202: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12202 : BoxMarginAt BoxTrial.VBox12202.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12202.whole_ok BoxTrial.VBox12202.node_checks (by decide +kernel)
theorem marginK_12202 : BoxMarginAt BoxTrial.VBox12202.target (floorOfK 4000 12202 BoxTrial.VBox12202.target) :=
  boxMarginAt_mono marginAt_12202 (by decide +kernel)
open private BoxTrial.VBox12203.whole_ok BoxTrial.VBox12203.node_checks BoxTrial.VBox12203.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12203
/-- archive line 12203: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12203 : BoxMarginAt BoxTrial.VBox12203.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12203.whole_ok BoxTrial.VBox12203.node_checks (by decide +kernel)
theorem marginK_12203 : BoxMarginAt BoxTrial.VBox12203.target (floorOfK 4000 12203 BoxTrial.VBox12203.target) :=
  boxMarginAt_mono marginAt_12203 (by decide +kernel)
open private BoxTrial.VBox12206.whole_ok BoxTrial.VBox12206.node_checks BoxTrial.VBox12206.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12206
/-- archive line 12206: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12206 : BoxMarginAt BoxTrial.VBox12206.target (57/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12206.whole_ok BoxTrial.VBox12206.node_checks (by decide +kernel)
theorem marginK_12206 : BoxMarginAt BoxTrial.VBox12206.target (floorOfK 4000 12206 BoxTrial.VBox12206.target) :=
  boxMarginAt_mono marginAt_12206 (by decide +kernel)
open private BoxTrial.VBox12207.whole_ok BoxTrial.VBox12207.node_checks BoxTrial.VBox12207.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12207
/-- archive line 12207: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12207 : BoxMarginAt BoxTrial.VBox12207.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12207.whole_ok BoxTrial.VBox12207.node_checks (by decide +kernel)
theorem marginK_12207 : BoxMarginAt BoxTrial.VBox12207.target (floorOfK 4000 12207 BoxTrial.VBox12207.target) :=
  boxMarginAt_mono marginAt_12207 (by decide +kernel)
open private BoxTrial.VBox12210.whole_ok BoxTrial.VBox12210.node_checks BoxTrial.VBox12210.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12210
/-- archive line 12210: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12210 : BoxMarginAt BoxTrial.VBox12210.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12210.whole_ok BoxTrial.VBox12210.node_checks (by decide +kernel)
theorem marginK_12210 : BoxMarginAt BoxTrial.VBox12210.target (floorOfK 4000 12210 BoxTrial.VBox12210.target) :=
  boxMarginAt_mono marginAt_12210 (by decide +kernel)
open private BoxTrial.VBox12213.whole_ok BoxTrial.VBox12213.node_checks BoxTrial.VBox12213.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12213
/-- archive line 12213: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12213 : BoxMarginAt BoxTrial.VBox12213.target (7/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12213.whole_ok BoxTrial.VBox12213.node_checks (by decide +kernel)
theorem marginK_12213 : BoxMarginAt BoxTrial.VBox12213.target (floorOfK 4000 12213 BoxTrial.VBox12213.target) :=
  boxMarginAt_mono marginAt_12213 (by decide +kernel)
open private BoxTrial.VBox12220.whole_ok BoxTrial.VBox12220.node_checks BoxTrial.VBox12220.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12220
/-- archive line 12220: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12220 : BoxMarginAt BoxTrial.VBox12220.target (43/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12220.whole_ok BoxTrial.VBox12220.node_checks (by decide +kernel)
theorem marginK_12220 : BoxMarginAt BoxTrial.VBox12220.target (floorOfK 4000 12220 BoxTrial.VBox12220.target) :=
  boxMarginAt_mono marginAt_12220 (by decide +kernel)
open private BoxTrial.VBox12221.whole_ok BoxTrial.VBox12221.node_checks BoxTrial.VBox12221.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12221
/-- archive line 12221: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12221 : BoxMarginAt BoxTrial.VBox12221.target (63/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12221.whole_ok BoxTrial.VBox12221.node_checks (by decide +kernel)
theorem marginK_12221 : BoxMarginAt BoxTrial.VBox12221.target (floorOfK 4000 12221 BoxTrial.VBox12221.target) :=
  boxMarginAt_mono marginAt_12221 (by decide +kernel)
open private BoxTrial.VBox12223.whole_ok BoxTrial.VBox12223.node_checks BoxTrial.VBox12223.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12223
/-- archive line 12223: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12223 : BoxMarginAt BoxTrial.VBox12223.target (11/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12223.whole_ok BoxTrial.VBox12223.node_checks (by decide +kernel)
theorem marginK_12223 : BoxMarginAt BoxTrial.VBox12223.target (floorOfK 4000 12223 BoxTrial.VBox12223.target) :=
  boxMarginAt_mono marginAt_12223 (by decide +kernel)
open private BoxTrial.VBox12224.whole_ok BoxTrial.VBox12224.node_checks BoxTrial.VBox12224.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12224
/-- archive line 12224: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12224 : BoxMarginAt BoxTrial.VBox12224.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12224.whole_ok BoxTrial.VBox12224.node_checks (by decide +kernel)
theorem marginK_12224 : BoxMarginAt BoxTrial.VBox12224.target (floorOfK 4000 12224 BoxTrial.VBox12224.target) :=
  boxMarginAt_mono marginAt_12224 (by decide +kernel)
open private BoxTrial.VBox12227.whole_ok BoxTrial.VBox12227.node_checks BoxTrial.VBox12227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12227
/-- archive line 12227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12227 : BoxMarginAt BoxTrial.VBox12227.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12227.whole_ok BoxTrial.VBox12227.node_checks (by decide +kernel)
theorem marginK_12227 : BoxMarginAt BoxTrial.VBox12227.target (floorOfK 4000 12227 BoxTrial.VBox12227.target) :=
  boxMarginAt_mono marginAt_12227 (by decide +kernel)
open private BoxTrial.VBox12228.whole_ok BoxTrial.VBox12228.node_checks BoxTrial.VBox12228.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12228
/-- archive line 12228: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12228 : BoxMarginAt BoxTrial.VBox12228.target (17/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12228.whole_ok BoxTrial.VBox12228.node_checks (by decide +kernel)
theorem marginK_12228 : BoxMarginAt BoxTrial.VBox12228.target (floorOfK 4000 12228 BoxTrial.VBox12228.target) :=
  boxMarginAt_mono marginAt_12228 (by decide +kernel)
open private BoxTrial.VBox12230.whole_ok BoxTrial.VBox12230.node_checks BoxTrial.VBox12230.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12230
/-- archive line 12230: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12230 : BoxMarginAt BoxTrial.VBox12230.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12230.whole_ok BoxTrial.VBox12230.node_checks (by decide +kernel)
theorem marginK_12230 : BoxMarginAt BoxTrial.VBox12230.target (floorOfK 4000 12230 BoxTrial.VBox12230.target) :=
  boxMarginAt_mono marginAt_12230 (by decide +kernel)
open private BoxTrial.VBox12231.whole_ok BoxTrial.VBox12231.node_checks BoxTrial.VBox12231.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12231
/-- archive line 12231: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12231 : BoxMarginAt BoxTrial.VBox12231.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12231.whole_ok BoxTrial.VBox12231.node_checks (by decide +kernel)
theorem marginK_12231 : BoxMarginAt BoxTrial.VBox12231.target (floorOfK 4000 12231 BoxTrial.VBox12231.target) :=
  boxMarginAt_mono marginAt_12231 (by decide +kernel)
open private BoxTrial.VBox12235.whole_ok BoxTrial.VBox12235.node_checks BoxTrial.VBox12235.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12235
/-- archive line 12235: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12235 : BoxMarginAt BoxTrial.VBox12235.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12235.whole_ok BoxTrial.VBox12235.node_checks (by decide +kernel)
theorem marginK_12235 : BoxMarginAt BoxTrial.VBox12235.target (floorOfK 4000 12235 BoxTrial.VBox12235.target) :=
  boxMarginAt_mono marginAt_12235 (by decide +kernel)
open private BoxTrial.VBox12236.whole_ok BoxTrial.VBox12236.node_checks BoxTrial.VBox12236.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12236
/-- archive line 12236: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12236 : BoxMarginAt BoxTrial.VBox12236.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12236.whole_ok BoxTrial.VBox12236.node_checks (by decide +kernel)
theorem marginK_12236 : BoxMarginAt BoxTrial.VBox12236.target (floorOfK 4000 12236 BoxTrial.VBox12236.target) :=
  boxMarginAt_mono marginAt_12236 (by decide +kernel)
open private BoxTrial.VBox12238.whole_ok BoxTrial.VBox12238.node_checks BoxTrial.VBox12238.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12238
/-- archive line 12238: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12238 : BoxMarginAt BoxTrial.VBox12238.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12238.whole_ok BoxTrial.VBox12238.node_checks (by decide +kernel)
theorem marginK_12238 : BoxMarginAt BoxTrial.VBox12238.target (floorOfK 4000 12238 BoxTrial.VBox12238.target) :=
  boxMarginAt_mono marginAt_12238 (by decide +kernel)
open private BoxTrial.VBox12240.whole_ok BoxTrial.VBox12240.node_checks BoxTrial.VBox12240.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12240
/-- archive line 12240: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12240 : BoxMarginAt BoxTrial.VBox12240.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12240.whole_ok BoxTrial.VBox12240.node_checks (by decide +kernel)
theorem marginK_12240 : BoxMarginAt BoxTrial.VBox12240.target (floorOfK 4000 12240 BoxTrial.VBox12240.target) :=
  boxMarginAt_mono marginAt_12240 (by decide +kernel)
open private BoxTrial.VBox12241.whole_ok BoxTrial.VBox12241.node_checks BoxTrial.VBox12241.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12241
/-- archive line 12241: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12241 : BoxMarginAt BoxTrial.VBox12241.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12241.whole_ok BoxTrial.VBox12241.node_checks (by decide +kernel)
theorem marginK_12241 : BoxMarginAt BoxTrial.VBox12241.target (floorOfK 4000 12241 BoxTrial.VBox12241.target) :=
  boxMarginAt_mono marginAt_12241 (by decide +kernel)
open private BoxTrial.VBox12244.whole_ok BoxTrial.VBox12244.node_checks BoxTrial.VBox12244.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12244
/-- archive line 12244: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12244 : BoxMarginAt BoxTrial.VBox12244.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12244.whole_ok BoxTrial.VBox12244.node_checks (by decide +kernel)
theorem marginK_12244 : BoxMarginAt BoxTrial.VBox12244.target (floorOfK 4000 12244 BoxTrial.VBox12244.target) :=
  boxMarginAt_mono marginAt_12244 (by decide +kernel)
open private BoxTrial.VBox12245.whole_ok BoxTrial.VBox12245.node_checks BoxTrial.VBox12245.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12245
/-- archive line 12245: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12245 : BoxMarginAt BoxTrial.VBox12245.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox12245.whole_ok BoxTrial.VBox12245.node_checks (by decide +kernel)
theorem marginK_12245 : BoxMarginAt BoxTrial.VBox12245.target (floorOfK 4000 12245 BoxTrial.VBox12245.target) :=
  boxMarginAt_mono marginAt_12245 (by decide +kernel)
open private BoxTrial.VBox12247.whole_ok BoxTrial.VBox12247.node_checks BoxTrial.VBox12247.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12247
/-- archive line 12247: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12247 : BoxMarginAt BoxTrial.VBox12247.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12247.whole_ok BoxTrial.VBox12247.node_checks (by decide +kernel)
theorem marginK_12247 : BoxMarginAt BoxTrial.VBox12247.target (floorOfK 4000 12247 BoxTrial.VBox12247.target) :=
  boxMarginAt_mono marginAt_12247 (by decide +kernel)
open private BoxTrial.VBox12249.whole_ok BoxTrial.VBox12249.node_checks BoxTrial.VBox12249.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12249
/-- archive line 12249: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12249 : BoxMarginAt BoxTrial.VBox12249.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12249.whole_ok BoxTrial.VBox12249.node_checks (by decide +kernel)
theorem marginK_12249 : BoxMarginAt BoxTrial.VBox12249.target (floorOfK 4000 12249 BoxTrial.VBox12249.target) :=
  boxMarginAt_mono marginAt_12249 (by decide +kernel)
open private BoxTrial.VBox12250.whole_ok BoxTrial.VBox12250.node_checks BoxTrial.VBox12250.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12250
/-- archive line 12250: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12250 : BoxMarginAt BoxTrial.VBox12250.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12250.whole_ok BoxTrial.VBox12250.node_checks (by decide +kernel)
theorem marginK_12250 : BoxMarginAt BoxTrial.VBox12250.target (floorOfK 4000 12250 BoxTrial.VBox12250.target) :=
  boxMarginAt_mono marginAt_12250 (by decide +kernel)
open private BoxTrial.VBox12255.whole_ok BoxTrial.VBox12255.node_checks BoxTrial.VBox12255.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12255
/-- archive line 12255: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12255 : BoxMarginAt BoxTrial.VBox12255.target (91/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12255.whole_ok BoxTrial.VBox12255.node_checks (by decide +kernel)
theorem marginK_12255 : BoxMarginAt BoxTrial.VBox12255.target (floorOfK 4000 12255 BoxTrial.VBox12255.target) :=
  boxMarginAt_mono marginAt_12255 (by decide +kernel)
open private BoxTrial.VBox12256.whole_ok BoxTrial.VBox12256.node_checks BoxTrial.VBox12256.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12256
/-- archive line 12256: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12256 : BoxMarginAt BoxTrial.VBox12256.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12256.whole_ok BoxTrial.VBox12256.node_checks (by decide +kernel)
theorem marginK_12256 : BoxMarginAt BoxTrial.VBox12256.target (floorOfK 4000 12256 BoxTrial.VBox12256.target) :=
  boxMarginAt_mono marginAt_12256 (by decide +kernel)
open private BoxTrial.VBox12258.whole_ok BoxTrial.VBox12258.node_checks BoxTrial.VBox12258.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12258
/-- archive line 12258: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12258 : BoxMarginAt BoxTrial.VBox12258.target (19/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12258.whole_ok BoxTrial.VBox12258.node_checks (by decide +kernel)
theorem marginK_12258 : BoxMarginAt BoxTrial.VBox12258.target (floorOfK 4000 12258 BoxTrial.VBox12258.target) :=
  boxMarginAt_mono marginAt_12258 (by decide +kernel)
open private BoxTrial.VBox12259.whole_ok BoxTrial.VBox12259.node_checks BoxTrial.VBox12259.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12259
/-- archive line 12259: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12259 : BoxMarginAt BoxTrial.VBox12259.target (1/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12259.whole_ok BoxTrial.VBox12259.node_checks (by decide +kernel)
theorem marginK_12259 : BoxMarginAt BoxTrial.VBox12259.target (floorOfK 4000 12259 BoxTrial.VBox12259.target) :=
  boxMarginAt_mono marginAt_12259 (by decide +kernel)
open private BoxTrial.VBox12262.whole_ok BoxTrial.VBox12262.node_checks BoxTrial.VBox12262.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12262
/-- archive line 12262: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12262 : BoxMarginAt BoxTrial.VBox12262.target (47/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12262.whole_ok BoxTrial.VBox12262.node_checks (by decide +kernel)
theorem marginK_12262 : BoxMarginAt BoxTrial.VBox12262.target (floorOfK 4000 12262 BoxTrial.VBox12262.target) :=
  boxMarginAt_mono marginAt_12262 (by decide +kernel)
open private BoxTrial.VBox12263.whole_ok BoxTrial.VBox12263.node_checks BoxTrial.VBox12263.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12263
/-- archive line 12263: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12263 : BoxMarginAt BoxTrial.VBox12263.target (39/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12263.whole_ok BoxTrial.VBox12263.node_checks (by decide +kernel)
theorem marginK_12263 : BoxMarginAt BoxTrial.VBox12263.target (floorOfK 4000 12263 BoxTrial.VBox12263.target) :=
  boxMarginAt_mono marginAt_12263 (by decide +kernel)
open private BoxTrial.VBox12265.whole_ok BoxTrial.VBox12265.node_checks BoxTrial.VBox12265.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12265
/-- archive line 12265: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12265 : BoxMarginAt BoxTrial.VBox12265.target (49/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12265.whole_ok BoxTrial.VBox12265.node_checks (by decide +kernel)
theorem marginK_12265 : BoxMarginAt BoxTrial.VBox12265.target (floorOfK 4000 12265 BoxTrial.VBox12265.target) :=
  boxMarginAt_mono marginAt_12265 (by decide +kernel)
open private BoxTrial.VBox12266.whole_ok BoxTrial.VBox12266.node_checks BoxTrial.VBox12266.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12266
/-- archive line 12266: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12266 : BoxMarginAt BoxTrial.VBox12266.target (17/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12266.whole_ok BoxTrial.VBox12266.node_checks (by decide +kernel)
theorem marginK_12266 : BoxMarginAt BoxTrial.VBox12266.target (floorOfK 4000 12266 BoxTrial.VBox12266.target) :=
  boxMarginAt_mono marginAt_12266 (by decide +kernel)
open private BoxTrial.VBox12270.whole_ok BoxTrial.VBox12270.node_checks BoxTrial.VBox12270.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12270
/-- archive line 12270: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12270 : BoxMarginAt BoxTrial.VBox12270.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12270.whole_ok BoxTrial.VBox12270.node_checks (by decide +kernel)
theorem marginK_12270 : BoxMarginAt BoxTrial.VBox12270.target (floorOfK 4000 12270 BoxTrial.VBox12270.target) :=
  boxMarginAt_mono marginAt_12270 (by decide +kernel)
open private BoxTrial.VBox12273.whole_ok BoxTrial.VBox12273.node_checks BoxTrial.VBox12273.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12273
/-- archive line 12273: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12273 : BoxMarginAt BoxTrial.VBox12273.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12273.whole_ok BoxTrial.VBox12273.node_checks (by decide +kernel)
theorem marginK_12273 : BoxMarginAt BoxTrial.VBox12273.target (floorOfK 4000 12273 BoxTrial.VBox12273.target) :=
  boxMarginAt_mono marginAt_12273 (by decide +kernel)
open private BoxTrial.VBox12274.whole_ok BoxTrial.VBox12274.node_checks BoxTrial.VBox12274.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12274
/-- archive line 12274: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12274 : BoxMarginAt BoxTrial.VBox12274.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox12274.whole_ok BoxTrial.VBox12274.node_checks (by decide +kernel)
theorem marginK_12274 : BoxMarginAt BoxTrial.VBox12274.target (floorOfK 4000 12274 BoxTrial.VBox12274.target) :=
  boxMarginAt_mono marginAt_12274 (by decide +kernel)
open private BoxTrial.VBox12276.whole_ok BoxTrial.VBox12276.node_checks BoxTrial.VBox12276.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12276
/-- archive line 12276: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12276 : BoxMarginAt BoxTrial.VBox12276.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12276.whole_ok BoxTrial.VBox12276.node_checks (by decide +kernel)
theorem marginK_12276 : BoxMarginAt BoxTrial.VBox12276.target (floorOfK 4000 12276 BoxTrial.VBox12276.target) :=
  boxMarginAt_mono marginAt_12276 (by decide +kernel)
open private BoxTrial.VBox12277.whole_ok BoxTrial.VBox12277.node_checks BoxTrial.VBox12277.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12277
/-- archive line 12277: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12277 : BoxMarginAt BoxTrial.VBox12277.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12277.whole_ok BoxTrial.VBox12277.node_checks (by decide +kernel)
theorem marginK_12277 : BoxMarginAt BoxTrial.VBox12277.target (floorOfK 4000 12277 BoxTrial.VBox12277.target) :=
  boxMarginAt_mono marginAt_12277 (by decide +kernel)
open private BoxTrial.VBox12280.whole_ok BoxTrial.VBox12280.node_checks BoxTrial.VBox12280.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12280
/-- archive line 12280: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12280 : BoxMarginAt BoxTrial.VBox12280.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12280.whole_ok BoxTrial.VBox12280.node_checks (by decide +kernel)
theorem marginK_12280 : BoxMarginAt BoxTrial.VBox12280.target (floorOfK 4000 12280 BoxTrial.VBox12280.target) :=
  boxMarginAt_mono marginAt_12280 (by decide +kernel)
open private BoxTrial.VBox12281.whole_ok BoxTrial.VBox12281.node_checks BoxTrial.VBox12281.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12281
/-- archive line 12281: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12281 : BoxMarginAt BoxTrial.VBox12281.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12281.whole_ok BoxTrial.VBox12281.node_checks (by decide +kernel)
theorem marginK_12281 : BoxMarginAt BoxTrial.VBox12281.target (floorOfK 4000 12281 BoxTrial.VBox12281.target) :=
  boxMarginAt_mono marginAt_12281 (by decide +kernel)
open private BoxTrial.VBox12285.whole_ok BoxTrial.VBox12285.node_checks BoxTrial.VBox12285.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12285
/-- archive line 12285: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12285 : BoxMarginAt BoxTrial.VBox12285.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12285.whole_ok BoxTrial.VBox12285.node_checks (by decide +kernel)
theorem marginK_12285 : BoxMarginAt BoxTrial.VBox12285.target (floorOfK 4000 12285 BoxTrial.VBox12285.target) :=
  boxMarginAt_mono marginAt_12285 (by decide +kernel)
open private BoxTrial.VBox12288.whole_ok BoxTrial.VBox12288.node_checks BoxTrial.VBox12288.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12288
/-- archive line 12288: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12288 : BoxMarginAt BoxTrial.VBox12288.target (51/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12288.whole_ok BoxTrial.VBox12288.node_checks (by decide +kernel)
theorem marginK_12288 : BoxMarginAt BoxTrial.VBox12288.target (floorOfK 4000 12288 BoxTrial.VBox12288.target) :=
  boxMarginAt_mono marginAt_12288 (by decide +kernel)
open private BoxTrial.VBox12289.whole_ok BoxTrial.VBox12289.node_checks BoxTrial.VBox12289.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12289
/-- archive line 12289: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12289 : BoxMarginAt BoxTrial.VBox12289.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12289.whole_ok BoxTrial.VBox12289.node_checks (by decide +kernel)
theorem marginK_12289 : BoxMarginAt BoxTrial.VBox12289.target (floorOfK 4000 12289 BoxTrial.VBox12289.target) :=
  boxMarginAt_mono marginAt_12289 (by decide +kernel)
open private BoxTrial.VBox12291.whole_ok BoxTrial.VBox12291.node_checks BoxTrial.VBox12291.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12291
/-- archive line 12291: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12291 : BoxMarginAt BoxTrial.VBox12291.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox12291.whole_ok BoxTrial.VBox12291.node_checks (by decide +kernel)
theorem marginK_12291 : BoxMarginAt BoxTrial.VBox12291.target (floorOfK 4000 12291 BoxTrial.VBox12291.target) :=
  boxMarginAt_mono marginAt_12291 (by decide +kernel)
open private BoxTrial.VBox12295.whole_ok BoxTrial.VBox12295.node_checks BoxTrial.VBox12295.lower from PerBoxGainProof.Enclosures.ValueBoxes.R12.VBox12295
/-- archive line 12295: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_12295 : BoxMarginAt BoxTrial.VBox12295.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox12295.whole_ok BoxTrial.VBox12295.node_checks (by decide +kernel)
theorem marginK_12295 : BoxMarginAt BoxTrial.VBox12295.target (floorOfK 4000 12295 BoxTrial.VBox12295.target) :=
  boxMarginAt_mono marginAt_12295 (by decide +kernel)
end BoxTrial.VAt_c083
