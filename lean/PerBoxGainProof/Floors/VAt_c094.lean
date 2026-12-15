import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14178
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14180
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14181
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14184
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14186
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14187
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14189
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14191
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14192
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14196
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14197
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14199
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14200
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14203
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14205
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14206
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14209
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14210
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14212
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14213
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14218
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14219
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14221
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14222
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14225
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14227
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14228
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14230
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14232
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14233
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14237
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14238
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14240
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14241
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14245
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14246
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14248
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14249
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14252
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14253
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14255
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14256
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14264
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14265
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14267
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14268
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14271
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14272
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14275
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14276
namespace BoxTrial.VAt_c094
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox14178.whole_ok BoxTrial.VBox14178.node_checks BoxTrial.VBox14178.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14178
/-- archive line 14178: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14178 : BoxMarginAt BoxTrial.VBox14178.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14178.whole_ok BoxTrial.VBox14178.node_checks (by decide +kernel)
theorem marginK_14178 : BoxMarginAt BoxTrial.VBox14178.target (floorOfK 4000 14178 BoxTrial.VBox14178.target) :=
  boxMarginAt_mono marginAt_14178 (by decide +kernel)
open private BoxTrial.VBox14180.whole_ok BoxTrial.VBox14180.node_checks BoxTrial.VBox14180.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14180
/-- archive line 14180: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14180 : BoxMarginAt BoxTrial.VBox14180.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14180.whole_ok BoxTrial.VBox14180.node_checks (by decide +kernel)
theorem marginK_14180 : BoxMarginAt BoxTrial.VBox14180.target (floorOfK 4000 14180 BoxTrial.VBox14180.target) :=
  boxMarginAt_mono marginAt_14180 (by decide +kernel)
open private BoxTrial.VBox14181.whole_ok BoxTrial.VBox14181.node_checks BoxTrial.VBox14181.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14181
/-- archive line 14181: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14181 : BoxMarginAt BoxTrial.VBox14181.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14181.whole_ok BoxTrial.VBox14181.node_checks (by decide +kernel)
theorem marginK_14181 : BoxMarginAt BoxTrial.VBox14181.target (floorOfK 4000 14181 BoxTrial.VBox14181.target) :=
  boxMarginAt_mono marginAt_14181 (by decide +kernel)
open private BoxTrial.VBox14184.whole_ok BoxTrial.VBox14184.node_checks BoxTrial.VBox14184.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14184
/-- archive line 14184: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14184 : BoxMarginAt BoxTrial.VBox14184.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14184.whole_ok BoxTrial.VBox14184.node_checks (by decide +kernel)
theorem marginK_14184 : BoxMarginAt BoxTrial.VBox14184.target (floorOfK 4000 14184 BoxTrial.VBox14184.target) :=
  boxMarginAt_mono marginAt_14184 (by decide +kernel)
open private BoxTrial.VBox14186.whole_ok BoxTrial.VBox14186.node_checks BoxTrial.VBox14186.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14186
/-- archive line 14186: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14186 : BoxMarginAt BoxTrial.VBox14186.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14186.whole_ok BoxTrial.VBox14186.node_checks (by decide +kernel)
theorem marginK_14186 : BoxMarginAt BoxTrial.VBox14186.target (floorOfK 4000 14186 BoxTrial.VBox14186.target) :=
  boxMarginAt_mono marginAt_14186 (by decide +kernel)
open private BoxTrial.VBox14187.whole_ok BoxTrial.VBox14187.node_checks BoxTrial.VBox14187.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14187
/-- archive line 14187: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14187 : BoxMarginAt BoxTrial.VBox14187.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14187.whole_ok BoxTrial.VBox14187.node_checks (by decide +kernel)
theorem marginK_14187 : BoxMarginAt BoxTrial.VBox14187.target (floorOfK 4000 14187 BoxTrial.VBox14187.target) :=
  boxMarginAt_mono marginAt_14187 (by decide +kernel)
open private BoxTrial.VBox14189.whole_ok BoxTrial.VBox14189.node_checks BoxTrial.VBox14189.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14189
/-- archive line 14189: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14189 : BoxMarginAt BoxTrial.VBox14189.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14189.whole_ok BoxTrial.VBox14189.node_checks (by decide +kernel)
theorem marginK_14189 : BoxMarginAt BoxTrial.VBox14189.target (floorOfK 4000 14189 BoxTrial.VBox14189.target) :=
  boxMarginAt_mono marginAt_14189 (by decide +kernel)
open private BoxTrial.VBox14191.whole_ok BoxTrial.VBox14191.node_checks BoxTrial.VBox14191.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14191
/-- archive line 14191: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14191 : BoxMarginAt BoxTrial.VBox14191.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14191.whole_ok BoxTrial.VBox14191.node_checks (by decide +kernel)
theorem marginK_14191 : BoxMarginAt BoxTrial.VBox14191.target (floorOfK 4000 14191 BoxTrial.VBox14191.target) :=
  boxMarginAt_mono marginAt_14191 (by decide +kernel)
open private BoxTrial.VBox14192.whole_ok BoxTrial.VBox14192.node_checks BoxTrial.VBox14192.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14192
/-- archive line 14192: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14192 : BoxMarginAt BoxTrial.VBox14192.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14192.whole_ok BoxTrial.VBox14192.node_checks (by decide +kernel)
theorem marginK_14192 : BoxMarginAt BoxTrial.VBox14192.target (floorOfK 4000 14192 BoxTrial.VBox14192.target) :=
  boxMarginAt_mono marginAt_14192 (by decide +kernel)
open private BoxTrial.VBox14196.whole_ok BoxTrial.VBox14196.node_checks BoxTrial.VBox14196.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14196
/-- archive line 14196: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14196 : BoxMarginAt BoxTrial.VBox14196.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14196.whole_ok BoxTrial.VBox14196.node_checks (by decide +kernel)
theorem marginK_14196 : BoxMarginAt BoxTrial.VBox14196.target (floorOfK 4000 14196 BoxTrial.VBox14196.target) :=
  boxMarginAt_mono marginAt_14196 (by decide +kernel)
open private BoxTrial.VBox14197.whole_ok BoxTrial.VBox14197.node_checks BoxTrial.VBox14197.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14197
/-- archive line 14197: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14197 : BoxMarginAt BoxTrial.VBox14197.target (1/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14197.whole_ok BoxTrial.VBox14197.node_checks (by decide +kernel)
theorem marginK_14197 : BoxMarginAt BoxTrial.VBox14197.target (floorOfK 4000 14197 BoxTrial.VBox14197.target) :=
  boxMarginAt_mono marginAt_14197 (by decide +kernel)
open private BoxTrial.VBox14199.whole_ok BoxTrial.VBox14199.node_checks BoxTrial.VBox14199.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14199
/-- archive line 14199: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14199 : BoxMarginAt BoxTrial.VBox14199.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14199.whole_ok BoxTrial.VBox14199.node_checks (by decide +kernel)
theorem marginK_14199 : BoxMarginAt BoxTrial.VBox14199.target (floorOfK 4000 14199 BoxTrial.VBox14199.target) :=
  boxMarginAt_mono marginAt_14199 (by decide +kernel)
open private BoxTrial.VBox14200.whole_ok BoxTrial.VBox14200.node_checks BoxTrial.VBox14200.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14200
/-- archive line 14200: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14200 : BoxMarginAt BoxTrial.VBox14200.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14200.whole_ok BoxTrial.VBox14200.node_checks (by decide +kernel)
theorem marginK_14200 : BoxMarginAt BoxTrial.VBox14200.target (floorOfK 4000 14200 BoxTrial.VBox14200.target) :=
  boxMarginAt_mono marginAt_14200 (by decide +kernel)
open private BoxTrial.VBox14203.whole_ok BoxTrial.VBox14203.node_checks BoxTrial.VBox14203.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14203
/-- archive line 14203: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14203 : BoxMarginAt BoxTrial.VBox14203.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14203.whole_ok BoxTrial.VBox14203.node_checks (by decide +kernel)
theorem marginK_14203 : BoxMarginAt BoxTrial.VBox14203.target (floorOfK 4000 14203 BoxTrial.VBox14203.target) :=
  boxMarginAt_mono marginAt_14203 (by decide +kernel)
open private BoxTrial.VBox14205.whole_ok BoxTrial.VBox14205.node_checks BoxTrial.VBox14205.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14205
/-- archive line 14205: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14205 : BoxMarginAt BoxTrial.VBox14205.target (19/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14205.whole_ok BoxTrial.VBox14205.node_checks (by decide +kernel)
theorem marginK_14205 : BoxMarginAt BoxTrial.VBox14205.target (floorOfK 4000 14205 BoxTrial.VBox14205.target) :=
  boxMarginAt_mono marginAt_14205 (by decide +kernel)
open private BoxTrial.VBox14206.whole_ok BoxTrial.VBox14206.node_checks BoxTrial.VBox14206.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14206
/-- archive line 14206: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14206 : BoxMarginAt BoxTrial.VBox14206.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14206.whole_ok BoxTrial.VBox14206.node_checks (by decide +kernel)
theorem marginK_14206 : BoxMarginAt BoxTrial.VBox14206.target (floorOfK 4000 14206 BoxTrial.VBox14206.target) :=
  boxMarginAt_mono marginAt_14206 (by decide +kernel)
open private BoxTrial.VBox14209.whole_ok BoxTrial.VBox14209.node_checks BoxTrial.VBox14209.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14209
/-- archive line 14209: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14209 : BoxMarginAt BoxTrial.VBox14209.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14209.whole_ok BoxTrial.VBox14209.node_checks (by decide +kernel)
theorem marginK_14209 : BoxMarginAt BoxTrial.VBox14209.target (floorOfK 4000 14209 BoxTrial.VBox14209.target) :=
  boxMarginAt_mono marginAt_14209 (by decide +kernel)
open private BoxTrial.VBox14210.whole_ok BoxTrial.VBox14210.node_checks BoxTrial.VBox14210.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14210
/-- archive line 14210: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14210 : BoxMarginAt BoxTrial.VBox14210.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14210.whole_ok BoxTrial.VBox14210.node_checks (by decide +kernel)
theorem marginK_14210 : BoxMarginAt BoxTrial.VBox14210.target (floorOfK 4000 14210 BoxTrial.VBox14210.target) :=
  boxMarginAt_mono marginAt_14210 (by decide +kernel)
open private BoxTrial.VBox14212.whole_ok BoxTrial.VBox14212.node_checks BoxTrial.VBox14212.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14212
/-- archive line 14212: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14212 : BoxMarginAt BoxTrial.VBox14212.target (3/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14212.whole_ok BoxTrial.VBox14212.node_checks (by decide +kernel)
theorem marginK_14212 : BoxMarginAt BoxTrial.VBox14212.target (floorOfK 4000 14212 BoxTrial.VBox14212.target) :=
  boxMarginAt_mono marginAt_14212 (by decide +kernel)
open private BoxTrial.VBox14213.whole_ok BoxTrial.VBox14213.node_checks BoxTrial.VBox14213.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14213
/-- archive line 14213: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14213 : BoxMarginAt BoxTrial.VBox14213.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14213.whole_ok BoxTrial.VBox14213.node_checks (by decide +kernel)
theorem marginK_14213 : BoxMarginAt BoxTrial.VBox14213.target (floorOfK 4000 14213 BoxTrial.VBox14213.target) :=
  boxMarginAt_mono marginAt_14213 (by decide +kernel)
open private BoxTrial.VBox14218.whole_ok BoxTrial.VBox14218.node_checks BoxTrial.VBox14218.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14218
/-- archive line 14218: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14218 : BoxMarginAt BoxTrial.VBox14218.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14218.whole_ok BoxTrial.VBox14218.node_checks (by decide +kernel)
theorem marginK_14218 : BoxMarginAt BoxTrial.VBox14218.target (floorOfK 4000 14218 BoxTrial.VBox14218.target) :=
  boxMarginAt_mono marginAt_14218 (by decide +kernel)
open private BoxTrial.VBox14219.whole_ok BoxTrial.VBox14219.node_checks BoxTrial.VBox14219.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14219
/-- archive line 14219: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14219 : BoxMarginAt BoxTrial.VBox14219.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14219.whole_ok BoxTrial.VBox14219.node_checks (by decide +kernel)
theorem marginK_14219 : BoxMarginAt BoxTrial.VBox14219.target (floorOfK 4000 14219 BoxTrial.VBox14219.target) :=
  boxMarginAt_mono marginAt_14219 (by decide +kernel)
open private BoxTrial.VBox14221.whole_ok BoxTrial.VBox14221.node_checks BoxTrial.VBox14221.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14221
/-- archive line 14221: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14221 : BoxMarginAt BoxTrial.VBox14221.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14221.whole_ok BoxTrial.VBox14221.node_checks (by decide +kernel)
theorem marginK_14221 : BoxMarginAt BoxTrial.VBox14221.target (floorOfK 4000 14221 BoxTrial.VBox14221.target) :=
  boxMarginAt_mono marginAt_14221 (by decide +kernel)
open private BoxTrial.VBox14222.whole_ok BoxTrial.VBox14222.node_checks BoxTrial.VBox14222.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14222
/-- archive line 14222: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14222 : BoxMarginAt BoxTrial.VBox14222.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14222.whole_ok BoxTrial.VBox14222.node_checks (by decide +kernel)
theorem marginK_14222 : BoxMarginAt BoxTrial.VBox14222.target (floorOfK 4000 14222 BoxTrial.VBox14222.target) :=
  boxMarginAt_mono marginAt_14222 (by decide +kernel)
open private BoxTrial.VBox14225.whole_ok BoxTrial.VBox14225.node_checks BoxTrial.VBox14225.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14225
/-- archive line 14225: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14225 : BoxMarginAt BoxTrial.VBox14225.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14225.whole_ok BoxTrial.VBox14225.node_checks (by decide +kernel)
theorem marginK_14225 : BoxMarginAt BoxTrial.VBox14225.target (floorOfK 4000 14225 BoxTrial.VBox14225.target) :=
  boxMarginAt_mono marginAt_14225 (by decide +kernel)
open private BoxTrial.VBox14227.whole_ok BoxTrial.VBox14227.node_checks BoxTrial.VBox14227.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14227
/-- archive line 14227: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14227 : BoxMarginAt BoxTrial.VBox14227.target (71/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14227.whole_ok BoxTrial.VBox14227.node_checks (by decide +kernel)
theorem marginK_14227 : BoxMarginAt BoxTrial.VBox14227.target (floorOfK 4000 14227 BoxTrial.VBox14227.target) :=
  boxMarginAt_mono marginAt_14227 (by decide +kernel)
open private BoxTrial.VBox14228.whole_ok BoxTrial.VBox14228.node_checks BoxTrial.VBox14228.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14228
/-- archive line 14228: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14228 : BoxMarginAt BoxTrial.VBox14228.target (39/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14228.whole_ok BoxTrial.VBox14228.node_checks (by decide +kernel)
theorem marginK_14228 : BoxMarginAt BoxTrial.VBox14228.target (floorOfK 4000 14228 BoxTrial.VBox14228.target) :=
  boxMarginAt_mono marginAt_14228 (by decide +kernel)
open private BoxTrial.VBox14230.whole_ok BoxTrial.VBox14230.node_checks BoxTrial.VBox14230.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14230
/-- archive line 14230: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14230 : BoxMarginAt BoxTrial.VBox14230.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14230.whole_ok BoxTrial.VBox14230.node_checks (by decide +kernel)
theorem marginK_14230 : BoxMarginAt BoxTrial.VBox14230.target (floorOfK 4000 14230 BoxTrial.VBox14230.target) :=
  boxMarginAt_mono marginAt_14230 (by decide +kernel)
open private BoxTrial.VBox14232.whole_ok BoxTrial.VBox14232.node_checks BoxTrial.VBox14232.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14232
/-- archive line 14232: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14232 : BoxMarginAt BoxTrial.VBox14232.target (9/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14232.whole_ok BoxTrial.VBox14232.node_checks (by decide +kernel)
theorem marginK_14232 : BoxMarginAt BoxTrial.VBox14232.target (floorOfK 4000 14232 BoxTrial.VBox14232.target) :=
  boxMarginAt_mono marginAt_14232 (by decide +kernel)
open private BoxTrial.VBox14233.whole_ok BoxTrial.VBox14233.node_checks BoxTrial.VBox14233.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14233
/-- archive line 14233: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14233 : BoxMarginAt BoxTrial.VBox14233.target (37/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14233.whole_ok BoxTrial.VBox14233.node_checks (by decide +kernel)
theorem marginK_14233 : BoxMarginAt BoxTrial.VBox14233.target (floorOfK 4000 14233 BoxTrial.VBox14233.target) :=
  boxMarginAt_mono marginAt_14233 (by decide +kernel)
open private BoxTrial.VBox14237.whole_ok BoxTrial.VBox14237.node_checks BoxTrial.VBox14237.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14237
/-- archive line 14237: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14237 : BoxMarginAt BoxTrial.VBox14237.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14237.whole_ok BoxTrial.VBox14237.node_checks (by decide +kernel)
theorem marginK_14237 : BoxMarginAt BoxTrial.VBox14237.target (floorOfK 4000 14237 BoxTrial.VBox14237.target) :=
  boxMarginAt_mono marginAt_14237 (by decide +kernel)
open private BoxTrial.VBox14238.whole_ok BoxTrial.VBox14238.node_checks BoxTrial.VBox14238.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14238
/-- archive line 14238: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14238 : BoxMarginAt BoxTrial.VBox14238.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14238.whole_ok BoxTrial.VBox14238.node_checks (by decide +kernel)
theorem marginK_14238 : BoxMarginAt BoxTrial.VBox14238.target (floorOfK 4000 14238 BoxTrial.VBox14238.target) :=
  boxMarginAt_mono marginAt_14238 (by decide +kernel)
open private BoxTrial.VBox14240.whole_ok BoxTrial.VBox14240.node_checks BoxTrial.VBox14240.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14240
/-- archive line 14240: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14240 : BoxMarginAt BoxTrial.VBox14240.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14240.whole_ok BoxTrial.VBox14240.node_checks (by decide +kernel)
theorem marginK_14240 : BoxMarginAt BoxTrial.VBox14240.target (floorOfK 4000 14240 BoxTrial.VBox14240.target) :=
  boxMarginAt_mono marginAt_14240 (by decide +kernel)
open private BoxTrial.VBox14241.whole_ok BoxTrial.VBox14241.node_checks BoxTrial.VBox14241.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14241
/-- archive line 14241: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14241 : BoxMarginAt BoxTrial.VBox14241.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14241.whole_ok BoxTrial.VBox14241.node_checks (by decide +kernel)
theorem marginK_14241 : BoxMarginAt BoxTrial.VBox14241.target (floorOfK 4000 14241 BoxTrial.VBox14241.target) :=
  boxMarginAt_mono marginAt_14241 (by decide +kernel)
open private BoxTrial.VBox14245.whole_ok BoxTrial.VBox14245.node_checks BoxTrial.VBox14245.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14245
/-- archive line 14245: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14245 : BoxMarginAt BoxTrial.VBox14245.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14245.whole_ok BoxTrial.VBox14245.node_checks (by decide +kernel)
theorem marginK_14245 : BoxMarginAt BoxTrial.VBox14245.target (floorOfK 4000 14245 BoxTrial.VBox14245.target) :=
  boxMarginAt_mono marginAt_14245 (by decide +kernel)
open private BoxTrial.VBox14246.whole_ok BoxTrial.VBox14246.node_checks BoxTrial.VBox14246.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14246
/-- archive line 14246: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14246 : BoxMarginAt BoxTrial.VBox14246.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14246.whole_ok BoxTrial.VBox14246.node_checks (by decide +kernel)
theorem marginK_14246 : BoxMarginAt BoxTrial.VBox14246.target (floorOfK 4000 14246 BoxTrial.VBox14246.target) :=
  boxMarginAt_mono marginAt_14246 (by decide +kernel)
open private BoxTrial.VBox14248.whole_ok BoxTrial.VBox14248.node_checks BoxTrial.VBox14248.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14248
/-- archive line 14248: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14248 : BoxMarginAt BoxTrial.VBox14248.target (43/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14248.whole_ok BoxTrial.VBox14248.node_checks (by decide +kernel)
theorem marginK_14248 : BoxMarginAt BoxTrial.VBox14248.target (floorOfK 4000 14248 BoxTrial.VBox14248.target) :=
  boxMarginAt_mono marginAt_14248 (by decide +kernel)
open private BoxTrial.VBox14249.whole_ok BoxTrial.VBox14249.node_checks BoxTrial.VBox14249.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14249
/-- archive line 14249: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14249 : BoxMarginAt BoxTrial.VBox14249.target (97/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14249.whole_ok BoxTrial.VBox14249.node_checks (by decide +kernel)
theorem marginK_14249 : BoxMarginAt BoxTrial.VBox14249.target (floorOfK 4000 14249 BoxTrial.VBox14249.target) :=
  boxMarginAt_mono marginAt_14249 (by decide +kernel)
open private BoxTrial.VBox14252.whole_ok BoxTrial.VBox14252.node_checks BoxTrial.VBox14252.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14252
/-- archive line 14252: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14252 : BoxMarginAt BoxTrial.VBox14252.target (1/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14252.whole_ok BoxTrial.VBox14252.node_checks (by decide +kernel)
theorem marginK_14252 : BoxMarginAt BoxTrial.VBox14252.target (floorOfK 4000 14252 BoxTrial.VBox14252.target) :=
  boxMarginAt_mono marginAt_14252 (by decide +kernel)
open private BoxTrial.VBox14253.whole_ok BoxTrial.VBox14253.node_checks BoxTrial.VBox14253.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14253
/-- archive line 14253: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14253 : BoxMarginAt BoxTrial.VBox14253.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14253.whole_ok BoxTrial.VBox14253.node_checks (by decide +kernel)
theorem marginK_14253 : BoxMarginAt BoxTrial.VBox14253.target (floorOfK 4000 14253 BoxTrial.VBox14253.target) :=
  boxMarginAt_mono marginAt_14253 (by decide +kernel)
open private BoxTrial.VBox14255.whole_ok BoxTrial.VBox14255.node_checks BoxTrial.VBox14255.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14255
/-- archive line 14255: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14255 : BoxMarginAt BoxTrial.VBox14255.target (21/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14255.whole_ok BoxTrial.VBox14255.node_checks (by decide +kernel)
theorem marginK_14255 : BoxMarginAt BoxTrial.VBox14255.target (floorOfK 4000 14255 BoxTrial.VBox14255.target) :=
  boxMarginAt_mono marginAt_14255 (by decide +kernel)
open private BoxTrial.VBox14256.whole_ok BoxTrial.VBox14256.node_checks BoxTrial.VBox14256.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14256
/-- archive line 14256: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14256 : BoxMarginAt BoxTrial.VBox14256.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14256.whole_ok BoxTrial.VBox14256.node_checks (by decide +kernel)
theorem marginK_14256 : BoxMarginAt BoxTrial.VBox14256.target (floorOfK 4000 14256 BoxTrial.VBox14256.target) :=
  boxMarginAt_mono marginAt_14256 (by decide +kernel)
open private BoxTrial.VBox14264.whole_ok BoxTrial.VBox14264.node_checks BoxTrial.VBox14264.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14264
/-- archive line 14264: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14264 : BoxMarginAt BoxTrial.VBox14264.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14264.whole_ok BoxTrial.VBox14264.node_checks (by decide +kernel)
theorem marginK_14264 : BoxMarginAt BoxTrial.VBox14264.target (floorOfK 4000 14264 BoxTrial.VBox14264.target) :=
  boxMarginAt_mono marginAt_14264 (by decide +kernel)
open private BoxTrial.VBox14265.whole_ok BoxTrial.VBox14265.node_checks BoxTrial.VBox14265.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14265
/-- archive line 14265: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14265 : BoxMarginAt BoxTrial.VBox14265.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14265.whole_ok BoxTrial.VBox14265.node_checks (by decide +kernel)
theorem marginK_14265 : BoxMarginAt BoxTrial.VBox14265.target (floorOfK 4000 14265 BoxTrial.VBox14265.target) :=
  boxMarginAt_mono marginAt_14265 (by decide +kernel)
open private BoxTrial.VBox14267.whole_ok BoxTrial.VBox14267.node_checks BoxTrial.VBox14267.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14267
/-- archive line 14267: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14267 : BoxMarginAt BoxTrial.VBox14267.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14267.whole_ok BoxTrial.VBox14267.node_checks (by decide +kernel)
theorem marginK_14267 : BoxMarginAt BoxTrial.VBox14267.target (floorOfK 4000 14267 BoxTrial.VBox14267.target) :=
  boxMarginAt_mono marginAt_14267 (by decide +kernel)
open private BoxTrial.VBox14268.whole_ok BoxTrial.VBox14268.node_checks BoxTrial.VBox14268.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14268
/-- archive line 14268: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14268 : BoxMarginAt BoxTrial.VBox14268.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14268.whole_ok BoxTrial.VBox14268.node_checks (by decide +kernel)
theorem marginK_14268 : BoxMarginAt BoxTrial.VBox14268.target (floorOfK 4000 14268 BoxTrial.VBox14268.target) :=
  boxMarginAt_mono marginAt_14268 (by decide +kernel)
open private BoxTrial.VBox14271.whole_ok BoxTrial.VBox14271.node_checks BoxTrial.VBox14271.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14271
/-- archive line 14271: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14271 : BoxMarginAt BoxTrial.VBox14271.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14271.whole_ok BoxTrial.VBox14271.node_checks (by decide +kernel)
theorem marginK_14271 : BoxMarginAt BoxTrial.VBox14271.target (floorOfK 4000 14271 BoxTrial.VBox14271.target) :=
  boxMarginAt_mono marginAt_14271 (by decide +kernel)
open private BoxTrial.VBox14272.whole_ok BoxTrial.VBox14272.node_checks BoxTrial.VBox14272.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14272
/-- archive line 14272: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14272 : BoxMarginAt BoxTrial.VBox14272.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14272.whole_ok BoxTrial.VBox14272.node_checks (by decide +kernel)
theorem marginK_14272 : BoxMarginAt BoxTrial.VBox14272.target (floorOfK 4000 14272 BoxTrial.VBox14272.target) :=
  boxMarginAt_mono marginAt_14272 (by decide +kernel)
open private BoxTrial.VBox14275.whole_ok BoxTrial.VBox14275.node_checks BoxTrial.VBox14275.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14275
/-- archive line 14275: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14275 : BoxMarginAt BoxTrial.VBox14275.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14275.whole_ok BoxTrial.VBox14275.node_checks (by decide +kernel)
theorem marginK_14275 : BoxMarginAt BoxTrial.VBox14275.target (floorOfK 4000 14275 BoxTrial.VBox14275.target) :=
  boxMarginAt_mono marginAt_14275 (by decide +kernel)
open private BoxTrial.VBox14276.whole_ok BoxTrial.VBox14276.node_checks BoxTrial.VBox14276.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14276
/-- archive line 14276: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14276 : BoxMarginAt BoxTrial.VBox14276.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14276.whole_ok BoxTrial.VBox14276.node_checks (by decide +kernel)
theorem marginK_14276 : BoxMarginAt BoxTrial.VBox14276.target (floorOfK 4000 14276 BoxTrial.VBox14276.target) :=
  boxMarginAt_mono marginAt_14276 (by decide +kernel)
end BoxTrial.VAt_c094
