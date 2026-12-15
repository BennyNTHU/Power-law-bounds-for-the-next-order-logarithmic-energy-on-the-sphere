import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4281
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4282
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4284
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4285
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4289
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4290
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4292
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4293
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4296
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4297
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4299
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4300
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4305
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4306
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4308
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4309
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4312
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4313
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4315
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4316
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4321
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4322
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4324
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4325
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4328
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4329
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4331
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4332
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4336
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4337
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4339
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4340
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4343
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4344
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4346
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4347
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4353
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4355
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4356
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4358
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4360
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4361
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4365
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4366
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4368
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4369
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4372
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4373
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4375
import PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4376
namespace BoxTrial.VAt_c030
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox4281.whole_ok BoxTrial.VBox4281.node_checks BoxTrial.VBox4281.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4281
/-- archive line 4281: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4281 : BoxMarginAt BoxTrial.VBox4281.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4281.whole_ok BoxTrial.VBox4281.node_checks (by decide +kernel)
theorem marginK_4281 : BoxMarginAt BoxTrial.VBox4281.target (floorOfK 4000 4281 BoxTrial.VBox4281.target) :=
  boxMarginAt_mono marginAt_4281 (by decide +kernel)
open private BoxTrial.VBox4282.whole_ok BoxTrial.VBox4282.node_checks BoxTrial.VBox4282.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4282
/-- archive line 4282: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4282 : BoxMarginAt BoxTrial.VBox4282.target (7/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4282.whole_ok BoxTrial.VBox4282.node_checks (by decide +kernel)
theorem marginK_4282 : BoxMarginAt BoxTrial.VBox4282.target (floorOfK 4000 4282 BoxTrial.VBox4282.target) :=
  boxMarginAt_mono marginAt_4282 (by decide +kernel)
open private BoxTrial.VBox4284.whole_ok BoxTrial.VBox4284.node_checks BoxTrial.VBox4284.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4284
/-- archive line 4284: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4284 : BoxMarginAt BoxTrial.VBox4284.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4284.whole_ok BoxTrial.VBox4284.node_checks (by decide +kernel)
theorem marginK_4284 : BoxMarginAt BoxTrial.VBox4284.target (floorOfK 4000 4284 BoxTrial.VBox4284.target) :=
  boxMarginAt_mono marginAt_4284 (by decide +kernel)
open private BoxTrial.VBox4285.whole_ok BoxTrial.VBox4285.node_checks BoxTrial.VBox4285.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4285
/-- archive line 4285: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4285 : BoxMarginAt BoxTrial.VBox4285.target (2/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4285.whole_ok BoxTrial.VBox4285.node_checks (by decide +kernel)
theorem marginK_4285 : BoxMarginAt BoxTrial.VBox4285.target (floorOfK 4000 4285 BoxTrial.VBox4285.target) :=
  boxMarginAt_mono marginAt_4285 (by decide +kernel)
open private BoxTrial.VBox4289.whole_ok BoxTrial.VBox4289.node_checks BoxTrial.VBox4289.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4289
/-- archive line 4289: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4289 : BoxMarginAt BoxTrial.VBox4289.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4289.whole_ok BoxTrial.VBox4289.node_checks (by decide +kernel)
theorem marginK_4289 : BoxMarginAt BoxTrial.VBox4289.target (floorOfK 4000 4289 BoxTrial.VBox4289.target) :=
  boxMarginAt_mono marginAt_4289 (by decide +kernel)
open private BoxTrial.VBox4290.whole_ok BoxTrial.VBox4290.node_checks BoxTrial.VBox4290.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4290
/-- archive line 4290: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4290 : BoxMarginAt BoxTrial.VBox4290.target (61/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4290.whole_ok BoxTrial.VBox4290.node_checks (by decide +kernel)
theorem marginK_4290 : BoxMarginAt BoxTrial.VBox4290.target (floorOfK 4000 4290 BoxTrial.VBox4290.target) :=
  boxMarginAt_mono marginAt_4290 (by decide +kernel)
open private BoxTrial.VBox4292.whole_ok BoxTrial.VBox4292.node_checks BoxTrial.VBox4292.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4292
/-- archive line 4292: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4292 : BoxMarginAt BoxTrial.VBox4292.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4292.whole_ok BoxTrial.VBox4292.node_checks (by decide +kernel)
theorem marginK_4292 : BoxMarginAt BoxTrial.VBox4292.target (floorOfK 4000 4292 BoxTrial.VBox4292.target) :=
  boxMarginAt_mono marginAt_4292 (by decide +kernel)
open private BoxTrial.VBox4293.whole_ok BoxTrial.VBox4293.node_checks BoxTrial.VBox4293.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4293
/-- archive line 4293: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4293 : BoxMarginAt BoxTrial.VBox4293.target (1/200 : ℚ) :=
  valueMarginAt BoxTrial.VBox4293.whole_ok BoxTrial.VBox4293.node_checks (by decide +kernel)
theorem marginK_4293 : BoxMarginAt BoxTrial.VBox4293.target (floorOfK 4000 4293 BoxTrial.VBox4293.target) :=
  boxMarginAt_mono marginAt_4293 (by decide +kernel)
open private BoxTrial.VBox4296.whole_ok BoxTrial.VBox4296.node_checks BoxTrial.VBox4296.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4296
/-- archive line 4296: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4296 : BoxMarginAt BoxTrial.VBox4296.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4296.whole_ok BoxTrial.VBox4296.node_checks (by decide +kernel)
theorem marginK_4296 : BoxMarginAt BoxTrial.VBox4296.target (floorOfK 4000 4296 BoxTrial.VBox4296.target) :=
  boxMarginAt_mono marginAt_4296 (by decide +kernel)
open private BoxTrial.VBox4297.whole_ok BoxTrial.VBox4297.node_checks BoxTrial.VBox4297.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4297
/-- archive line 4297: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4297 : BoxMarginAt BoxTrial.VBox4297.target (13/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4297.whole_ok BoxTrial.VBox4297.node_checks (by decide +kernel)
theorem marginK_4297 : BoxMarginAt BoxTrial.VBox4297.target (floorOfK 4000 4297 BoxTrial.VBox4297.target) :=
  boxMarginAt_mono marginAt_4297 (by decide +kernel)
open private BoxTrial.VBox4299.whole_ok BoxTrial.VBox4299.node_checks BoxTrial.VBox4299.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4299
/-- archive line 4299: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4299 : BoxMarginAt BoxTrial.VBox4299.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4299.whole_ok BoxTrial.VBox4299.node_checks (by decide +kernel)
theorem marginK_4299 : BoxMarginAt BoxTrial.VBox4299.target (floorOfK 4000 4299 BoxTrial.VBox4299.target) :=
  boxMarginAt_mono marginAt_4299 (by decide +kernel)
open private BoxTrial.VBox4300.whole_ok BoxTrial.VBox4300.node_checks BoxTrial.VBox4300.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4300
/-- archive line 4300: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4300 : BoxMarginAt BoxTrial.VBox4300.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4300.whole_ok BoxTrial.VBox4300.node_checks (by decide +kernel)
theorem marginK_4300 : BoxMarginAt BoxTrial.VBox4300.target (floorOfK 4000 4300 BoxTrial.VBox4300.target) :=
  boxMarginAt_mono marginAt_4300 (by decide +kernel)
open private BoxTrial.VBox4305.whole_ok BoxTrial.VBox4305.node_checks BoxTrial.VBox4305.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4305
/-- archive line 4305: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4305 : BoxMarginAt BoxTrial.VBox4305.target (47/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4305.whole_ok BoxTrial.VBox4305.node_checks (by decide +kernel)
theorem marginK_4305 : BoxMarginAt BoxTrial.VBox4305.target (floorOfK 4000 4305 BoxTrial.VBox4305.target) :=
  boxMarginAt_mono marginAt_4305 (by decide +kernel)
open private BoxTrial.VBox4306.whole_ok BoxTrial.VBox4306.node_checks BoxTrial.VBox4306.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4306
/-- archive line 4306: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4306 : BoxMarginAt BoxTrial.VBox4306.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4306.whole_ok BoxTrial.VBox4306.node_checks (by decide +kernel)
theorem marginK_4306 : BoxMarginAt BoxTrial.VBox4306.target (floorOfK 4000 4306 BoxTrial.VBox4306.target) :=
  boxMarginAt_mono marginAt_4306 (by decide +kernel)
open private BoxTrial.VBox4308.whole_ok BoxTrial.VBox4308.node_checks BoxTrial.VBox4308.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4308
/-- archive line 4308: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4308 : BoxMarginAt BoxTrial.VBox4308.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4308.whole_ok BoxTrial.VBox4308.node_checks (by decide +kernel)
theorem marginK_4308 : BoxMarginAt BoxTrial.VBox4308.target (floorOfK 4000 4308 BoxTrial.VBox4308.target) :=
  boxMarginAt_mono marginAt_4308 (by decide +kernel)
open private BoxTrial.VBox4309.whole_ok BoxTrial.VBox4309.node_checks BoxTrial.VBox4309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4309
/-- archive line 4309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4309 : BoxMarginAt BoxTrial.VBox4309.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4309.whole_ok BoxTrial.VBox4309.node_checks (by decide +kernel)
theorem marginK_4309 : BoxMarginAt BoxTrial.VBox4309.target (floorOfK 4000 4309 BoxTrial.VBox4309.target) :=
  boxMarginAt_mono marginAt_4309 (by decide +kernel)
open private BoxTrial.VBox4312.whole_ok BoxTrial.VBox4312.node_checks BoxTrial.VBox4312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4312
/-- archive line 4312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4312 : BoxMarginAt BoxTrial.VBox4312.target (53/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4312.whole_ok BoxTrial.VBox4312.node_checks (by decide +kernel)
theorem marginK_4312 : BoxMarginAt BoxTrial.VBox4312.target (floorOfK 4000 4312 BoxTrial.VBox4312.target) :=
  boxMarginAt_mono marginAt_4312 (by decide +kernel)
open private BoxTrial.VBox4313.whole_ok BoxTrial.VBox4313.node_checks BoxTrial.VBox4313.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4313
/-- archive line 4313: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4313 : BoxMarginAt BoxTrial.VBox4313.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4313.whole_ok BoxTrial.VBox4313.node_checks (by decide +kernel)
theorem marginK_4313 : BoxMarginAt BoxTrial.VBox4313.target (floorOfK 4000 4313 BoxTrial.VBox4313.target) :=
  boxMarginAt_mono marginAt_4313 (by decide +kernel)
open private BoxTrial.VBox4315.whole_ok BoxTrial.VBox4315.node_checks BoxTrial.VBox4315.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4315
/-- archive line 4315: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4315 : BoxMarginAt BoxTrial.VBox4315.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4315.whole_ok BoxTrial.VBox4315.node_checks (by decide +kernel)
theorem marginK_4315 : BoxMarginAt BoxTrial.VBox4315.target (floorOfK 4000 4315 BoxTrial.VBox4315.target) :=
  boxMarginAt_mono marginAt_4315 (by decide +kernel)
open private BoxTrial.VBox4316.whole_ok BoxTrial.VBox4316.node_checks BoxTrial.VBox4316.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4316
/-- archive line 4316: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4316 : BoxMarginAt BoxTrial.VBox4316.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4316.whole_ok BoxTrial.VBox4316.node_checks (by decide +kernel)
theorem marginK_4316 : BoxMarginAt BoxTrial.VBox4316.target (floorOfK 4000 4316 BoxTrial.VBox4316.target) :=
  boxMarginAt_mono marginAt_4316 (by decide +kernel)
open private BoxTrial.VBox4321.whole_ok BoxTrial.VBox4321.node_checks BoxTrial.VBox4321.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4321
/-- archive line 4321: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4321 : BoxMarginAt BoxTrial.VBox4321.target (33/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4321.whole_ok BoxTrial.VBox4321.node_checks (by decide +kernel)
theorem marginK_4321 : BoxMarginAt BoxTrial.VBox4321.target (floorOfK 4000 4321 BoxTrial.VBox4321.target) :=
  boxMarginAt_mono marginAt_4321 (by decide +kernel)
open private BoxTrial.VBox4322.whole_ok BoxTrial.VBox4322.node_checks BoxTrial.VBox4322.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4322
/-- archive line 4322: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4322 : BoxMarginAt BoxTrial.VBox4322.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4322.whole_ok BoxTrial.VBox4322.node_checks (by decide +kernel)
theorem marginK_4322 : BoxMarginAt BoxTrial.VBox4322.target (floorOfK 4000 4322 BoxTrial.VBox4322.target) :=
  boxMarginAt_mono marginAt_4322 (by decide +kernel)
open private BoxTrial.VBox4324.whole_ok BoxTrial.VBox4324.node_checks BoxTrial.VBox4324.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4324
/-- archive line 4324: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4324 : BoxMarginAt BoxTrial.VBox4324.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4324.whole_ok BoxTrial.VBox4324.node_checks (by decide +kernel)
theorem marginK_4324 : BoxMarginAt BoxTrial.VBox4324.target (floorOfK 4000 4324 BoxTrial.VBox4324.target) :=
  boxMarginAt_mono marginAt_4324 (by decide +kernel)
open private BoxTrial.VBox4325.whole_ok BoxTrial.VBox4325.node_checks BoxTrial.VBox4325.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4325
/-- archive line 4325: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4325 : BoxMarginAt BoxTrial.VBox4325.target (27/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4325.whole_ok BoxTrial.VBox4325.node_checks (by decide +kernel)
theorem marginK_4325 : BoxMarginAt BoxTrial.VBox4325.target (floorOfK 4000 4325 BoxTrial.VBox4325.target) :=
  boxMarginAt_mono marginAt_4325 (by decide +kernel)
open private BoxTrial.VBox4328.whole_ok BoxTrial.VBox4328.node_checks BoxTrial.VBox4328.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4328
/-- archive line 4328: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4328 : BoxMarginAt BoxTrial.VBox4328.target (29/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4328.whole_ok BoxTrial.VBox4328.node_checks (by decide +kernel)
theorem marginK_4328 : BoxMarginAt BoxTrial.VBox4328.target (floorOfK 4000 4328 BoxTrial.VBox4328.target) :=
  boxMarginAt_mono marginAt_4328 (by decide +kernel)
open private BoxTrial.VBox4329.whole_ok BoxTrial.VBox4329.node_checks BoxTrial.VBox4329.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4329
/-- archive line 4329: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4329 : BoxMarginAt BoxTrial.VBox4329.target (21/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4329.whole_ok BoxTrial.VBox4329.node_checks (by decide +kernel)
theorem marginK_4329 : BoxMarginAt BoxTrial.VBox4329.target (floorOfK 4000 4329 BoxTrial.VBox4329.target) :=
  boxMarginAt_mono marginAt_4329 (by decide +kernel)
open private BoxTrial.VBox4331.whole_ok BoxTrial.VBox4331.node_checks BoxTrial.VBox4331.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4331
/-- archive line 4331: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4331 : BoxMarginAt BoxTrial.VBox4331.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4331.whole_ok BoxTrial.VBox4331.node_checks (by decide +kernel)
theorem marginK_4331 : BoxMarginAt BoxTrial.VBox4331.target (floorOfK 4000 4331 BoxTrial.VBox4331.target) :=
  boxMarginAt_mono marginAt_4331 (by decide +kernel)
open private BoxTrial.VBox4332.whole_ok BoxTrial.VBox4332.node_checks BoxTrial.VBox4332.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4332
/-- archive line 4332: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4332 : BoxMarginAt BoxTrial.VBox4332.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4332.whole_ok BoxTrial.VBox4332.node_checks (by decide +kernel)
theorem marginK_4332 : BoxMarginAt BoxTrial.VBox4332.target (floorOfK 4000 4332 BoxTrial.VBox4332.target) :=
  boxMarginAt_mono marginAt_4332 (by decide +kernel)
open private BoxTrial.VBox4336.whole_ok BoxTrial.VBox4336.node_checks BoxTrial.VBox4336.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4336
/-- archive line 4336: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4336 : BoxMarginAt BoxTrial.VBox4336.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox4336.whole_ok BoxTrial.VBox4336.node_checks (by decide +kernel)
theorem marginK_4336 : BoxMarginAt BoxTrial.VBox4336.target (floorOfK 4000 4336 BoxTrial.VBox4336.target) :=
  boxMarginAt_mono marginAt_4336 (by decide +kernel)
open private BoxTrial.VBox4337.whole_ok BoxTrial.VBox4337.node_checks BoxTrial.VBox4337.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4337
/-- archive line 4337: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4337 : BoxMarginAt BoxTrial.VBox4337.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4337.whole_ok BoxTrial.VBox4337.node_checks (by decide +kernel)
theorem marginK_4337 : BoxMarginAt BoxTrial.VBox4337.target (floorOfK 4000 4337 BoxTrial.VBox4337.target) :=
  boxMarginAt_mono marginAt_4337 (by decide +kernel)
open private BoxTrial.VBox4339.whole_ok BoxTrial.VBox4339.node_checks BoxTrial.VBox4339.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4339
/-- archive line 4339: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4339 : BoxMarginAt BoxTrial.VBox4339.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4339.whole_ok BoxTrial.VBox4339.node_checks (by decide +kernel)
theorem marginK_4339 : BoxMarginAt BoxTrial.VBox4339.target (floorOfK 4000 4339 BoxTrial.VBox4339.target) :=
  boxMarginAt_mono marginAt_4339 (by decide +kernel)
open private BoxTrial.VBox4340.whole_ok BoxTrial.VBox4340.node_checks BoxTrial.VBox4340.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4340
/-- archive line 4340: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4340 : BoxMarginAt BoxTrial.VBox4340.target (9/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4340.whole_ok BoxTrial.VBox4340.node_checks (by decide +kernel)
theorem marginK_4340 : BoxMarginAt BoxTrial.VBox4340.target (floorOfK 4000 4340 BoxTrial.VBox4340.target) :=
  boxMarginAt_mono marginAt_4340 (by decide +kernel)
open private BoxTrial.VBox4343.whole_ok BoxTrial.VBox4343.node_checks BoxTrial.VBox4343.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4343
/-- archive line 4343: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4343 : BoxMarginAt BoxTrial.VBox4343.target (17/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4343.whole_ok BoxTrial.VBox4343.node_checks (by decide +kernel)
theorem marginK_4343 : BoxMarginAt BoxTrial.VBox4343.target (floorOfK 4000 4343 BoxTrial.VBox4343.target) :=
  boxMarginAt_mono marginAt_4343 (by decide +kernel)
open private BoxTrial.VBox4344.whole_ok BoxTrial.VBox4344.node_checks BoxTrial.VBox4344.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4344
/-- archive line 4344: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4344 : BoxMarginAt BoxTrial.VBox4344.target (37/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4344.whole_ok BoxTrial.VBox4344.node_checks (by decide +kernel)
theorem marginK_4344 : BoxMarginAt BoxTrial.VBox4344.target (floorOfK 4000 4344 BoxTrial.VBox4344.target) :=
  boxMarginAt_mono marginAt_4344 (by decide +kernel)
open private BoxTrial.VBox4346.whole_ok BoxTrial.VBox4346.node_checks BoxTrial.VBox4346.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4346
/-- archive line 4346: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4346 : BoxMarginAt BoxTrial.VBox4346.target (13/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4346.whole_ok BoxTrial.VBox4346.node_checks (by decide +kernel)
theorem marginK_4346 : BoxMarginAt BoxTrial.VBox4346.target (floorOfK 4000 4346 BoxTrial.VBox4346.target) :=
  boxMarginAt_mono marginAt_4346 (by decide +kernel)
open private BoxTrial.VBox4347.whole_ok BoxTrial.VBox4347.node_checks BoxTrial.VBox4347.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4347
/-- archive line 4347: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4347 : BoxMarginAt BoxTrial.VBox4347.target (3/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4347.whole_ok BoxTrial.VBox4347.node_checks (by decide +kernel)
theorem marginK_4347 : BoxMarginAt BoxTrial.VBox4347.target (floorOfK 4000 4347 BoxTrial.VBox4347.target) :=
  boxMarginAt_mono marginAt_4347 (by decide +kernel)
open private BoxTrial.VBox4353.whole_ok BoxTrial.VBox4353.node_checks BoxTrial.VBox4353.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4353
/-- archive line 4353: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4353 : BoxMarginAt BoxTrial.VBox4353.target (1/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox4353.whole_ok BoxTrial.VBox4353.node_checks (by decide +kernel)
theorem marginK_4353 : BoxMarginAt BoxTrial.VBox4353.target (floorOfK 4000 4353 BoxTrial.VBox4353.target) :=
  boxMarginAt_mono marginAt_4353 (by decide +kernel)
open private BoxTrial.VBox4355.whole_ok BoxTrial.VBox4355.node_checks BoxTrial.VBox4355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4355
/-- archive line 4355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4355 : BoxMarginAt BoxTrial.VBox4355.target (39/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4355.whole_ok BoxTrial.VBox4355.node_checks (by decide +kernel)
theorem marginK_4355 : BoxMarginAt BoxTrial.VBox4355.target (floorOfK 4000 4355 BoxTrial.VBox4355.target) :=
  boxMarginAt_mono marginAt_4355 (by decide +kernel)
open private BoxTrial.VBox4356.whole_ok BoxTrial.VBox4356.node_checks BoxTrial.VBox4356.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4356
/-- archive line 4356: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4356 : BoxMarginAt BoxTrial.VBox4356.target (83/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4356.whole_ok BoxTrial.VBox4356.node_checks (by decide +kernel)
theorem marginK_4356 : BoxMarginAt BoxTrial.VBox4356.target (floorOfK 4000 4356 BoxTrial.VBox4356.target) :=
  boxMarginAt_mono marginAt_4356 (by decide +kernel)
open private BoxTrial.VBox4358.whole_ok BoxTrial.VBox4358.node_checks BoxTrial.VBox4358.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4358
/-- archive line 4358: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4358 : BoxMarginAt BoxTrial.VBox4358.target (17/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox4358.whole_ok BoxTrial.VBox4358.node_checks (by decide +kernel)
theorem marginK_4358 : BoxMarginAt BoxTrial.VBox4358.target (floorOfK 4000 4358 BoxTrial.VBox4358.target) :=
  boxMarginAt_mono marginAt_4358 (by decide +kernel)
open private BoxTrial.VBox4360.whole_ok BoxTrial.VBox4360.node_checks BoxTrial.VBox4360.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4360
/-- archive line 4360: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4360 : BoxMarginAt BoxTrial.VBox4360.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4360.whole_ok BoxTrial.VBox4360.node_checks (by decide +kernel)
theorem marginK_4360 : BoxMarginAt BoxTrial.VBox4360.target (floorOfK 4000 4360 BoxTrial.VBox4360.target) :=
  boxMarginAt_mono marginAt_4360 (by decide +kernel)
open private BoxTrial.VBox4361.whole_ok BoxTrial.VBox4361.node_checks BoxTrial.VBox4361.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4361
/-- archive line 4361: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4361 : BoxMarginAt BoxTrial.VBox4361.target (71/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4361.whole_ok BoxTrial.VBox4361.node_checks (by decide +kernel)
theorem marginK_4361 : BoxMarginAt BoxTrial.VBox4361.target (floorOfK 4000 4361 BoxTrial.VBox4361.target) :=
  boxMarginAt_mono marginAt_4361 (by decide +kernel)
open private BoxTrial.VBox4365.whole_ok BoxTrial.VBox4365.node_checks BoxTrial.VBox4365.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4365
/-- archive line 4365: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4365 : BoxMarginAt BoxTrial.VBox4365.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4365.whole_ok BoxTrial.VBox4365.node_checks (by decide +kernel)
theorem marginK_4365 : BoxMarginAt BoxTrial.VBox4365.target (floorOfK 4000 4365 BoxTrial.VBox4365.target) :=
  boxMarginAt_mono marginAt_4365 (by decide +kernel)
open private BoxTrial.VBox4366.whole_ok BoxTrial.VBox4366.node_checks BoxTrial.VBox4366.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4366
/-- archive line 4366: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4366 : BoxMarginAt BoxTrial.VBox4366.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4366.whole_ok BoxTrial.VBox4366.node_checks (by decide +kernel)
theorem marginK_4366 : BoxMarginAt BoxTrial.VBox4366.target (floorOfK 4000 4366 BoxTrial.VBox4366.target) :=
  boxMarginAt_mono marginAt_4366 (by decide +kernel)
open private BoxTrial.VBox4368.whole_ok BoxTrial.VBox4368.node_checks BoxTrial.VBox4368.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4368
/-- archive line 4368: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4368 : BoxMarginAt BoxTrial.VBox4368.target (73/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4368.whole_ok BoxTrial.VBox4368.node_checks (by decide +kernel)
theorem marginK_4368 : BoxMarginAt BoxTrial.VBox4368.target (floorOfK 4000 4368 BoxTrial.VBox4368.target) :=
  boxMarginAt_mono marginAt_4368 (by decide +kernel)
open private BoxTrial.VBox4369.whole_ok BoxTrial.VBox4369.node_checks BoxTrial.VBox4369.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4369
/-- archive line 4369: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4369 : BoxMarginAt BoxTrial.VBox4369.target (4/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox4369.whole_ok BoxTrial.VBox4369.node_checks (by decide +kernel)
theorem marginK_4369 : BoxMarginAt BoxTrial.VBox4369.target (floorOfK 4000 4369 BoxTrial.VBox4369.target) :=
  boxMarginAt_mono marginAt_4369 (by decide +kernel)
open private BoxTrial.VBox4372.whole_ok BoxTrial.VBox4372.node_checks BoxTrial.VBox4372.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4372
/-- archive line 4372: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4372 : BoxMarginAt BoxTrial.VBox4372.target (57/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4372.whole_ok BoxTrial.VBox4372.node_checks (by decide +kernel)
theorem marginK_4372 : BoxMarginAt BoxTrial.VBox4372.target (floorOfK 4000 4372 BoxTrial.VBox4372.target) :=
  boxMarginAt_mono marginAt_4372 (by decide +kernel)
open private BoxTrial.VBox4373.whole_ok BoxTrial.VBox4373.node_checks BoxTrial.VBox4373.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4373
/-- archive line 4373: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4373 : BoxMarginAt BoxTrial.VBox4373.target (49/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4373.whole_ok BoxTrial.VBox4373.node_checks (by decide +kernel)
theorem marginK_4373 : BoxMarginAt BoxTrial.VBox4373.target (floorOfK 4000 4373 BoxTrial.VBox4373.target) :=
  boxMarginAt_mono marginAt_4373 (by decide +kernel)
open private BoxTrial.VBox4375.whole_ok BoxTrial.VBox4375.node_checks BoxTrial.VBox4375.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4375
/-- archive line 4375: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4375 : BoxMarginAt BoxTrial.VBox4375.target (63/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4375.whole_ok BoxTrial.VBox4375.node_checks (by decide +kernel)
theorem marginK_4375 : BoxMarginAt BoxTrial.VBox4375.target (floorOfK 4000 4375 BoxTrial.VBox4375.target) :=
  boxMarginAt_mono marginAt_4375 (by decide +kernel)
open private BoxTrial.VBox4376.whole_ok BoxTrial.VBox4376.node_checks BoxTrial.VBox4376.lower from PerBoxGainProof.Enclosures.ValueBoxes.R04.VBox4376
/-- archive line 4376: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_4376 : BoxMarginAt BoxTrial.VBox4376.target (27/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox4376.whole_ok BoxTrial.VBox4376.node_checks (by decide +kernel)
theorem marginK_4376 : BoxMarginAt BoxTrial.VBox4376.target (floorOfK 4000 4376 BoxTrial.VBox4376.target) :=
  boxMarginAt_mono marginAt_4376 (by decide +kernel)
end BoxTrial.VAt_c030
