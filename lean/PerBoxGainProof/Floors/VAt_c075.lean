import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10323
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10325
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10327
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10334
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10335
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10337
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10338
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10341
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10342
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10344
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10345
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10349
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10350
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10352
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10353
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10356
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10357
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10359
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10361
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10362
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10367
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10368
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10370
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10371
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10374
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10375
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10377
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10379
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10380
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10384
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10386
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10387
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10390
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10391
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10396
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10397
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10399
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10401
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10406
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10407
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10409
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10418
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10419
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10421
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10422
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10425
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10426
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10428
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10430
import PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10432
namespace BoxTrial.VAt_c075
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox10323.whole_ok BoxTrial.VBox10323.node_checks BoxTrial.VBox10323.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10323
/-- archive line 10323: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10323 : BoxMarginAt BoxTrial.VBox10323.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10323.whole_ok BoxTrial.VBox10323.node_checks (by decide +kernel)
theorem marginK_10323 : BoxMarginAt BoxTrial.VBox10323.target (floorOfK 4000 10323 BoxTrial.VBox10323.target) :=
  boxMarginAt_mono marginAt_10323 (by decide +kernel)
open private BoxTrial.VBox10325.whole_ok BoxTrial.VBox10325.node_checks BoxTrial.VBox10325.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10325
/-- archive line 10325: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10325 : BoxMarginAt BoxTrial.VBox10325.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10325.whole_ok BoxTrial.VBox10325.node_checks (by decide +kernel)
theorem marginK_10325 : BoxMarginAt BoxTrial.VBox10325.target (floorOfK 4000 10325 BoxTrial.VBox10325.target) :=
  boxMarginAt_mono marginAt_10325 (by decide +kernel)
open private BoxTrial.VBox10327.whole_ok BoxTrial.VBox10327.node_checks BoxTrial.VBox10327.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10327
/-- archive line 10327: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10327 : BoxMarginAt BoxTrial.VBox10327.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10327.whole_ok BoxTrial.VBox10327.node_checks (by decide +kernel)
theorem marginK_10327 : BoxMarginAt BoxTrial.VBox10327.target (floorOfK 4000 10327 BoxTrial.VBox10327.target) :=
  boxMarginAt_mono marginAt_10327 (by decide +kernel)
open private BoxTrial.VBox10334.whole_ok BoxTrial.VBox10334.node_checks BoxTrial.VBox10334.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10334
/-- archive line 10334: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10334 : BoxMarginAt BoxTrial.VBox10334.target (71/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10334.whole_ok BoxTrial.VBox10334.node_checks (by decide +kernel)
theorem marginK_10334 : BoxMarginAt BoxTrial.VBox10334.target (floorOfK 4000 10334 BoxTrial.VBox10334.target) :=
  boxMarginAt_mono marginAt_10334 (by decide +kernel)
open private BoxTrial.VBox10335.whole_ok BoxTrial.VBox10335.node_checks BoxTrial.VBox10335.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10335
/-- archive line 10335: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10335 : BoxMarginAt BoxTrial.VBox10335.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10335.whole_ok BoxTrial.VBox10335.node_checks (by decide +kernel)
theorem marginK_10335 : BoxMarginAt BoxTrial.VBox10335.target (floorOfK 4000 10335 BoxTrial.VBox10335.target) :=
  boxMarginAt_mono marginAt_10335 (by decide +kernel)
open private BoxTrial.VBox10337.whole_ok BoxTrial.VBox10337.node_checks BoxTrial.VBox10337.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10337
/-- archive line 10337: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10337 : BoxMarginAt BoxTrial.VBox10337.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10337.whole_ok BoxTrial.VBox10337.node_checks (by decide +kernel)
theorem marginK_10337 : BoxMarginAt BoxTrial.VBox10337.target (floorOfK 4000 10337 BoxTrial.VBox10337.target) :=
  boxMarginAt_mono marginAt_10337 (by decide +kernel)
open private BoxTrial.VBox10338.whole_ok BoxTrial.VBox10338.node_checks BoxTrial.VBox10338.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10338
/-- archive line 10338: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10338 : BoxMarginAt BoxTrial.VBox10338.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10338.whole_ok BoxTrial.VBox10338.node_checks (by decide +kernel)
theorem marginK_10338 : BoxMarginAt BoxTrial.VBox10338.target (floorOfK 4000 10338 BoxTrial.VBox10338.target) :=
  boxMarginAt_mono marginAt_10338 (by decide +kernel)
open private BoxTrial.VBox10341.whole_ok BoxTrial.VBox10341.node_checks BoxTrial.VBox10341.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10341
/-- archive line 10341: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10341 : BoxMarginAt BoxTrial.VBox10341.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10341.whole_ok BoxTrial.VBox10341.node_checks (by decide +kernel)
theorem marginK_10341 : BoxMarginAt BoxTrial.VBox10341.target (floorOfK 4000 10341 BoxTrial.VBox10341.target) :=
  boxMarginAt_mono marginAt_10341 (by decide +kernel)
open private BoxTrial.VBox10342.whole_ok BoxTrial.VBox10342.node_checks BoxTrial.VBox10342.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10342
/-- archive line 10342: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10342 : BoxMarginAt BoxTrial.VBox10342.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10342.whole_ok BoxTrial.VBox10342.node_checks (by decide +kernel)
theorem marginK_10342 : BoxMarginAt BoxTrial.VBox10342.target (floorOfK 4000 10342 BoxTrial.VBox10342.target) :=
  boxMarginAt_mono marginAt_10342 (by decide +kernel)
open private BoxTrial.VBox10344.whole_ok BoxTrial.VBox10344.node_checks BoxTrial.VBox10344.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10344
/-- archive line 10344: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10344 : BoxMarginAt BoxTrial.VBox10344.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10344.whole_ok BoxTrial.VBox10344.node_checks (by decide +kernel)
theorem marginK_10344 : BoxMarginAt BoxTrial.VBox10344.target (floorOfK 4000 10344 BoxTrial.VBox10344.target) :=
  boxMarginAt_mono marginAt_10344 (by decide +kernel)
open private BoxTrial.VBox10345.whole_ok BoxTrial.VBox10345.node_checks BoxTrial.VBox10345.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10345
/-- archive line 10345: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10345 : BoxMarginAt BoxTrial.VBox10345.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10345.whole_ok BoxTrial.VBox10345.node_checks (by decide +kernel)
theorem marginK_10345 : BoxMarginAt BoxTrial.VBox10345.target (floorOfK 4000 10345 BoxTrial.VBox10345.target) :=
  boxMarginAt_mono marginAt_10345 (by decide +kernel)
open private BoxTrial.VBox10349.whole_ok BoxTrial.VBox10349.node_checks BoxTrial.VBox10349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10349
/-- archive line 10349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10349 : BoxMarginAt BoxTrial.VBox10349.target (47/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10349.whole_ok BoxTrial.VBox10349.node_checks (by decide +kernel)
theorem marginK_10349 : BoxMarginAt BoxTrial.VBox10349.target (floorOfK 4000 10349 BoxTrial.VBox10349.target) :=
  boxMarginAt_mono marginAt_10349 (by decide +kernel)
open private BoxTrial.VBox10350.whole_ok BoxTrial.VBox10350.node_checks BoxTrial.VBox10350.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10350
/-- archive line 10350: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10350 : BoxMarginAt BoxTrial.VBox10350.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10350.whole_ok BoxTrial.VBox10350.node_checks (by decide +kernel)
theorem marginK_10350 : BoxMarginAt BoxTrial.VBox10350.target (floorOfK 4000 10350 BoxTrial.VBox10350.target) :=
  boxMarginAt_mono marginAt_10350 (by decide +kernel)
open private BoxTrial.VBox10352.whole_ok BoxTrial.VBox10352.node_checks BoxTrial.VBox10352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10352
/-- archive line 10352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10352 : BoxMarginAt BoxTrial.VBox10352.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10352.whole_ok BoxTrial.VBox10352.node_checks (by decide +kernel)
theorem marginK_10352 : BoxMarginAt BoxTrial.VBox10352.target (floorOfK 4000 10352 BoxTrial.VBox10352.target) :=
  boxMarginAt_mono marginAt_10352 (by decide +kernel)
open private BoxTrial.VBox10353.whole_ok BoxTrial.VBox10353.node_checks BoxTrial.VBox10353.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10353
/-- archive line 10353: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10353 : BoxMarginAt BoxTrial.VBox10353.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10353.whole_ok BoxTrial.VBox10353.node_checks (by decide +kernel)
theorem marginK_10353 : BoxMarginAt BoxTrial.VBox10353.target (floorOfK 4000 10353 BoxTrial.VBox10353.target) :=
  boxMarginAt_mono marginAt_10353 (by decide +kernel)
open private BoxTrial.VBox10356.whole_ok BoxTrial.VBox10356.node_checks BoxTrial.VBox10356.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10356
/-- archive line 10356: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10356 : BoxMarginAt BoxTrial.VBox10356.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10356.whole_ok BoxTrial.VBox10356.node_checks (by decide +kernel)
theorem marginK_10356 : BoxMarginAt BoxTrial.VBox10356.target (floorOfK 4000 10356 BoxTrial.VBox10356.target) :=
  boxMarginAt_mono marginAt_10356 (by decide +kernel)
open private BoxTrial.VBox10357.whole_ok BoxTrial.VBox10357.node_checks BoxTrial.VBox10357.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10357
/-- archive line 10357: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10357 : BoxMarginAt BoxTrial.VBox10357.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10357.whole_ok BoxTrial.VBox10357.node_checks (by decide +kernel)
theorem marginK_10357 : BoxMarginAt BoxTrial.VBox10357.target (floorOfK 4000 10357 BoxTrial.VBox10357.target) :=
  boxMarginAt_mono marginAt_10357 (by decide +kernel)
open private BoxTrial.VBox10359.whole_ok BoxTrial.VBox10359.node_checks BoxTrial.VBox10359.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10359
/-- archive line 10359: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10359 : BoxMarginAt BoxTrial.VBox10359.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10359.whole_ok BoxTrial.VBox10359.node_checks (by decide +kernel)
theorem marginK_10359 : BoxMarginAt BoxTrial.VBox10359.target (floorOfK 4000 10359 BoxTrial.VBox10359.target) :=
  boxMarginAt_mono marginAt_10359 (by decide +kernel)
open private BoxTrial.VBox10361.whole_ok BoxTrial.VBox10361.node_checks BoxTrial.VBox10361.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10361
/-- archive line 10361: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10361 : BoxMarginAt BoxTrial.VBox10361.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10361.whole_ok BoxTrial.VBox10361.node_checks (by decide +kernel)
theorem marginK_10361 : BoxMarginAt BoxTrial.VBox10361.target (floorOfK 4000 10361 BoxTrial.VBox10361.target) :=
  boxMarginAt_mono marginAt_10361 (by decide +kernel)
open private BoxTrial.VBox10362.whole_ok BoxTrial.VBox10362.node_checks BoxTrial.VBox10362.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10362
/-- archive line 10362: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10362 : BoxMarginAt BoxTrial.VBox10362.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10362.whole_ok BoxTrial.VBox10362.node_checks (by decide +kernel)
theorem marginK_10362 : BoxMarginAt BoxTrial.VBox10362.target (floorOfK 4000 10362 BoxTrial.VBox10362.target) :=
  boxMarginAt_mono marginAt_10362 (by decide +kernel)
open private BoxTrial.VBox10367.whole_ok BoxTrial.VBox10367.node_checks BoxTrial.VBox10367.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10367
/-- archive line 10367: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10367 : BoxMarginAt BoxTrial.VBox10367.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10367.whole_ok BoxTrial.VBox10367.node_checks (by decide +kernel)
theorem marginK_10367 : BoxMarginAt BoxTrial.VBox10367.target (floorOfK 4000 10367 BoxTrial.VBox10367.target) :=
  boxMarginAt_mono marginAt_10367 (by decide +kernel)
open private BoxTrial.VBox10368.whole_ok BoxTrial.VBox10368.node_checks BoxTrial.VBox10368.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10368
/-- archive line 10368: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10368 : BoxMarginAt BoxTrial.VBox10368.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10368.whole_ok BoxTrial.VBox10368.node_checks (by decide +kernel)
theorem marginK_10368 : BoxMarginAt BoxTrial.VBox10368.target (floorOfK 4000 10368 BoxTrial.VBox10368.target) :=
  boxMarginAt_mono marginAt_10368 (by decide +kernel)
open private BoxTrial.VBox10370.whole_ok BoxTrial.VBox10370.node_checks BoxTrial.VBox10370.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10370
/-- archive line 10370: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10370 : BoxMarginAt BoxTrial.VBox10370.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10370.whole_ok BoxTrial.VBox10370.node_checks (by decide +kernel)
theorem marginK_10370 : BoxMarginAt BoxTrial.VBox10370.target (floorOfK 4000 10370 BoxTrial.VBox10370.target) :=
  boxMarginAt_mono marginAt_10370 (by decide +kernel)
open private BoxTrial.VBox10371.whole_ok BoxTrial.VBox10371.node_checks BoxTrial.VBox10371.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10371
/-- archive line 10371: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10371 : BoxMarginAt BoxTrial.VBox10371.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10371.whole_ok BoxTrial.VBox10371.node_checks (by decide +kernel)
theorem marginK_10371 : BoxMarginAt BoxTrial.VBox10371.target (floorOfK 4000 10371 BoxTrial.VBox10371.target) :=
  boxMarginAt_mono marginAt_10371 (by decide +kernel)
open private BoxTrial.VBox10374.whole_ok BoxTrial.VBox10374.node_checks BoxTrial.VBox10374.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10374
/-- archive line 10374: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10374 : BoxMarginAt BoxTrial.VBox10374.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox10374.whole_ok BoxTrial.VBox10374.node_checks (by decide +kernel)
theorem marginK_10374 : BoxMarginAt BoxTrial.VBox10374.target (floorOfK 4000 10374 BoxTrial.VBox10374.target) :=
  boxMarginAt_mono marginAt_10374 (by decide +kernel)
open private BoxTrial.VBox10375.whole_ok BoxTrial.VBox10375.node_checks BoxTrial.VBox10375.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10375
/-- archive line 10375: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10375 : BoxMarginAt BoxTrial.VBox10375.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10375.whole_ok BoxTrial.VBox10375.node_checks (by decide +kernel)
theorem marginK_10375 : BoxMarginAt BoxTrial.VBox10375.target (floorOfK 4000 10375 BoxTrial.VBox10375.target) :=
  boxMarginAt_mono marginAt_10375 (by decide +kernel)
open private BoxTrial.VBox10377.whole_ok BoxTrial.VBox10377.node_checks BoxTrial.VBox10377.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10377
/-- archive line 10377: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10377 : BoxMarginAt BoxTrial.VBox10377.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10377.whole_ok BoxTrial.VBox10377.node_checks (by decide +kernel)
theorem marginK_10377 : BoxMarginAt BoxTrial.VBox10377.target (floorOfK 4000 10377 BoxTrial.VBox10377.target) :=
  boxMarginAt_mono marginAt_10377 (by decide +kernel)
open private BoxTrial.VBox10379.whole_ok BoxTrial.VBox10379.node_checks BoxTrial.VBox10379.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10379
/-- archive line 10379: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10379 : BoxMarginAt BoxTrial.VBox10379.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10379.whole_ok BoxTrial.VBox10379.node_checks (by decide +kernel)
theorem marginK_10379 : BoxMarginAt BoxTrial.VBox10379.target (floorOfK 4000 10379 BoxTrial.VBox10379.target) :=
  boxMarginAt_mono marginAt_10379 (by decide +kernel)
open private BoxTrial.VBox10380.whole_ok BoxTrial.VBox10380.node_checks BoxTrial.VBox10380.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10380
/-- archive line 10380: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10380 : BoxMarginAt BoxTrial.VBox10380.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10380.whole_ok BoxTrial.VBox10380.node_checks (by decide +kernel)
theorem marginK_10380 : BoxMarginAt BoxTrial.VBox10380.target (floorOfK 4000 10380 BoxTrial.VBox10380.target) :=
  boxMarginAt_mono marginAt_10380 (by decide +kernel)
open private BoxTrial.VBox10384.whole_ok BoxTrial.VBox10384.node_checks BoxTrial.VBox10384.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10384
/-- archive line 10384: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10384 : BoxMarginAt BoxTrial.VBox10384.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox10384.whole_ok BoxTrial.VBox10384.node_checks (by decide +kernel)
theorem marginK_10384 : BoxMarginAt BoxTrial.VBox10384.target (floorOfK 4000 10384 BoxTrial.VBox10384.target) :=
  boxMarginAt_mono marginAt_10384 (by decide +kernel)
open private BoxTrial.VBox10386.whole_ok BoxTrial.VBox10386.node_checks BoxTrial.VBox10386.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10386
/-- archive line 10386: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10386 : BoxMarginAt BoxTrial.VBox10386.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10386.whole_ok BoxTrial.VBox10386.node_checks (by decide +kernel)
theorem marginK_10386 : BoxMarginAt BoxTrial.VBox10386.target (floorOfK 4000 10386 BoxTrial.VBox10386.target) :=
  boxMarginAt_mono marginAt_10386 (by decide +kernel)
open private BoxTrial.VBox10387.whole_ok BoxTrial.VBox10387.node_checks BoxTrial.VBox10387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10387
/-- archive line 10387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10387 : BoxMarginAt BoxTrial.VBox10387.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10387.whole_ok BoxTrial.VBox10387.node_checks (by decide +kernel)
theorem marginK_10387 : BoxMarginAt BoxTrial.VBox10387.target (floorOfK 4000 10387 BoxTrial.VBox10387.target) :=
  boxMarginAt_mono marginAt_10387 (by decide +kernel)
open private BoxTrial.VBox10390.whole_ok BoxTrial.VBox10390.node_checks BoxTrial.VBox10390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10390
/-- archive line 10390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10390 : BoxMarginAt BoxTrial.VBox10390.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10390.whole_ok BoxTrial.VBox10390.node_checks (by decide +kernel)
theorem marginK_10390 : BoxMarginAt BoxTrial.VBox10390.target (floorOfK 4000 10390 BoxTrial.VBox10390.target) :=
  boxMarginAt_mono marginAt_10390 (by decide +kernel)
open private BoxTrial.VBox10391.whole_ok BoxTrial.VBox10391.node_checks BoxTrial.VBox10391.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10391
/-- archive line 10391: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10391 : BoxMarginAt BoxTrial.VBox10391.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox10391.whole_ok BoxTrial.VBox10391.node_checks (by decide +kernel)
theorem marginK_10391 : BoxMarginAt BoxTrial.VBox10391.target (floorOfK 4000 10391 BoxTrial.VBox10391.target) :=
  boxMarginAt_mono marginAt_10391 (by decide +kernel)
open private BoxTrial.VBox10396.whole_ok BoxTrial.VBox10396.node_checks BoxTrial.VBox10396.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10396
/-- archive line 10396: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10396 : BoxMarginAt BoxTrial.VBox10396.target (33/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10396.whole_ok BoxTrial.VBox10396.node_checks (by decide +kernel)
theorem marginK_10396 : BoxMarginAt BoxTrial.VBox10396.target (floorOfK 4000 10396 BoxTrial.VBox10396.target) :=
  boxMarginAt_mono marginAt_10396 (by decide +kernel)
open private BoxTrial.VBox10397.whole_ok BoxTrial.VBox10397.node_checks BoxTrial.VBox10397.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10397
/-- archive line 10397: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10397 : BoxMarginAt BoxTrial.VBox10397.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10397.whole_ok BoxTrial.VBox10397.node_checks (by decide +kernel)
theorem marginK_10397 : BoxMarginAt BoxTrial.VBox10397.target (floorOfK 4000 10397 BoxTrial.VBox10397.target) :=
  boxMarginAt_mono marginAt_10397 (by decide +kernel)
open private BoxTrial.VBox10399.whole_ok BoxTrial.VBox10399.node_checks BoxTrial.VBox10399.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10399
/-- archive line 10399: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10399 : BoxMarginAt BoxTrial.VBox10399.target (27/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10399.whole_ok BoxTrial.VBox10399.node_checks (by decide +kernel)
theorem marginK_10399 : BoxMarginAt BoxTrial.VBox10399.target (floorOfK 4000 10399 BoxTrial.VBox10399.target) :=
  boxMarginAt_mono marginAt_10399 (by decide +kernel)
open private BoxTrial.VBox10401.whole_ok BoxTrial.VBox10401.node_checks BoxTrial.VBox10401.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10401
/-- archive line 10401: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10401 : BoxMarginAt BoxTrial.VBox10401.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10401.whole_ok BoxTrial.VBox10401.node_checks (by decide +kernel)
theorem marginK_10401 : BoxMarginAt BoxTrial.VBox10401.target (floorOfK 4000 10401 BoxTrial.VBox10401.target) :=
  boxMarginAt_mono marginAt_10401 (by decide +kernel)
open private BoxTrial.VBox10406.whole_ok BoxTrial.VBox10406.node_checks BoxTrial.VBox10406.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10406
/-- archive line 10406: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10406 : BoxMarginAt BoxTrial.VBox10406.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10406.whole_ok BoxTrial.VBox10406.node_checks (by decide +kernel)
theorem marginK_10406 : BoxMarginAt BoxTrial.VBox10406.target (floorOfK 4000 10406 BoxTrial.VBox10406.target) :=
  boxMarginAt_mono marginAt_10406 (by decide +kernel)
open private BoxTrial.VBox10407.whole_ok BoxTrial.VBox10407.node_checks BoxTrial.VBox10407.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10407
/-- archive line 10407: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10407 : BoxMarginAt BoxTrial.VBox10407.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10407.whole_ok BoxTrial.VBox10407.node_checks (by decide +kernel)
theorem marginK_10407 : BoxMarginAt BoxTrial.VBox10407.target (floorOfK 4000 10407 BoxTrial.VBox10407.target) :=
  boxMarginAt_mono marginAt_10407 (by decide +kernel)
open private BoxTrial.VBox10409.whole_ok BoxTrial.VBox10409.node_checks BoxTrial.VBox10409.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10409
/-- archive line 10409: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10409 : BoxMarginAt BoxTrial.VBox10409.target (7/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10409.whole_ok BoxTrial.VBox10409.node_checks (by decide +kernel)
theorem marginK_10409 : BoxMarginAt BoxTrial.VBox10409.target (floorOfK 4000 10409 BoxTrial.VBox10409.target) :=
  boxMarginAt_mono marginAt_10409 (by decide +kernel)
open private BoxTrial.VBox10418.whole_ok BoxTrial.VBox10418.node_checks BoxTrial.VBox10418.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10418
/-- archive line 10418: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10418 : BoxMarginAt BoxTrial.VBox10418.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10418.whole_ok BoxTrial.VBox10418.node_checks (by decide +kernel)
theorem marginK_10418 : BoxMarginAt BoxTrial.VBox10418.target (floorOfK 4000 10418 BoxTrial.VBox10418.target) :=
  boxMarginAt_mono marginAt_10418 (by decide +kernel)
open private BoxTrial.VBox10419.whole_ok BoxTrial.VBox10419.node_checks BoxTrial.VBox10419.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10419
/-- archive line 10419: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10419 : BoxMarginAt BoxTrial.VBox10419.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10419.whole_ok BoxTrial.VBox10419.node_checks (by decide +kernel)
theorem marginK_10419 : BoxMarginAt BoxTrial.VBox10419.target (floorOfK 4000 10419 BoxTrial.VBox10419.target) :=
  boxMarginAt_mono marginAt_10419 (by decide +kernel)
open private BoxTrial.VBox10421.whole_ok BoxTrial.VBox10421.node_checks BoxTrial.VBox10421.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10421
/-- archive line 10421: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10421 : BoxMarginAt BoxTrial.VBox10421.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10421.whole_ok BoxTrial.VBox10421.node_checks (by decide +kernel)
theorem marginK_10421 : BoxMarginAt BoxTrial.VBox10421.target (floorOfK 4000 10421 BoxTrial.VBox10421.target) :=
  boxMarginAt_mono marginAt_10421 (by decide +kernel)
open private BoxTrial.VBox10422.whole_ok BoxTrial.VBox10422.node_checks BoxTrial.VBox10422.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10422
/-- archive line 10422: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10422 : BoxMarginAt BoxTrial.VBox10422.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10422.whole_ok BoxTrial.VBox10422.node_checks (by decide +kernel)
theorem marginK_10422 : BoxMarginAt BoxTrial.VBox10422.target (floorOfK 4000 10422 BoxTrial.VBox10422.target) :=
  boxMarginAt_mono marginAt_10422 (by decide +kernel)
open private BoxTrial.VBox10425.whole_ok BoxTrial.VBox10425.node_checks BoxTrial.VBox10425.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10425
/-- archive line 10425: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10425 : BoxMarginAt BoxTrial.VBox10425.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10425.whole_ok BoxTrial.VBox10425.node_checks (by decide +kernel)
theorem marginK_10425 : BoxMarginAt BoxTrial.VBox10425.target (floorOfK 4000 10425 BoxTrial.VBox10425.target) :=
  boxMarginAt_mono marginAt_10425 (by decide +kernel)
open private BoxTrial.VBox10426.whole_ok BoxTrial.VBox10426.node_checks BoxTrial.VBox10426.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10426
/-- archive line 10426: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10426 : BoxMarginAt BoxTrial.VBox10426.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10426.whole_ok BoxTrial.VBox10426.node_checks (by decide +kernel)
theorem marginK_10426 : BoxMarginAt BoxTrial.VBox10426.target (floorOfK 4000 10426 BoxTrial.VBox10426.target) :=
  boxMarginAt_mono marginAt_10426 (by decide +kernel)
open private BoxTrial.VBox10428.whole_ok BoxTrial.VBox10428.node_checks BoxTrial.VBox10428.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10428
/-- archive line 10428: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10428 : BoxMarginAt BoxTrial.VBox10428.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10428.whole_ok BoxTrial.VBox10428.node_checks (by decide +kernel)
theorem marginK_10428 : BoxMarginAt BoxTrial.VBox10428.target (floorOfK 4000 10428 BoxTrial.VBox10428.target) :=
  boxMarginAt_mono marginAt_10428 (by decide +kernel)
open private BoxTrial.VBox10430.whole_ok BoxTrial.VBox10430.node_checks BoxTrial.VBox10430.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10430
/-- archive line 10430: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10430 : BoxMarginAt BoxTrial.VBox10430.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10430.whole_ok BoxTrial.VBox10430.node_checks (by decide +kernel)
theorem marginK_10430 : BoxMarginAt BoxTrial.VBox10430.target (floorOfK 4000 10430 BoxTrial.VBox10430.target) :=
  boxMarginAt_mono marginAt_10430 (by decide +kernel)
open private BoxTrial.VBox10432.whole_ok BoxTrial.VBox10432.node_checks BoxTrial.VBox10432.lower from PerBoxGainProof.Enclosures.ValueBoxes.R10.VBox10432
/-- archive line 10432: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_10432 : BoxMarginAt BoxTrial.VBox10432.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox10432.whole_ok BoxTrial.VBox10432.node_checks (by decide +kernel)
theorem marginK_10432 : BoxMarginAt BoxTrial.VBox10432.target (floorOfK 4000 10432 BoxTrial.VBox10432.target) :=
  boxMarginAt_mono marginAt_10432 (by decide +kernel)
end BoxTrial.VAt_c075
