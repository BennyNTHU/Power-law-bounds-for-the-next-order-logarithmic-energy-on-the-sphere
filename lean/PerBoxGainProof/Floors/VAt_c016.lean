import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2304
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2308
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2309
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2311
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2312
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2315
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2316
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2318
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2331
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2332
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2334
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2348
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2349
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2351
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2352
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2355
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2356
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2358
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2359
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2363
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2364
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2366
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2370
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2371
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2373
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2379
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2380
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2382
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2386
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2387
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2390
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2391
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2400
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2415
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2416
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2435
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2438
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2440
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2441
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2447
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2448
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2450
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2451
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2454
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2455
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2457
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2458
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2463
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2467
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2469
namespace BoxTrial.VAt_c016
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox2304.whole_ok BoxTrial.VBox2304.node_checks BoxTrial.VBox2304.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2304
/-- archive line 2304: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2304 : BoxMarginAt BoxTrial.VBox2304.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2304.whole_ok BoxTrial.VBox2304.node_checks (by decide +kernel)
theorem marginK_2304 : BoxMarginAt BoxTrial.VBox2304.target (floorOfK 4000 2304 BoxTrial.VBox2304.target) :=
  boxMarginAt_mono marginAt_2304 (by decide +kernel)
open private BoxTrial.VBox2308.whole_ok BoxTrial.VBox2308.node_checks BoxTrial.VBox2308.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2308
/-- archive line 2308: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2308 : BoxMarginAt BoxTrial.VBox2308.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2308.whole_ok BoxTrial.VBox2308.node_checks (by decide +kernel)
theorem marginK_2308 : BoxMarginAt BoxTrial.VBox2308.target (floorOfK 4000 2308 BoxTrial.VBox2308.target) :=
  boxMarginAt_mono marginAt_2308 (by decide +kernel)
open private BoxTrial.VBox2309.whole_ok BoxTrial.VBox2309.node_checks BoxTrial.VBox2309.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2309
/-- archive line 2309: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2309 : BoxMarginAt BoxTrial.VBox2309.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2309.whole_ok BoxTrial.VBox2309.node_checks (by decide +kernel)
theorem marginK_2309 : BoxMarginAt BoxTrial.VBox2309.target (floorOfK 4000 2309 BoxTrial.VBox2309.target) :=
  boxMarginAt_mono marginAt_2309 (by decide +kernel)
open private BoxTrial.VBox2311.whole_ok BoxTrial.VBox2311.node_checks BoxTrial.VBox2311.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2311
/-- archive line 2311: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2311 : BoxMarginAt BoxTrial.VBox2311.target (19/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2311.whole_ok BoxTrial.VBox2311.node_checks (by decide +kernel)
theorem marginK_2311 : BoxMarginAt BoxTrial.VBox2311.target (floorOfK 4000 2311 BoxTrial.VBox2311.target) :=
  boxMarginAt_mono marginAt_2311 (by decide +kernel)
open private BoxTrial.VBox2312.whole_ok BoxTrial.VBox2312.node_checks BoxTrial.VBox2312.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2312
/-- archive line 2312: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2312 : BoxMarginAt BoxTrial.VBox2312.target (1/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2312.whole_ok BoxTrial.VBox2312.node_checks (by decide +kernel)
theorem marginK_2312 : BoxMarginAt BoxTrial.VBox2312.target (floorOfK 4000 2312 BoxTrial.VBox2312.target) :=
  boxMarginAt_mono marginAt_2312 (by decide +kernel)
open private BoxTrial.VBox2315.whole_ok BoxTrial.VBox2315.node_checks BoxTrial.VBox2315.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2315
/-- archive line 2315: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2315 : BoxMarginAt BoxTrial.VBox2315.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2315.whole_ok BoxTrial.VBox2315.node_checks (by decide +kernel)
theorem marginK_2315 : BoxMarginAt BoxTrial.VBox2315.target (floorOfK 4000 2315 BoxTrial.VBox2315.target) :=
  boxMarginAt_mono marginAt_2315 (by decide +kernel)
open private BoxTrial.VBox2316.whole_ok BoxTrial.VBox2316.node_checks BoxTrial.VBox2316.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2316
/-- archive line 2316: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2316 : BoxMarginAt BoxTrial.VBox2316.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2316.whole_ok BoxTrial.VBox2316.node_checks (by decide +kernel)
theorem marginK_2316 : BoxMarginAt BoxTrial.VBox2316.target (floorOfK 4000 2316 BoxTrial.VBox2316.target) :=
  boxMarginAt_mono marginAt_2316 (by decide +kernel)
open private BoxTrial.VBox2318.whole_ok BoxTrial.VBox2318.node_checks BoxTrial.VBox2318.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2318
/-- archive line 2318: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2318 : BoxMarginAt BoxTrial.VBox2318.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2318.whole_ok BoxTrial.VBox2318.node_checks (by decide +kernel)
theorem marginK_2318 : BoxMarginAt BoxTrial.VBox2318.target (floorOfK 4000 2318 BoxTrial.VBox2318.target) :=
  boxMarginAt_mono marginAt_2318 (by decide +kernel)
open private BoxTrial.VBox2331.whole_ok BoxTrial.VBox2331.node_checks BoxTrial.VBox2331.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2331
/-- archive line 2331: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2331 : BoxMarginAt BoxTrial.VBox2331.target (49/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2331.whole_ok BoxTrial.VBox2331.node_checks (by decide +kernel)
theorem marginK_2331 : BoxMarginAt BoxTrial.VBox2331.target (floorOfK 4000 2331 BoxTrial.VBox2331.target) :=
  boxMarginAt_mono marginAt_2331 (by decide +kernel)
open private BoxTrial.VBox2332.whole_ok BoxTrial.VBox2332.node_checks BoxTrial.VBox2332.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2332
/-- archive line 2332: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2332 : BoxMarginAt BoxTrial.VBox2332.target (83/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2332.whole_ok BoxTrial.VBox2332.node_checks (by decide +kernel)
theorem marginK_2332 : BoxMarginAt BoxTrial.VBox2332.target (floorOfK 4000 2332 BoxTrial.VBox2332.target) :=
  boxMarginAt_mono marginAt_2332 (by decide +kernel)
open private BoxTrial.VBox2334.whole_ok BoxTrial.VBox2334.node_checks BoxTrial.VBox2334.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2334
/-- archive line 2334: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2334 : BoxMarginAt BoxTrial.VBox2334.target (83/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2334.whole_ok BoxTrial.VBox2334.node_checks (by decide +kernel)
theorem marginK_2334 : BoxMarginAt BoxTrial.VBox2334.target (floorOfK 4000 2334 BoxTrial.VBox2334.target) :=
  boxMarginAt_mono marginAt_2334 (by decide +kernel)
open private BoxTrial.VBox2348.whole_ok BoxTrial.VBox2348.node_checks BoxTrial.VBox2348.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2348
/-- archive line 2348: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2348 : BoxMarginAt BoxTrial.VBox2348.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2348.whole_ok BoxTrial.VBox2348.node_checks (by decide +kernel)
theorem marginK_2348 : BoxMarginAt BoxTrial.VBox2348.target (floorOfK 4000 2348 BoxTrial.VBox2348.target) :=
  boxMarginAt_mono marginAt_2348 (by decide +kernel)
open private BoxTrial.VBox2349.whole_ok BoxTrial.VBox2349.node_checks BoxTrial.VBox2349.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2349
/-- archive line 2349: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2349 : BoxMarginAt BoxTrial.VBox2349.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2349.whole_ok BoxTrial.VBox2349.node_checks (by decide +kernel)
theorem marginK_2349 : BoxMarginAt BoxTrial.VBox2349.target (floorOfK 4000 2349 BoxTrial.VBox2349.target) :=
  boxMarginAt_mono marginAt_2349 (by decide +kernel)
open private BoxTrial.VBox2351.whole_ok BoxTrial.VBox2351.node_checks BoxTrial.VBox2351.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2351
/-- archive line 2351: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2351 : BoxMarginAt BoxTrial.VBox2351.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2351.whole_ok BoxTrial.VBox2351.node_checks (by decide +kernel)
theorem marginK_2351 : BoxMarginAt BoxTrial.VBox2351.target (floorOfK 4000 2351 BoxTrial.VBox2351.target) :=
  boxMarginAt_mono marginAt_2351 (by decide +kernel)
open private BoxTrial.VBox2352.whole_ok BoxTrial.VBox2352.node_checks BoxTrial.VBox2352.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2352
/-- archive line 2352: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2352 : BoxMarginAt BoxTrial.VBox2352.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2352.whole_ok BoxTrial.VBox2352.node_checks (by decide +kernel)
theorem marginK_2352 : BoxMarginAt BoxTrial.VBox2352.target (floorOfK 4000 2352 BoxTrial.VBox2352.target) :=
  boxMarginAt_mono marginAt_2352 (by decide +kernel)
open private BoxTrial.VBox2355.whole_ok BoxTrial.VBox2355.node_checks BoxTrial.VBox2355.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2355
/-- archive line 2355: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2355 : BoxMarginAt BoxTrial.VBox2355.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2355.whole_ok BoxTrial.VBox2355.node_checks (by decide +kernel)
theorem marginK_2355 : BoxMarginAt BoxTrial.VBox2355.target (floorOfK 4000 2355 BoxTrial.VBox2355.target) :=
  boxMarginAt_mono marginAt_2355 (by decide +kernel)
open private BoxTrial.VBox2356.whole_ok BoxTrial.VBox2356.node_checks BoxTrial.VBox2356.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2356
/-- archive line 2356: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2356 : BoxMarginAt BoxTrial.VBox2356.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2356.whole_ok BoxTrial.VBox2356.node_checks (by decide +kernel)
theorem marginK_2356 : BoxMarginAt BoxTrial.VBox2356.target (floorOfK 4000 2356 BoxTrial.VBox2356.target) :=
  boxMarginAt_mono marginAt_2356 (by decide +kernel)
open private BoxTrial.VBox2358.whole_ok BoxTrial.VBox2358.node_checks BoxTrial.VBox2358.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2358
/-- archive line 2358: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2358 : BoxMarginAt BoxTrial.VBox2358.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2358.whole_ok BoxTrial.VBox2358.node_checks (by decide +kernel)
theorem marginK_2358 : BoxMarginAt BoxTrial.VBox2358.target (floorOfK 4000 2358 BoxTrial.VBox2358.target) :=
  boxMarginAt_mono marginAt_2358 (by decide +kernel)
open private BoxTrial.VBox2359.whole_ok BoxTrial.VBox2359.node_checks BoxTrial.VBox2359.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2359
/-- archive line 2359: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2359 : BoxMarginAt BoxTrial.VBox2359.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2359.whole_ok BoxTrial.VBox2359.node_checks (by decide +kernel)
theorem marginK_2359 : BoxMarginAt BoxTrial.VBox2359.target (floorOfK 4000 2359 BoxTrial.VBox2359.target) :=
  boxMarginAt_mono marginAt_2359 (by decide +kernel)
open private BoxTrial.VBox2363.whole_ok BoxTrial.VBox2363.node_checks BoxTrial.VBox2363.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2363
/-- archive line 2363: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2363 : BoxMarginAt BoxTrial.VBox2363.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2363.whole_ok BoxTrial.VBox2363.node_checks (by decide +kernel)
theorem marginK_2363 : BoxMarginAt BoxTrial.VBox2363.target (floorOfK 4000 2363 BoxTrial.VBox2363.target) :=
  boxMarginAt_mono marginAt_2363 (by decide +kernel)
open private BoxTrial.VBox2364.whole_ok BoxTrial.VBox2364.node_checks BoxTrial.VBox2364.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2364
/-- archive line 2364: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2364 : BoxMarginAt BoxTrial.VBox2364.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2364.whole_ok BoxTrial.VBox2364.node_checks (by decide +kernel)
theorem marginK_2364 : BoxMarginAt BoxTrial.VBox2364.target (floorOfK 4000 2364 BoxTrial.VBox2364.target) :=
  boxMarginAt_mono marginAt_2364 (by decide +kernel)
open private BoxTrial.VBox2366.whole_ok BoxTrial.VBox2366.node_checks BoxTrial.VBox2366.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2366
/-- archive line 2366: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2366 : BoxMarginAt BoxTrial.VBox2366.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2366.whole_ok BoxTrial.VBox2366.node_checks (by decide +kernel)
theorem marginK_2366 : BoxMarginAt BoxTrial.VBox2366.target (floorOfK 4000 2366 BoxTrial.VBox2366.target) :=
  boxMarginAt_mono marginAt_2366 (by decide +kernel)
open private BoxTrial.VBox2370.whole_ok BoxTrial.VBox2370.node_checks BoxTrial.VBox2370.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2370
/-- archive line 2370: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2370 : BoxMarginAt BoxTrial.VBox2370.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2370.whole_ok BoxTrial.VBox2370.node_checks (by decide +kernel)
theorem marginK_2370 : BoxMarginAt BoxTrial.VBox2370.target (floorOfK 4000 2370 BoxTrial.VBox2370.target) :=
  boxMarginAt_mono marginAt_2370 (by decide +kernel)
open private BoxTrial.VBox2371.whole_ok BoxTrial.VBox2371.node_checks BoxTrial.VBox2371.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2371
/-- archive line 2371: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2371 : BoxMarginAt BoxTrial.VBox2371.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2371.whole_ok BoxTrial.VBox2371.node_checks (by decide +kernel)
theorem marginK_2371 : BoxMarginAt BoxTrial.VBox2371.target (floorOfK 4000 2371 BoxTrial.VBox2371.target) :=
  boxMarginAt_mono marginAt_2371 (by decide +kernel)
open private BoxTrial.VBox2373.whole_ok BoxTrial.VBox2373.node_checks BoxTrial.VBox2373.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2373
/-- archive line 2373: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2373 : BoxMarginAt BoxTrial.VBox2373.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2373.whole_ok BoxTrial.VBox2373.node_checks (by decide +kernel)
theorem marginK_2373 : BoxMarginAt BoxTrial.VBox2373.target (floorOfK 4000 2373 BoxTrial.VBox2373.target) :=
  boxMarginAt_mono marginAt_2373 (by decide +kernel)
open private BoxTrial.VBox2379.whole_ok BoxTrial.VBox2379.node_checks BoxTrial.VBox2379.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2379
/-- archive line 2379: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2379 : BoxMarginAt BoxTrial.VBox2379.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2379.whole_ok BoxTrial.VBox2379.node_checks (by decide +kernel)
theorem marginK_2379 : BoxMarginAt BoxTrial.VBox2379.target (floorOfK 4000 2379 BoxTrial.VBox2379.target) :=
  boxMarginAt_mono marginAt_2379 (by decide +kernel)
open private BoxTrial.VBox2380.whole_ok BoxTrial.VBox2380.node_checks BoxTrial.VBox2380.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2380
/-- archive line 2380: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2380 : BoxMarginAt BoxTrial.VBox2380.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2380.whole_ok BoxTrial.VBox2380.node_checks (by decide +kernel)
theorem marginK_2380 : BoxMarginAt BoxTrial.VBox2380.target (floorOfK 4000 2380 BoxTrial.VBox2380.target) :=
  boxMarginAt_mono marginAt_2380 (by decide +kernel)
open private BoxTrial.VBox2382.whole_ok BoxTrial.VBox2382.node_checks BoxTrial.VBox2382.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2382
/-- archive line 2382: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2382 : BoxMarginAt BoxTrial.VBox2382.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2382.whole_ok BoxTrial.VBox2382.node_checks (by decide +kernel)
theorem marginK_2382 : BoxMarginAt BoxTrial.VBox2382.target (floorOfK 4000 2382 BoxTrial.VBox2382.target) :=
  boxMarginAt_mono marginAt_2382 (by decide +kernel)
open private BoxTrial.VBox2386.whole_ok BoxTrial.VBox2386.node_checks BoxTrial.VBox2386.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2386
/-- archive line 2386: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2386 : BoxMarginAt BoxTrial.VBox2386.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2386.whole_ok BoxTrial.VBox2386.node_checks (by decide +kernel)
theorem marginK_2386 : BoxMarginAt BoxTrial.VBox2386.target (floorOfK 4000 2386 BoxTrial.VBox2386.target) :=
  boxMarginAt_mono marginAt_2386 (by decide +kernel)
open private BoxTrial.VBox2387.whole_ok BoxTrial.VBox2387.node_checks BoxTrial.VBox2387.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2387
/-- archive line 2387: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2387 : BoxMarginAt BoxTrial.VBox2387.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2387.whole_ok BoxTrial.VBox2387.node_checks (by decide +kernel)
theorem marginK_2387 : BoxMarginAt BoxTrial.VBox2387.target (floorOfK 4000 2387 BoxTrial.VBox2387.target) :=
  boxMarginAt_mono marginAt_2387 (by decide +kernel)
open private BoxTrial.VBox2390.whole_ok BoxTrial.VBox2390.node_checks BoxTrial.VBox2390.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2390
/-- archive line 2390: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2390 : BoxMarginAt BoxTrial.VBox2390.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2390.whole_ok BoxTrial.VBox2390.node_checks (by decide +kernel)
theorem marginK_2390 : BoxMarginAt BoxTrial.VBox2390.target (floorOfK 4000 2390 BoxTrial.VBox2390.target) :=
  boxMarginAt_mono marginAt_2390 (by decide +kernel)
open private BoxTrial.VBox2391.whole_ok BoxTrial.VBox2391.node_checks BoxTrial.VBox2391.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2391
/-- archive line 2391: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2391 : BoxMarginAt BoxTrial.VBox2391.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2391.whole_ok BoxTrial.VBox2391.node_checks (by decide +kernel)
theorem marginK_2391 : BoxMarginAt BoxTrial.VBox2391.target (floorOfK 4000 2391 BoxTrial.VBox2391.target) :=
  boxMarginAt_mono marginAt_2391 (by decide +kernel)
open private BoxTrial.VBox2400.whole_ok BoxTrial.VBox2400.node_checks BoxTrial.VBox2400.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2400
/-- archive line 2400: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2400 : BoxMarginAt BoxTrial.VBox2400.target (3/1250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2400.whole_ok BoxTrial.VBox2400.node_checks (by decide +kernel)
theorem marginK_2400 : BoxMarginAt BoxTrial.VBox2400.target (floorOfK 4000 2400 BoxTrial.VBox2400.target) :=
  boxMarginAt_mono marginAt_2400 (by decide +kernel)
open private BoxTrial.VBox2415.whole_ok BoxTrial.VBox2415.node_checks BoxTrial.VBox2415.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2415
/-- archive line 2415: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2415 : BoxMarginAt BoxTrial.VBox2415.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2415.whole_ok BoxTrial.VBox2415.node_checks (by decide +kernel)
theorem marginK_2415 : BoxMarginAt BoxTrial.VBox2415.target (floorOfK 4000 2415 BoxTrial.VBox2415.target) :=
  boxMarginAt_mono marginAt_2415 (by decide +kernel)
open private BoxTrial.VBox2416.whole_ok BoxTrial.VBox2416.node_checks BoxTrial.VBox2416.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2416
/-- archive line 2416: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2416 : BoxMarginAt BoxTrial.VBox2416.target (11/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2416.whole_ok BoxTrial.VBox2416.node_checks (by decide +kernel)
theorem marginK_2416 : BoxMarginAt BoxTrial.VBox2416.target (floorOfK 4000 2416 BoxTrial.VBox2416.target) :=
  boxMarginAt_mono marginAt_2416 (by decide +kernel)
open private BoxTrial.VBox2435.whole_ok BoxTrial.VBox2435.node_checks BoxTrial.VBox2435.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2435
/-- archive line 2435: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2435 : BoxMarginAt BoxTrial.VBox2435.target (1/50 : ℚ) :=
  valueMarginAt BoxTrial.VBox2435.whole_ok BoxTrial.VBox2435.node_checks (by decide +kernel)
theorem marginK_2435 : BoxMarginAt BoxTrial.VBox2435.target (floorOfK 4000 2435 BoxTrial.VBox2435.target) :=
  boxMarginAt_mono marginAt_2435 (by decide +kernel)
open private BoxTrial.VBox2438.whole_ok BoxTrial.VBox2438.node_checks BoxTrial.VBox2438.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2438
/-- archive line 2438: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2438 : BoxMarginAt BoxTrial.VBox2438.target (37/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2438.whole_ok BoxTrial.VBox2438.node_checks (by decide +kernel)
theorem marginK_2438 : BoxMarginAt BoxTrial.VBox2438.target (floorOfK 4000 2438 BoxTrial.VBox2438.target) :=
  boxMarginAt_mono marginAt_2438 (by decide +kernel)
open private BoxTrial.VBox2440.whole_ok BoxTrial.VBox2440.node_checks BoxTrial.VBox2440.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2440
/-- archive line 2440: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2440 : BoxMarginAt BoxTrial.VBox2440.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2440.whole_ok BoxTrial.VBox2440.node_checks (by decide +kernel)
theorem marginK_2440 : BoxMarginAt BoxTrial.VBox2440.target (floorOfK 4000 2440 BoxTrial.VBox2440.target) :=
  boxMarginAt_mono marginAt_2440 (by decide +kernel)
open private BoxTrial.VBox2441.whole_ok BoxTrial.VBox2441.node_checks BoxTrial.VBox2441.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2441
/-- archive line 2441: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2441 : BoxMarginAt BoxTrial.VBox2441.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2441.whole_ok BoxTrial.VBox2441.node_checks (by decide +kernel)
theorem marginK_2441 : BoxMarginAt BoxTrial.VBox2441.target (floorOfK 4000 2441 BoxTrial.VBox2441.target) :=
  boxMarginAt_mono marginAt_2441 (by decide +kernel)
open private BoxTrial.VBox2447.whole_ok BoxTrial.VBox2447.node_checks BoxTrial.VBox2447.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2447
/-- archive line 2447: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2447 : BoxMarginAt BoxTrial.VBox2447.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2447.whole_ok BoxTrial.VBox2447.node_checks (by decide +kernel)
theorem marginK_2447 : BoxMarginAt BoxTrial.VBox2447.target (floorOfK 4000 2447 BoxTrial.VBox2447.target) :=
  boxMarginAt_mono marginAt_2447 (by decide +kernel)
open private BoxTrial.VBox2448.whole_ok BoxTrial.VBox2448.node_checks BoxTrial.VBox2448.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2448
/-- archive line 2448: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2448 : BoxMarginAt BoxTrial.VBox2448.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2448.whole_ok BoxTrial.VBox2448.node_checks (by decide +kernel)
theorem marginK_2448 : BoxMarginAt BoxTrial.VBox2448.target (floorOfK 4000 2448 BoxTrial.VBox2448.target) :=
  boxMarginAt_mono marginAt_2448 (by decide +kernel)
open private BoxTrial.VBox2450.whole_ok BoxTrial.VBox2450.node_checks BoxTrial.VBox2450.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2450
/-- archive line 2450: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2450 : BoxMarginAt BoxTrial.VBox2450.target (19/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2450.whole_ok BoxTrial.VBox2450.node_checks (by decide +kernel)
theorem marginK_2450 : BoxMarginAt BoxTrial.VBox2450.target (floorOfK 4000 2450 BoxTrial.VBox2450.target) :=
  boxMarginAt_mono marginAt_2450 (by decide +kernel)
open private BoxTrial.VBox2451.whole_ok BoxTrial.VBox2451.node_checks BoxTrial.VBox2451.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2451
/-- archive line 2451: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2451 : BoxMarginAt BoxTrial.VBox2451.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2451.whole_ok BoxTrial.VBox2451.node_checks (by decide +kernel)
theorem marginK_2451 : BoxMarginAt BoxTrial.VBox2451.target (floorOfK 4000 2451 BoxTrial.VBox2451.target) :=
  boxMarginAt_mono marginAt_2451 (by decide +kernel)
open private BoxTrial.VBox2454.whole_ok BoxTrial.VBox2454.node_checks BoxTrial.VBox2454.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2454
/-- archive line 2454: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2454 : BoxMarginAt BoxTrial.VBox2454.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2454.whole_ok BoxTrial.VBox2454.node_checks (by decide +kernel)
theorem marginK_2454 : BoxMarginAt BoxTrial.VBox2454.target (floorOfK 4000 2454 BoxTrial.VBox2454.target) :=
  boxMarginAt_mono marginAt_2454 (by decide +kernel)
open private BoxTrial.VBox2455.whole_ok BoxTrial.VBox2455.node_checks BoxTrial.VBox2455.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2455
/-- archive line 2455: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2455 : BoxMarginAt BoxTrial.VBox2455.target (93/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2455.whole_ok BoxTrial.VBox2455.node_checks (by decide +kernel)
theorem marginK_2455 : BoxMarginAt BoxTrial.VBox2455.target (floorOfK 4000 2455 BoxTrial.VBox2455.target) :=
  boxMarginAt_mono marginAt_2455 (by decide +kernel)
open private BoxTrial.VBox2457.whole_ok BoxTrial.VBox2457.node_checks BoxTrial.VBox2457.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2457
/-- archive line 2457: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2457 : BoxMarginAt BoxTrial.VBox2457.target (11/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2457.whole_ok BoxTrial.VBox2457.node_checks (by decide +kernel)
theorem marginK_2457 : BoxMarginAt BoxTrial.VBox2457.target (floorOfK 4000 2457 BoxTrial.VBox2457.target) :=
  boxMarginAt_mono marginAt_2457 (by decide +kernel)
open private BoxTrial.VBox2458.whole_ok BoxTrial.VBox2458.node_checks BoxTrial.VBox2458.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2458
/-- archive line 2458: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2458 : BoxMarginAt BoxTrial.VBox2458.target (6/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2458.whole_ok BoxTrial.VBox2458.node_checks (by decide +kernel)
theorem marginK_2458 : BoxMarginAt BoxTrial.VBox2458.target (floorOfK 4000 2458 BoxTrial.VBox2458.target) :=
  boxMarginAt_mono marginAt_2458 (by decide +kernel)
open private BoxTrial.VBox2463.whole_ok BoxTrial.VBox2463.node_checks BoxTrial.VBox2463.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2463
/-- archive line 2463: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2463 : BoxMarginAt BoxTrial.VBox2463.target (9/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2463.whole_ok BoxTrial.VBox2463.node_checks (by decide +kernel)
theorem marginK_2463 : BoxMarginAt BoxTrial.VBox2463.target (floorOfK 4000 2463 BoxTrial.VBox2463.target) :=
  boxMarginAt_mono marginAt_2463 (by decide +kernel)
open private BoxTrial.VBox2467.whole_ok BoxTrial.VBox2467.node_checks BoxTrial.VBox2467.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2467
/-- archive line 2467: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2467 : BoxMarginAt BoxTrial.VBox2467.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2467.whole_ok BoxTrial.VBox2467.node_checks (by decide +kernel)
theorem marginK_2467 : BoxMarginAt BoxTrial.VBox2467.target (floorOfK 4000 2467 BoxTrial.VBox2467.target) :=
  boxMarginAt_mono marginAt_2467 (by decide +kernel)
open private BoxTrial.VBox2469.whole_ok BoxTrial.VBox2469.node_checks BoxTrial.VBox2469.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2469
/-- archive line 2469: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2469 : BoxMarginAt BoxTrial.VBox2469.target (17/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2469.whole_ok BoxTrial.VBox2469.node_checks (by decide +kernel)
theorem marginK_2469 : BoxMarginAt BoxTrial.VBox2469.target (floorOfK 4000 2469 BoxTrial.VBox2469.target) :=
  boxMarginAt_mono marginAt_2469 (by decide +kernel)
end BoxTrial.VAt_c016
