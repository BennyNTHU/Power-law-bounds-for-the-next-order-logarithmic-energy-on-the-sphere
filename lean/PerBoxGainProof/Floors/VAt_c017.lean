import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2478
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2480
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2481
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2486
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2491
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2496
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2502
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2503
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2505
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2506
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2509
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2510
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2513
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2517
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2531
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2532
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2534
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2538
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2539
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2542
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2552
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2557
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2579
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2582
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2586
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2587
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2589
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2590
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2599
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2600
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2603
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2604
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2606
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2612
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2613
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2615
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2616
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2619
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2620
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2622
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2636
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2637
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2639
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2640
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2643
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2644
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2646
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2647
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2651
import PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2652
namespace BoxTrial.VAt_c017
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox2478.whole_ok BoxTrial.VBox2478.node_checks BoxTrial.VBox2478.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2478
/-- archive line 2478: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2478 : BoxMarginAt BoxTrial.VBox2478.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2478.whole_ok BoxTrial.VBox2478.node_checks (by decide +kernel)
theorem marginK_2478 : BoxMarginAt BoxTrial.VBox2478.target (floorOfK 4000 2478 BoxTrial.VBox2478.target) :=
  boxMarginAt_mono marginAt_2478 (by decide +kernel)
open private BoxTrial.VBox2480.whole_ok BoxTrial.VBox2480.node_checks BoxTrial.VBox2480.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2480
/-- archive line 2480: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2480 : BoxMarginAt BoxTrial.VBox2480.target (51/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2480.whole_ok BoxTrial.VBox2480.node_checks (by decide +kernel)
theorem marginK_2480 : BoxMarginAt BoxTrial.VBox2480.target (floorOfK 4000 2480 BoxTrial.VBox2480.target) :=
  boxMarginAt_mono marginAt_2480 (by decide +kernel)
open private BoxTrial.VBox2481.whole_ok BoxTrial.VBox2481.node_checks BoxTrial.VBox2481.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2481
/-- archive line 2481: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2481 : BoxMarginAt BoxTrial.VBox2481.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2481.whole_ok BoxTrial.VBox2481.node_checks (by decide +kernel)
theorem marginK_2481 : BoxMarginAt BoxTrial.VBox2481.target (floorOfK 4000 2481 BoxTrial.VBox2481.target) :=
  boxMarginAt_mono marginAt_2481 (by decide +kernel)
open private BoxTrial.VBox2486.whole_ok BoxTrial.VBox2486.node_checks BoxTrial.VBox2486.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2486
/-- archive line 2486: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2486 : BoxMarginAt BoxTrial.VBox2486.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2486.whole_ok BoxTrial.VBox2486.node_checks (by decide +kernel)
theorem marginK_2486 : BoxMarginAt BoxTrial.VBox2486.target (floorOfK 4000 2486 BoxTrial.VBox2486.target) :=
  boxMarginAt_mono marginAt_2486 (by decide +kernel)
open private BoxTrial.VBox2491.whole_ok BoxTrial.VBox2491.node_checks BoxTrial.VBox2491.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2491
/-- archive line 2491: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2491 : BoxMarginAt BoxTrial.VBox2491.target (67/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2491.whole_ok BoxTrial.VBox2491.node_checks (by decide +kernel)
theorem marginK_2491 : BoxMarginAt BoxTrial.VBox2491.target (floorOfK 4000 2491 BoxTrial.VBox2491.target) :=
  boxMarginAt_mono marginAt_2491 (by decide +kernel)
open private BoxTrial.VBox2496.whole_ok BoxTrial.VBox2496.node_checks BoxTrial.VBox2496.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2496
/-- archive line 2496: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2496 : BoxMarginAt BoxTrial.VBox2496.target (7/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2496.whole_ok BoxTrial.VBox2496.node_checks (by decide +kernel)
theorem marginK_2496 : BoxMarginAt BoxTrial.VBox2496.target (floorOfK 4000 2496 BoxTrial.VBox2496.target) :=
  boxMarginAt_mono marginAt_2496 (by decide +kernel)
open private BoxTrial.VBox2502.whole_ok BoxTrial.VBox2502.node_checks BoxTrial.VBox2502.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2502
/-- archive line 2502: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2502 : BoxMarginAt BoxTrial.VBox2502.target (11/2500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2502.whole_ok BoxTrial.VBox2502.node_checks (by decide +kernel)
theorem marginK_2502 : BoxMarginAt BoxTrial.VBox2502.target (floorOfK 4000 2502 BoxTrial.VBox2502.target) :=
  boxMarginAt_mono marginAt_2502 (by decide +kernel)
open private BoxTrial.VBox2503.whole_ok BoxTrial.VBox2503.node_checks BoxTrial.VBox2503.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2503
/-- archive line 2503: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2503 : BoxMarginAt BoxTrial.VBox2503.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2503.whole_ok BoxTrial.VBox2503.node_checks (by decide +kernel)
theorem marginK_2503 : BoxMarginAt BoxTrial.VBox2503.target (floorOfK 4000 2503 BoxTrial.VBox2503.target) :=
  boxMarginAt_mono marginAt_2503 (by decide +kernel)
open private BoxTrial.VBox2505.whole_ok BoxTrial.VBox2505.node_checks BoxTrial.VBox2505.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2505
/-- archive line 2505: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2505 : BoxMarginAt BoxTrial.VBox2505.target (41/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2505.whole_ok BoxTrial.VBox2505.node_checks (by decide +kernel)
theorem marginK_2505 : BoxMarginAt BoxTrial.VBox2505.target (floorOfK 4000 2505 BoxTrial.VBox2505.target) :=
  boxMarginAt_mono marginAt_2505 (by decide +kernel)
open private BoxTrial.VBox2506.whole_ok BoxTrial.VBox2506.node_checks BoxTrial.VBox2506.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2506
/-- archive line 2506: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2506 : BoxMarginAt BoxTrial.VBox2506.target (23/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2506.whole_ok BoxTrial.VBox2506.node_checks (by decide +kernel)
theorem marginK_2506 : BoxMarginAt BoxTrial.VBox2506.target (floorOfK 4000 2506 BoxTrial.VBox2506.target) :=
  boxMarginAt_mono marginAt_2506 (by decide +kernel)
open private BoxTrial.VBox2509.whole_ok BoxTrial.VBox2509.node_checks BoxTrial.VBox2509.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2509
/-- archive line 2509: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2509 : BoxMarginAt BoxTrial.VBox2509.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2509.whole_ok BoxTrial.VBox2509.node_checks (by decide +kernel)
theorem marginK_2509 : BoxMarginAt BoxTrial.VBox2509.target (floorOfK 4000 2509 BoxTrial.VBox2509.target) :=
  boxMarginAt_mono marginAt_2509 (by decide +kernel)
open private BoxTrial.VBox2510.whole_ok BoxTrial.VBox2510.node_checks BoxTrial.VBox2510.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2510
/-- archive line 2510: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2510 : BoxMarginAt BoxTrial.VBox2510.target (11/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2510.whole_ok BoxTrial.VBox2510.node_checks (by decide +kernel)
theorem marginK_2510 : BoxMarginAt BoxTrial.VBox2510.target (floorOfK 4000 2510 BoxTrial.VBox2510.target) :=
  boxMarginAt_mono marginAt_2510 (by decide +kernel)
open private BoxTrial.VBox2513.whole_ok BoxTrial.VBox2513.node_checks BoxTrial.VBox2513.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2513
/-- archive line 2513: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2513 : BoxMarginAt BoxTrial.VBox2513.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2513.whole_ok BoxTrial.VBox2513.node_checks (by decide +kernel)
theorem marginK_2513 : BoxMarginAt BoxTrial.VBox2513.target (floorOfK 4000 2513 BoxTrial.VBox2513.target) :=
  boxMarginAt_mono marginAt_2513 (by decide +kernel)
open private BoxTrial.VBox2517.whole_ok BoxTrial.VBox2517.node_checks BoxTrial.VBox2517.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2517
/-- archive line 2517: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2517 : BoxMarginAt BoxTrial.VBox2517.target (11/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2517.whole_ok BoxTrial.VBox2517.node_checks (by decide +kernel)
theorem marginK_2517 : BoxMarginAt BoxTrial.VBox2517.target (floorOfK 4000 2517 BoxTrial.VBox2517.target) :=
  boxMarginAt_mono marginAt_2517 (by decide +kernel)
open private BoxTrial.VBox2531.whole_ok BoxTrial.VBox2531.node_checks BoxTrial.VBox2531.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2531
/-- archive line 2531: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2531 : BoxMarginAt BoxTrial.VBox2531.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2531.whole_ok BoxTrial.VBox2531.node_checks (by decide +kernel)
theorem marginK_2531 : BoxMarginAt BoxTrial.VBox2531.target (floorOfK 4000 2531 BoxTrial.VBox2531.target) :=
  boxMarginAt_mono marginAt_2531 (by decide +kernel)
open private BoxTrial.VBox2532.whole_ok BoxTrial.VBox2532.node_checks BoxTrial.VBox2532.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2532
/-- archive line 2532: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2532 : BoxMarginAt BoxTrial.VBox2532.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2532.whole_ok BoxTrial.VBox2532.node_checks (by decide +kernel)
theorem marginK_2532 : BoxMarginAt BoxTrial.VBox2532.target (floorOfK 4000 2532 BoxTrial.VBox2532.target) :=
  boxMarginAt_mono marginAt_2532 (by decide +kernel)
open private BoxTrial.VBox2534.whole_ok BoxTrial.VBox2534.node_checks BoxTrial.VBox2534.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2534
/-- archive line 2534: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2534 : BoxMarginAt BoxTrial.VBox2534.target (2/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2534.whole_ok BoxTrial.VBox2534.node_checks (by decide +kernel)
theorem marginK_2534 : BoxMarginAt BoxTrial.VBox2534.target (floorOfK 4000 2534 BoxTrial.VBox2534.target) :=
  boxMarginAt_mono marginAt_2534 (by decide +kernel)
open private BoxTrial.VBox2538.whole_ok BoxTrial.VBox2538.node_checks BoxTrial.VBox2538.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2538
/-- archive line 2538: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2538 : BoxMarginAt BoxTrial.VBox2538.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox2538.whole_ok BoxTrial.VBox2538.node_checks (by decide +kernel)
theorem marginK_2538 : BoxMarginAt BoxTrial.VBox2538.target (floorOfK 4000 2538 BoxTrial.VBox2538.target) :=
  boxMarginAt_mono marginAt_2538 (by decide +kernel)
open private BoxTrial.VBox2539.whole_ok BoxTrial.VBox2539.node_checks BoxTrial.VBox2539.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2539
/-- archive line 2539: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2539 : BoxMarginAt BoxTrial.VBox2539.target (3/400 : ℚ) :=
  valueMarginAt BoxTrial.VBox2539.whole_ok BoxTrial.VBox2539.node_checks (by decide +kernel)
theorem marginK_2539 : BoxMarginAt BoxTrial.VBox2539.target (floorOfK 4000 2539 BoxTrial.VBox2539.target) :=
  boxMarginAt_mono marginAt_2539 (by decide +kernel)
open private BoxTrial.VBox2542.whole_ok BoxTrial.VBox2542.node_checks BoxTrial.VBox2542.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2542
/-- archive line 2542: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2542 : BoxMarginAt BoxTrial.VBox2542.target (13/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2542.whole_ok BoxTrial.VBox2542.node_checks (by decide +kernel)
theorem marginK_2542 : BoxMarginAt BoxTrial.VBox2542.target (floorOfK 4000 2542 BoxTrial.VBox2542.target) :=
  boxMarginAt_mono marginAt_2542 (by decide +kernel)
open private BoxTrial.VBox2552.whole_ok BoxTrial.VBox2552.node_checks BoxTrial.VBox2552.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2552
/-- archive line 2552: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2552 : BoxMarginAt BoxTrial.VBox2552.target (21/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2552.whole_ok BoxTrial.VBox2552.node_checks (by decide +kernel)
theorem marginK_2552 : BoxMarginAt BoxTrial.VBox2552.target (floorOfK 4000 2552 BoxTrial.VBox2552.target) :=
  boxMarginAt_mono marginAt_2552 (by decide +kernel)
open private BoxTrial.VBox2557.whole_ok BoxTrial.VBox2557.node_checks BoxTrial.VBox2557.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2557
/-- archive line 2557: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2557 : BoxMarginAt BoxTrial.VBox2557.target (19/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2557.whole_ok BoxTrial.VBox2557.node_checks (by decide +kernel)
theorem marginK_2557 : BoxMarginAt BoxTrial.VBox2557.target (floorOfK 4000 2557 BoxTrial.VBox2557.target) :=
  boxMarginAt_mono marginAt_2557 (by decide +kernel)
open private BoxTrial.VBox2579.whole_ok BoxTrial.VBox2579.node_checks BoxTrial.VBox2579.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2579
/-- archive line 2579: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2579 : BoxMarginAt BoxTrial.VBox2579.target (57/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2579.whole_ok BoxTrial.VBox2579.node_checks (by decide +kernel)
theorem marginK_2579 : BoxMarginAt BoxTrial.VBox2579.target (floorOfK 4000 2579 BoxTrial.VBox2579.target) :=
  boxMarginAt_mono marginAt_2579 (by decide +kernel)
open private BoxTrial.VBox2582.whole_ok BoxTrial.VBox2582.node_checks BoxTrial.VBox2582.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2582
/-- archive line 2582: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2582 : BoxMarginAt BoxTrial.VBox2582.target (81/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2582.whole_ok BoxTrial.VBox2582.node_checks (by decide +kernel)
theorem marginK_2582 : BoxMarginAt BoxTrial.VBox2582.target (floorOfK 4000 2582 BoxTrial.VBox2582.target) :=
  boxMarginAt_mono marginAt_2582 (by decide +kernel)
open private BoxTrial.VBox2586.whole_ok BoxTrial.VBox2586.node_checks BoxTrial.VBox2586.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2586
/-- archive line 2586: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2586 : BoxMarginAt BoxTrial.VBox2586.target (6/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2586.whole_ok BoxTrial.VBox2586.node_checks (by decide +kernel)
theorem marginK_2586 : BoxMarginAt BoxTrial.VBox2586.target (floorOfK 4000 2586 BoxTrial.VBox2586.target) :=
  boxMarginAt_mono marginAt_2586 (by decide +kernel)
open private BoxTrial.VBox2587.whole_ok BoxTrial.VBox2587.node_checks BoxTrial.VBox2587.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2587
/-- archive line 2587: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2587 : BoxMarginAt BoxTrial.VBox2587.target (79/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2587.whole_ok BoxTrial.VBox2587.node_checks (by decide +kernel)
theorem marginK_2587 : BoxMarginAt BoxTrial.VBox2587.target (floorOfK 4000 2587 BoxTrial.VBox2587.target) :=
  boxMarginAt_mono marginAt_2587 (by decide +kernel)
open private BoxTrial.VBox2589.whole_ok BoxTrial.VBox2589.node_checks BoxTrial.VBox2589.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2589
/-- archive line 2589: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2589 : BoxMarginAt BoxTrial.VBox2589.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2589.whole_ok BoxTrial.VBox2589.node_checks (by decide +kernel)
theorem marginK_2589 : BoxMarginAt BoxTrial.VBox2589.target (floorOfK 4000 2589 BoxTrial.VBox2589.target) :=
  boxMarginAt_mono marginAt_2589 (by decide +kernel)
open private BoxTrial.VBox2590.whole_ok BoxTrial.VBox2590.node_checks BoxTrial.VBox2590.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2590
/-- archive line 2590: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2590 : BoxMarginAt BoxTrial.VBox2590.target (43/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2590.whole_ok BoxTrial.VBox2590.node_checks (by decide +kernel)
theorem marginK_2590 : BoxMarginAt BoxTrial.VBox2590.target (floorOfK 4000 2590 BoxTrial.VBox2590.target) :=
  boxMarginAt_mono marginAt_2590 (by decide +kernel)
open private BoxTrial.VBox2599.whole_ok BoxTrial.VBox2599.node_checks BoxTrial.VBox2599.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2599
/-- archive line 2599: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2599 : BoxMarginAt BoxTrial.VBox2599.target (13/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2599.whole_ok BoxTrial.VBox2599.node_checks (by decide +kernel)
theorem marginK_2599 : BoxMarginAt BoxTrial.VBox2599.target (floorOfK 4000 2599 BoxTrial.VBox2599.target) :=
  boxMarginAt_mono marginAt_2599 (by decide +kernel)
open private BoxTrial.VBox2600.whole_ok BoxTrial.VBox2600.node_checks BoxTrial.VBox2600.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2600
/-- archive line 2600: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2600 : BoxMarginAt BoxTrial.VBox2600.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2600.whole_ok BoxTrial.VBox2600.node_checks (by decide +kernel)
theorem marginK_2600 : BoxMarginAt BoxTrial.VBox2600.target (floorOfK 4000 2600 BoxTrial.VBox2600.target) :=
  boxMarginAt_mono marginAt_2600 (by decide +kernel)
open private BoxTrial.VBox2603.whole_ok BoxTrial.VBox2603.node_checks BoxTrial.VBox2603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2603
/-- archive line 2603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2603 : BoxMarginAt BoxTrial.VBox2603.target (59/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2603.whole_ok BoxTrial.VBox2603.node_checks (by decide +kernel)
theorem marginK_2603 : BoxMarginAt BoxTrial.VBox2603.target (floorOfK 4000 2603 BoxTrial.VBox2603.target) :=
  boxMarginAt_mono marginAt_2603 (by decide +kernel)
open private BoxTrial.VBox2604.whole_ok BoxTrial.VBox2604.node_checks BoxTrial.VBox2604.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2604
/-- archive line 2604: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2604 : BoxMarginAt BoxTrial.VBox2604.target (1/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2604.whole_ok BoxTrial.VBox2604.node_checks (by decide +kernel)
theorem marginK_2604 : BoxMarginAt BoxTrial.VBox2604.target (floorOfK 4000 2604 BoxTrial.VBox2604.target) :=
  boxMarginAt_mono marginAt_2604 (by decide +kernel)
open private BoxTrial.VBox2606.whole_ok BoxTrial.VBox2606.node_checks BoxTrial.VBox2606.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2606
/-- archive line 2606: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2606 : BoxMarginAt BoxTrial.VBox2606.target (13/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2606.whole_ok BoxTrial.VBox2606.node_checks (by decide +kernel)
theorem marginK_2606 : BoxMarginAt BoxTrial.VBox2606.target (floorOfK 4000 2606 BoxTrial.VBox2606.target) :=
  boxMarginAt_mono marginAt_2606 (by decide +kernel)
open private BoxTrial.VBox2612.whole_ok BoxTrial.VBox2612.node_checks BoxTrial.VBox2612.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2612
/-- archive line 2612: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2612 : BoxMarginAt BoxTrial.VBox2612.target (1/625 : ℚ) :=
  valueMarginAt BoxTrial.VBox2612.whole_ok BoxTrial.VBox2612.node_checks (by decide +kernel)
theorem marginK_2612 : BoxMarginAt BoxTrial.VBox2612.target (floorOfK 4000 2612 BoxTrial.VBox2612.target) :=
  boxMarginAt_mono marginAt_2612 (by decide +kernel)
open private BoxTrial.VBox2613.whole_ok BoxTrial.VBox2613.node_checks BoxTrial.VBox2613.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2613
/-- archive line 2613: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2613 : BoxMarginAt BoxTrial.VBox2613.target (31/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2613.whole_ok BoxTrial.VBox2613.node_checks (by decide +kernel)
theorem marginK_2613 : BoxMarginAt BoxTrial.VBox2613.target (floorOfK 4000 2613 BoxTrial.VBox2613.target) :=
  boxMarginAt_mono marginAt_2613 (by decide +kernel)
open private BoxTrial.VBox2615.whole_ok BoxTrial.VBox2615.node_checks BoxTrial.VBox2615.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2615
/-- archive line 2615: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2615 : BoxMarginAt BoxTrial.VBox2615.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2615.whole_ok BoxTrial.VBox2615.node_checks (by decide +kernel)
theorem marginK_2615 : BoxMarginAt BoxTrial.VBox2615.target (floorOfK 4000 2615 BoxTrial.VBox2615.target) :=
  boxMarginAt_mono marginAt_2615 (by decide +kernel)
open private BoxTrial.VBox2616.whole_ok BoxTrial.VBox2616.node_checks BoxTrial.VBox2616.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2616
/-- archive line 2616: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2616 : BoxMarginAt BoxTrial.VBox2616.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2616.whole_ok BoxTrial.VBox2616.node_checks (by decide +kernel)
theorem marginK_2616 : BoxMarginAt BoxTrial.VBox2616.target (floorOfK 4000 2616 BoxTrial.VBox2616.target) :=
  boxMarginAt_mono marginAt_2616 (by decide +kernel)
open private BoxTrial.VBox2619.whole_ok BoxTrial.VBox2619.node_checks BoxTrial.VBox2619.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2619
/-- archive line 2619: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2619 : BoxMarginAt BoxTrial.VBox2619.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2619.whole_ok BoxTrial.VBox2619.node_checks (by decide +kernel)
theorem marginK_2619 : BoxMarginAt BoxTrial.VBox2619.target (floorOfK 4000 2619 BoxTrial.VBox2619.target) :=
  boxMarginAt_mono marginAt_2619 (by decide +kernel)
open private BoxTrial.VBox2620.whole_ok BoxTrial.VBox2620.node_checks BoxTrial.VBox2620.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2620
/-- archive line 2620: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2620 : BoxMarginAt BoxTrial.VBox2620.target (3/250 : ℚ) :=
  valueMarginAt BoxTrial.VBox2620.whole_ok BoxTrial.VBox2620.node_checks (by decide +kernel)
theorem marginK_2620 : BoxMarginAt BoxTrial.VBox2620.target (floorOfK 4000 2620 BoxTrial.VBox2620.target) :=
  boxMarginAt_mono marginAt_2620 (by decide +kernel)
open private BoxTrial.VBox2622.whole_ok BoxTrial.VBox2622.node_checks BoxTrial.VBox2622.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2622
/-- archive line 2622: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2622 : BoxMarginAt BoxTrial.VBox2622.target (1/100 : ℚ) :=
  valueMarginAt BoxTrial.VBox2622.whole_ok BoxTrial.VBox2622.node_checks (by decide +kernel)
theorem marginK_2622 : BoxMarginAt BoxTrial.VBox2622.target (floorOfK 4000 2622 BoxTrial.VBox2622.target) :=
  boxMarginAt_mono marginAt_2622 (by decide +kernel)
open private BoxTrial.VBox2636.whole_ok BoxTrial.VBox2636.node_checks BoxTrial.VBox2636.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2636
/-- archive line 2636: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2636 : BoxMarginAt BoxTrial.VBox2636.target (13/500 : ℚ) :=
  valueMarginAt BoxTrial.VBox2636.whole_ok BoxTrial.VBox2636.node_checks (by decide +kernel)
theorem marginK_2636 : BoxMarginAt BoxTrial.VBox2636.target (floorOfK 4000 2636 BoxTrial.VBox2636.target) :=
  boxMarginAt_mono marginAt_2636 (by decide +kernel)
open private BoxTrial.VBox2637.whole_ok BoxTrial.VBox2637.node_checks BoxTrial.VBox2637.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2637
/-- archive line 2637: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2637 : BoxMarginAt BoxTrial.VBox2637.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2637.whole_ok BoxTrial.VBox2637.node_checks (by decide +kernel)
theorem marginK_2637 : BoxMarginAt BoxTrial.VBox2637.target (floorOfK 4000 2637 BoxTrial.VBox2637.target) :=
  boxMarginAt_mono marginAt_2637 (by decide +kernel)
open private BoxTrial.VBox2639.whole_ok BoxTrial.VBox2639.node_checks BoxTrial.VBox2639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2639
/-- archive line 2639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2639 : BoxMarginAt BoxTrial.VBox2639.target (27/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2639.whole_ok BoxTrial.VBox2639.node_checks (by decide +kernel)
theorem marginK_2639 : BoxMarginAt BoxTrial.VBox2639.target (floorOfK 4000 2639 BoxTrial.VBox2639.target) :=
  boxMarginAt_mono marginAt_2639 (by decide +kernel)
open private BoxTrial.VBox2640.whole_ok BoxTrial.VBox2640.node_checks BoxTrial.VBox2640.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2640
/-- archive line 2640: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2640 : BoxMarginAt BoxTrial.VBox2640.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2640.whole_ok BoxTrial.VBox2640.node_checks (by decide +kernel)
theorem marginK_2640 : BoxMarginAt BoxTrial.VBox2640.target (floorOfK 4000 2640 BoxTrial.VBox2640.target) :=
  boxMarginAt_mono marginAt_2640 (by decide +kernel)
open private BoxTrial.VBox2643.whole_ok BoxTrial.VBox2643.node_checks BoxTrial.VBox2643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2643
/-- archive line 2643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2643 : BoxMarginAt BoxTrial.VBox2643.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2643.whole_ok BoxTrial.VBox2643.node_checks (by decide +kernel)
theorem marginK_2643 : BoxMarginAt BoxTrial.VBox2643.target (floorOfK 4000 2643 BoxTrial.VBox2643.target) :=
  boxMarginAt_mono marginAt_2643 (by decide +kernel)
open private BoxTrial.VBox2644.whole_ok BoxTrial.VBox2644.node_checks BoxTrial.VBox2644.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2644
/-- archive line 2644: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2644 : BoxMarginAt BoxTrial.VBox2644.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2644.whole_ok BoxTrial.VBox2644.node_checks (by decide +kernel)
theorem marginK_2644 : BoxMarginAt BoxTrial.VBox2644.target (floorOfK 4000 2644 BoxTrial.VBox2644.target) :=
  boxMarginAt_mono marginAt_2644 (by decide +kernel)
open private BoxTrial.VBox2646.whole_ok BoxTrial.VBox2646.node_checks BoxTrial.VBox2646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2646
/-- archive line 2646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2646 : BoxMarginAt BoxTrial.VBox2646.target (1/40 : ℚ) :=
  valueMarginAt BoxTrial.VBox2646.whole_ok BoxTrial.VBox2646.node_checks (by decide +kernel)
theorem marginK_2646 : BoxMarginAt BoxTrial.VBox2646.target (floorOfK 4000 2646 BoxTrial.VBox2646.target) :=
  boxMarginAt_mono marginAt_2646 (by decide +kernel)
open private BoxTrial.VBox2647.whole_ok BoxTrial.VBox2647.node_checks BoxTrial.VBox2647.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2647
/-- archive line 2647: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2647 : BoxMarginAt BoxTrial.VBox2647.target (3/125 : ℚ) :=
  valueMarginAt BoxTrial.VBox2647.whole_ok BoxTrial.VBox2647.node_checks (by decide +kernel)
theorem marginK_2647 : BoxMarginAt BoxTrial.VBox2647.target (floorOfK 4000 2647 BoxTrial.VBox2647.target) :=
  boxMarginAt_mono marginAt_2647 (by decide +kernel)
open private BoxTrial.VBox2651.whole_ok BoxTrial.VBox2651.node_checks BoxTrial.VBox2651.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2651
/-- archive line 2651: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2651 : BoxMarginAt BoxTrial.VBox2651.target (23/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2651.whole_ok BoxTrial.VBox2651.node_checks (by decide +kernel)
theorem marginK_2651 : BoxMarginAt BoxTrial.VBox2651.target (floorOfK 4000 2651 BoxTrial.VBox2651.target) :=
  boxMarginAt_mono marginAt_2651 (by decide +kernel)
open private BoxTrial.VBox2652.whole_ok BoxTrial.VBox2652.node_checks BoxTrial.VBox2652.lower from PerBoxGainProof.Enclosures.ValueBoxes.R02.VBox2652
/-- archive line 2652: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_2652 : BoxMarginAt BoxTrial.VBox2652.target (21/1000 : ℚ) :=
  valueMarginAt BoxTrial.VBox2652.whole_ok BoxTrial.VBox2652.node_checks (by decide +kernel)
theorem marginK_2652 : BoxMarginAt BoxTrial.VBox2652.target (floorOfK 4000 2652 BoxTrial.VBox2652.target) :=
  boxMarginAt_mono marginAt_2652 (by decide +kernel)
end BoxTrial.VAt_c017
