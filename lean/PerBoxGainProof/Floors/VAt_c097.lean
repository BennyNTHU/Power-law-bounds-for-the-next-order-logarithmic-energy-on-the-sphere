import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14493
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14494
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14496
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14497
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14500
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14502
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14503
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14505
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14507
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14508
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14512
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14513
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14515
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14516
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14520
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14521
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14523
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14524
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14527
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14528
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14530
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14531
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14539
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14540
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14542
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14543
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14546
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14547
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14550
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14551
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14553
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14554
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14560
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14561
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14563
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14564
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14567
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14568
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14571
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14572
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14574
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14575
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14581
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14583
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14584
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14586
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14588
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14589
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14593
import PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14594
namespace BoxTrial.VAt_c097
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox14493.whole_ok BoxTrial.VBox14493.node_checks BoxTrial.VBox14493.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14493
/-- archive line 14493: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14493 : BoxMarginAt BoxTrial.VBox14493.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14493.whole_ok BoxTrial.VBox14493.node_checks (by decide +kernel)
theorem marginK_14493 : BoxMarginAt BoxTrial.VBox14493.target (floorOfK 4000 14493 BoxTrial.VBox14493.target) :=
  boxMarginAt_mono marginAt_14493 (by decide +kernel)
open private BoxTrial.VBox14494.whole_ok BoxTrial.VBox14494.node_checks BoxTrial.VBox14494.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14494
/-- archive line 14494: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14494 : BoxMarginAt BoxTrial.VBox14494.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14494.whole_ok BoxTrial.VBox14494.node_checks (by decide +kernel)
theorem marginK_14494 : BoxMarginAt BoxTrial.VBox14494.target (floorOfK 4000 14494 BoxTrial.VBox14494.target) :=
  boxMarginAt_mono marginAt_14494 (by decide +kernel)
open private BoxTrial.VBox14496.whole_ok BoxTrial.VBox14496.node_checks BoxTrial.VBox14496.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14496
/-- archive line 14496: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14496 : BoxMarginAt BoxTrial.VBox14496.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14496.whole_ok BoxTrial.VBox14496.node_checks (by decide +kernel)
theorem marginK_14496 : BoxMarginAt BoxTrial.VBox14496.target (floorOfK 4000 14496 BoxTrial.VBox14496.target) :=
  boxMarginAt_mono marginAt_14496 (by decide +kernel)
open private BoxTrial.VBox14497.whole_ok BoxTrial.VBox14497.node_checks BoxTrial.VBox14497.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14497
/-- archive line 14497: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14497 : BoxMarginAt BoxTrial.VBox14497.target (53/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14497.whole_ok BoxTrial.VBox14497.node_checks (by decide +kernel)
theorem marginK_14497 : BoxMarginAt BoxTrial.VBox14497.target (floorOfK 4000 14497 BoxTrial.VBox14497.target) :=
  boxMarginAt_mono marginAt_14497 (by decide +kernel)
open private BoxTrial.VBox14500.whole_ok BoxTrial.VBox14500.node_checks BoxTrial.VBox14500.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14500
/-- archive line 14500: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14500 : BoxMarginAt BoxTrial.VBox14500.target (19/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14500.whole_ok BoxTrial.VBox14500.node_checks (by decide +kernel)
theorem marginK_14500 : BoxMarginAt BoxTrial.VBox14500.target (floorOfK 4000 14500 BoxTrial.VBox14500.target) :=
  boxMarginAt_mono marginAt_14500 (by decide +kernel)
open private BoxTrial.VBox14502.whole_ok BoxTrial.VBox14502.node_checks BoxTrial.VBox14502.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14502
/-- archive line 14502: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14502 : BoxMarginAt BoxTrial.VBox14502.target (31/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14502.whole_ok BoxTrial.VBox14502.node_checks (by decide +kernel)
theorem marginK_14502 : BoxMarginAt BoxTrial.VBox14502.target (floorOfK 4000 14502 BoxTrial.VBox14502.target) :=
  boxMarginAt_mono marginAt_14502 (by decide +kernel)
open private BoxTrial.VBox14503.whole_ok BoxTrial.VBox14503.node_checks BoxTrial.VBox14503.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14503
/-- archive line 14503: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14503 : BoxMarginAt BoxTrial.VBox14503.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14503.whole_ok BoxTrial.VBox14503.node_checks (by decide +kernel)
theorem marginK_14503 : BoxMarginAt BoxTrial.VBox14503.target (floorOfK 4000 14503 BoxTrial.VBox14503.target) :=
  boxMarginAt_mono marginAt_14503 (by decide +kernel)
open private BoxTrial.VBox14505.whole_ok BoxTrial.VBox14505.node_checks BoxTrial.VBox14505.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14505
/-- archive line 14505: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14505 : BoxMarginAt BoxTrial.VBox14505.target (11/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14505.whole_ok BoxTrial.VBox14505.node_checks (by decide +kernel)
theorem marginK_14505 : BoxMarginAt BoxTrial.VBox14505.target (floorOfK 4000 14505 BoxTrial.VBox14505.target) :=
  boxMarginAt_mono marginAt_14505 (by decide +kernel)
open private BoxTrial.VBox14507.whole_ok BoxTrial.VBox14507.node_checks BoxTrial.VBox14507.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14507
/-- archive line 14507: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14507 : BoxMarginAt BoxTrial.VBox14507.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14507.whole_ok BoxTrial.VBox14507.node_checks (by decide +kernel)
theorem marginK_14507 : BoxMarginAt BoxTrial.VBox14507.target (floorOfK 4000 14507 BoxTrial.VBox14507.target) :=
  boxMarginAt_mono marginAt_14507 (by decide +kernel)
open private BoxTrial.VBox14508.whole_ok BoxTrial.VBox14508.node_checks BoxTrial.VBox14508.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14508
/-- archive line 14508: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14508 : BoxMarginAt BoxTrial.VBox14508.target (39/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14508.whole_ok BoxTrial.VBox14508.node_checks (by decide +kernel)
theorem marginK_14508 : BoxMarginAt BoxTrial.VBox14508.target (floorOfK 4000 14508 BoxTrial.VBox14508.target) :=
  boxMarginAt_mono marginAt_14508 (by decide +kernel)
open private BoxTrial.VBox14512.whole_ok BoxTrial.VBox14512.node_checks BoxTrial.VBox14512.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14512
/-- archive line 14512: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14512 : BoxMarginAt BoxTrial.VBox14512.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14512.whole_ok BoxTrial.VBox14512.node_checks (by decide +kernel)
theorem marginK_14512 : BoxMarginAt BoxTrial.VBox14512.target (floorOfK 4000 14512 BoxTrial.VBox14512.target) :=
  boxMarginAt_mono marginAt_14512 (by decide +kernel)
open private BoxTrial.VBox14513.whole_ok BoxTrial.VBox14513.node_checks BoxTrial.VBox14513.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14513
/-- archive line 14513: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14513 : BoxMarginAt BoxTrial.VBox14513.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14513.whole_ok BoxTrial.VBox14513.node_checks (by decide +kernel)
theorem marginK_14513 : BoxMarginAt BoxTrial.VBox14513.target (floorOfK 4000 14513 BoxTrial.VBox14513.target) :=
  boxMarginAt_mono marginAt_14513 (by decide +kernel)
open private BoxTrial.VBox14515.whole_ok BoxTrial.VBox14515.node_checks BoxTrial.VBox14515.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14515
/-- archive line 14515: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14515 : BoxMarginAt BoxTrial.VBox14515.target (27/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14515.whole_ok BoxTrial.VBox14515.node_checks (by decide +kernel)
theorem marginK_14515 : BoxMarginAt BoxTrial.VBox14515.target (floorOfK 4000 14515 BoxTrial.VBox14515.target) :=
  boxMarginAt_mono marginAt_14515 (by decide +kernel)
open private BoxTrial.VBox14516.whole_ok BoxTrial.VBox14516.node_checks BoxTrial.VBox14516.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14516
/-- archive line 14516: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14516 : BoxMarginAt BoxTrial.VBox14516.target (11/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14516.whole_ok BoxTrial.VBox14516.node_checks (by decide +kernel)
theorem marginK_14516 : BoxMarginAt BoxTrial.VBox14516.target (floorOfK 4000 14516 BoxTrial.VBox14516.target) :=
  boxMarginAt_mono marginAt_14516 (by decide +kernel)
open private BoxTrial.VBox14520.whole_ok BoxTrial.VBox14520.node_checks BoxTrial.VBox14520.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14520
/-- archive line 14520: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14520 : BoxMarginAt BoxTrial.VBox14520.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14520.whole_ok BoxTrial.VBox14520.node_checks (by decide +kernel)
theorem marginK_14520 : BoxMarginAt BoxTrial.VBox14520.target (floorOfK 4000 14520 BoxTrial.VBox14520.target) :=
  boxMarginAt_mono marginAt_14520 (by decide +kernel)
open private BoxTrial.VBox14521.whole_ok BoxTrial.VBox14521.node_checks BoxTrial.VBox14521.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14521
/-- archive line 14521: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14521 : BoxMarginAt BoxTrial.VBox14521.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14521.whole_ok BoxTrial.VBox14521.node_checks (by decide +kernel)
theorem marginK_14521 : BoxMarginAt BoxTrial.VBox14521.target (floorOfK 4000 14521 BoxTrial.VBox14521.target) :=
  boxMarginAt_mono marginAt_14521 (by decide +kernel)
open private BoxTrial.VBox14523.whole_ok BoxTrial.VBox14523.node_checks BoxTrial.VBox14523.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14523
/-- archive line 14523: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14523 : BoxMarginAt BoxTrial.VBox14523.target (17/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14523.whole_ok BoxTrial.VBox14523.node_checks (by decide +kernel)
theorem marginK_14523 : BoxMarginAt BoxTrial.VBox14523.target (floorOfK 4000 14523 BoxTrial.VBox14523.target) :=
  boxMarginAt_mono marginAt_14523 (by decide +kernel)
open private BoxTrial.VBox14524.whole_ok BoxTrial.VBox14524.node_checks BoxTrial.VBox14524.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14524
/-- archive line 14524: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14524 : BoxMarginAt BoxTrial.VBox14524.target (9/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14524.whole_ok BoxTrial.VBox14524.node_checks (by decide +kernel)
theorem marginK_14524 : BoxMarginAt BoxTrial.VBox14524.target (floorOfK 4000 14524 BoxTrial.VBox14524.target) :=
  boxMarginAt_mono marginAt_14524 (by decide +kernel)
open private BoxTrial.VBox14527.whole_ok BoxTrial.VBox14527.node_checks BoxTrial.VBox14527.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14527
/-- archive line 14527: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14527 : BoxMarginAt BoxTrial.VBox14527.target (3/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox14527.whole_ok BoxTrial.VBox14527.node_checks (by decide +kernel)
theorem marginK_14527 : BoxMarginAt BoxTrial.VBox14527.target (floorOfK 4000 14527 BoxTrial.VBox14527.target) :=
  boxMarginAt_mono marginAt_14527 (by decide +kernel)
open private BoxTrial.VBox14528.whole_ok BoxTrial.VBox14528.node_checks BoxTrial.VBox14528.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14528
/-- archive line 14528: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14528 : BoxMarginAt BoxTrial.VBox14528.target (1/2000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14528.whole_ok BoxTrial.VBox14528.node_checks (by decide +kernel)
theorem marginK_14528 : BoxMarginAt BoxTrial.VBox14528.target (floorOfK 4000 14528 BoxTrial.VBox14528.target) :=
  boxMarginAt_mono marginAt_14528 (by decide +kernel)
open private BoxTrial.VBox14530.whole_ok BoxTrial.VBox14530.node_checks BoxTrial.VBox14530.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14530
/-- archive line 14530: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14530 : BoxMarginAt BoxTrial.VBox14530.target (41/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14530.whole_ok BoxTrial.VBox14530.node_checks (by decide +kernel)
theorem marginK_14530 : BoxMarginAt BoxTrial.VBox14530.target (floorOfK 4000 14530 BoxTrial.VBox14530.target) :=
  boxMarginAt_mono marginAt_14530 (by decide +kernel)
open private BoxTrial.VBox14531.whole_ok BoxTrial.VBox14531.node_checks BoxTrial.VBox14531.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14531
/-- archive line 14531: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14531 : BoxMarginAt BoxTrial.VBox14531.target (43/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14531.whole_ok BoxTrial.VBox14531.node_checks (by decide +kernel)
theorem marginK_14531 : BoxMarginAt BoxTrial.VBox14531.target (floorOfK 4000 14531 BoxTrial.VBox14531.target) :=
  boxMarginAt_mono marginAt_14531 (by decide +kernel)
open private BoxTrial.VBox14539.whole_ok BoxTrial.VBox14539.node_checks BoxTrial.VBox14539.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14539
/-- archive line 14539: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14539 : BoxMarginAt BoxTrial.VBox14539.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14539.whole_ok BoxTrial.VBox14539.node_checks (by decide +kernel)
theorem marginK_14539 : BoxMarginAt BoxTrial.VBox14539.target (floorOfK 4000 14539 BoxTrial.VBox14539.target) :=
  boxMarginAt_mono marginAt_14539 (by decide +kernel)
open private BoxTrial.VBox14540.whole_ok BoxTrial.VBox14540.node_checks BoxTrial.VBox14540.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14540
/-- archive line 14540: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14540 : BoxMarginAt BoxTrial.VBox14540.target (3/5000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14540.whole_ok BoxTrial.VBox14540.node_checks (by decide +kernel)
theorem marginK_14540 : BoxMarginAt BoxTrial.VBox14540.target (floorOfK 4000 14540 BoxTrial.VBox14540.target) :=
  boxMarginAt_mono marginAt_14540 (by decide +kernel)
open private BoxTrial.VBox14542.whole_ok BoxTrial.VBox14542.node_checks BoxTrial.VBox14542.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14542
/-- archive line 14542: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14542 : BoxMarginAt BoxTrial.VBox14542.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14542.whole_ok BoxTrial.VBox14542.node_checks (by decide +kernel)
theorem marginK_14542 : BoxMarginAt BoxTrial.VBox14542.target (floorOfK 4000 14542 BoxTrial.VBox14542.target) :=
  boxMarginAt_mono marginAt_14542 (by decide +kernel)
open private BoxTrial.VBox14543.whole_ok BoxTrial.VBox14543.node_checks BoxTrial.VBox14543.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14543
/-- archive line 14543: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14543 : BoxMarginAt BoxTrial.VBox14543.target (13/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14543.whole_ok BoxTrial.VBox14543.node_checks (by decide +kernel)
theorem marginK_14543 : BoxMarginAt BoxTrial.VBox14543.target (floorOfK 4000 14543 BoxTrial.VBox14543.target) :=
  boxMarginAt_mono marginAt_14543 (by decide +kernel)
open private BoxTrial.VBox14546.whole_ok BoxTrial.VBox14546.node_checks BoxTrial.VBox14546.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14546
/-- archive line 14546: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14546 : BoxMarginAt BoxTrial.VBox14546.target (21/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14546.whole_ok BoxTrial.VBox14546.node_checks (by decide +kernel)
theorem marginK_14546 : BoxMarginAt BoxTrial.VBox14546.target (floorOfK 4000 14546 BoxTrial.VBox14546.target) :=
  boxMarginAt_mono marginAt_14546 (by decide +kernel)
open private BoxTrial.VBox14547.whole_ok BoxTrial.VBox14547.node_checks BoxTrial.VBox14547.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14547
/-- archive line 14547: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14547 : BoxMarginAt BoxTrial.VBox14547.target (87/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14547.whole_ok BoxTrial.VBox14547.node_checks (by decide +kernel)
theorem marginK_14547 : BoxMarginAt BoxTrial.VBox14547.target (floorOfK 4000 14547 BoxTrial.VBox14547.target) :=
  boxMarginAt_mono marginAt_14547 (by decide +kernel)
open private BoxTrial.VBox14550.whole_ok BoxTrial.VBox14550.node_checks BoxTrial.VBox14550.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14550
/-- archive line 14550: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14550 : BoxMarginAt BoxTrial.VBox14550.target (31/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14550.whole_ok BoxTrial.VBox14550.node_checks (by decide +kernel)
theorem marginK_14550 : BoxMarginAt BoxTrial.VBox14550.target (floorOfK 4000 14550 BoxTrial.VBox14550.target) :=
  boxMarginAt_mono marginAt_14550 (by decide +kernel)
open private BoxTrial.VBox14551.whole_ok BoxTrial.VBox14551.node_checks BoxTrial.VBox14551.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14551
/-- archive line 14551: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14551 : BoxMarginAt BoxTrial.VBox14551.target (2/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14551.whole_ok BoxTrial.VBox14551.node_checks (by decide +kernel)
theorem marginK_14551 : BoxMarginAt BoxTrial.VBox14551.target (floorOfK 4000 14551 BoxTrial.VBox14551.target) :=
  boxMarginAt_mono marginAt_14551 (by decide +kernel)
open private BoxTrial.VBox14553.whole_ok BoxTrial.VBox14553.node_checks BoxTrial.VBox14553.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14553
/-- archive line 14553: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14553 : BoxMarginAt BoxTrial.VBox14553.target (67/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14553.whole_ok BoxTrial.VBox14553.node_checks (by decide +kernel)
theorem marginK_14553 : BoxMarginAt BoxTrial.VBox14553.target (floorOfK 4000 14553 BoxTrial.VBox14553.target) :=
  boxMarginAt_mono marginAt_14553 (by decide +kernel)
open private BoxTrial.VBox14554.whole_ok BoxTrial.VBox14554.node_checks BoxTrial.VBox14554.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14554
/-- archive line 14554: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14554 : BoxMarginAt BoxTrial.VBox14554.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14554.whole_ok BoxTrial.VBox14554.node_checks (by decide +kernel)
theorem marginK_14554 : BoxMarginAt BoxTrial.VBox14554.target (floorOfK 4000 14554 BoxTrial.VBox14554.target) :=
  boxMarginAt_mono marginAt_14554 (by decide +kernel)
open private BoxTrial.VBox14560.whole_ok BoxTrial.VBox14560.node_checks BoxTrial.VBox14560.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14560
/-- archive line 14560: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14560 : BoxMarginAt BoxTrial.VBox14560.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14560.whole_ok BoxTrial.VBox14560.node_checks (by decide +kernel)
theorem marginK_14560 : BoxMarginAt BoxTrial.VBox14560.target (floorOfK 4000 14560 BoxTrial.VBox14560.target) :=
  boxMarginAt_mono marginAt_14560 (by decide +kernel)
open private BoxTrial.VBox14561.whole_ok BoxTrial.VBox14561.node_checks BoxTrial.VBox14561.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14561
/-- archive line 14561: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14561 : BoxMarginAt BoxTrial.VBox14561.target (69/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14561.whole_ok BoxTrial.VBox14561.node_checks (by decide +kernel)
theorem marginK_14561 : BoxMarginAt BoxTrial.VBox14561.target (floorOfK 4000 14561 BoxTrial.VBox14561.target) :=
  boxMarginAt_mono marginAt_14561 (by decide +kernel)
open private BoxTrial.VBox14563.whole_ok BoxTrial.VBox14563.node_checks BoxTrial.VBox14563.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14563
/-- archive line 14563: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14563 : BoxMarginAt BoxTrial.VBox14563.target (41/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14563.whole_ok BoxTrial.VBox14563.node_checks (by decide +kernel)
theorem marginK_14563 : BoxMarginAt BoxTrial.VBox14563.target (floorOfK 4000 14563 BoxTrial.VBox14563.target) :=
  boxMarginAt_mono marginAt_14563 (by decide +kernel)
open private BoxTrial.VBox14564.whole_ok BoxTrial.VBox14564.node_checks BoxTrial.VBox14564.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14564
/-- archive line 14564: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14564 : BoxMarginAt BoxTrial.VBox14564.target (73/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14564.whole_ok BoxTrial.VBox14564.node_checks (by decide +kernel)
theorem marginK_14564 : BoxMarginAt BoxTrial.VBox14564.target (floorOfK 4000 14564 BoxTrial.VBox14564.target) :=
  boxMarginAt_mono marginAt_14564 (by decide +kernel)
open private BoxTrial.VBox14567.whole_ok BoxTrial.VBox14567.node_checks BoxTrial.VBox14567.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14567
/-- archive line 14567: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14567 : BoxMarginAt BoxTrial.VBox14567.target (89/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14567.whole_ok BoxTrial.VBox14567.node_checks (by decide +kernel)
theorem marginK_14567 : BoxMarginAt BoxTrial.VBox14567.target (floorOfK 4000 14567 BoxTrial.VBox14567.target) :=
  boxMarginAt_mono marginAt_14567 (by decide +kernel)
open private BoxTrial.VBox14568.whole_ok BoxTrial.VBox14568.node_checks BoxTrial.VBox14568.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14568
/-- archive line 14568: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14568 : BoxMarginAt BoxTrial.VBox14568.target (23/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14568.whole_ok BoxTrial.VBox14568.node_checks (by decide +kernel)
theorem marginK_14568 : BoxMarginAt BoxTrial.VBox14568.target (floorOfK 4000 14568 BoxTrial.VBox14568.target) :=
  boxMarginAt_mono marginAt_14568 (by decide +kernel)
open private BoxTrial.VBox14571.whole_ok BoxTrial.VBox14571.node_checks BoxTrial.VBox14571.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14571
/-- archive line 14571: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14571 : BoxMarginAt BoxTrial.VBox14571.target (9/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox14571.whole_ok BoxTrial.VBox14571.node_checks (by decide +kernel)
theorem marginK_14571 : BoxMarginAt BoxTrial.VBox14571.target (floorOfK 4000 14571 BoxTrial.VBox14571.target) :=
  boxMarginAt_mono marginAt_14571 (by decide +kernel)
open private BoxTrial.VBox14572.whole_ok BoxTrial.VBox14572.node_checks BoxTrial.VBox14572.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14572
/-- archive line 14572: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14572 : BoxMarginAt BoxTrial.VBox14572.target (37/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14572.whole_ok BoxTrial.VBox14572.node_checks (by decide +kernel)
theorem marginK_14572 : BoxMarginAt BoxTrial.VBox14572.target (floorOfK 4000 14572 BoxTrial.VBox14572.target) :=
  boxMarginAt_mono marginAt_14572 (by decide +kernel)
open private BoxTrial.VBox14574.whole_ok BoxTrial.VBox14574.node_checks BoxTrial.VBox14574.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14574
/-- archive line 14574: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14574 : BoxMarginAt BoxTrial.VBox14574.target (19/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14574.whole_ok BoxTrial.VBox14574.node_checks (by decide +kernel)
theorem marginK_14574 : BoxMarginAt BoxTrial.VBox14574.target (floorOfK 4000 14574 BoxTrial.VBox14574.target) :=
  boxMarginAt_mono marginAt_14574 (by decide +kernel)
open private BoxTrial.VBox14575.whole_ok BoxTrial.VBox14575.node_checks BoxTrial.VBox14575.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14575
/-- archive line 14575: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14575 : BoxMarginAt BoxTrial.VBox14575.target (79/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14575.whole_ok BoxTrial.VBox14575.node_checks (by decide +kernel)
theorem marginK_14575 : BoxMarginAt BoxTrial.VBox14575.target (floorOfK 4000 14575 BoxTrial.VBox14575.target) :=
  boxMarginAt_mono marginAt_14575 (by decide +kernel)
open private BoxTrial.VBox14581.whole_ok BoxTrial.VBox14581.node_checks BoxTrial.VBox14581.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14581
/-- archive line 14581: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14581 : BoxMarginAt BoxTrial.VBox14581.target (37/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14581.whole_ok BoxTrial.VBox14581.node_checks (by decide +kernel)
theorem marginK_14581 : BoxMarginAt BoxTrial.VBox14581.target (floorOfK 4000 14581 BoxTrial.VBox14581.target) :=
  boxMarginAt_mono marginAt_14581 (by decide +kernel)
open private BoxTrial.VBox14583.whole_ok BoxTrial.VBox14583.node_checks BoxTrial.VBox14583.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14583
/-- archive line 14583: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14583 : BoxMarginAt BoxTrial.VBox14583.target (13/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14583.whole_ok BoxTrial.VBox14583.node_checks (by decide +kernel)
theorem marginK_14583 : BoxMarginAt BoxTrial.VBox14583.target (floorOfK 4000 14583 BoxTrial.VBox14583.target) :=
  boxMarginAt_mono marginAt_14583 (by decide +kernel)
open private BoxTrial.VBox14584.whole_ok BoxTrial.VBox14584.node_checks BoxTrial.VBox14584.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14584
/-- archive line 14584: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14584 : BoxMarginAt BoxTrial.VBox14584.target (21/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14584.whole_ok BoxTrial.VBox14584.node_checks (by decide +kernel)
theorem marginK_14584 : BoxMarginAt BoxTrial.VBox14584.target (floorOfK 4000 14584 BoxTrial.VBox14584.target) :=
  boxMarginAt_mono marginAt_14584 (by decide +kernel)
open private BoxTrial.VBox14586.whole_ok BoxTrial.VBox14586.node_checks BoxTrial.VBox14586.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14586
/-- archive line 14586: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14586 : BoxMarginAt BoxTrial.VBox14586.target (9/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14586.whole_ok BoxTrial.VBox14586.node_checks (by decide +kernel)
theorem marginK_14586 : BoxMarginAt BoxTrial.VBox14586.target (floorOfK 4000 14586 BoxTrial.VBox14586.target) :=
  boxMarginAt_mono marginAt_14586 (by decide +kernel)
open private BoxTrial.VBox14588.whole_ok BoxTrial.VBox14588.node_checks BoxTrial.VBox14588.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14588
/-- archive line 14588: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14588 : BoxMarginAt BoxTrial.VBox14588.target (29/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14588.whole_ok BoxTrial.VBox14588.node_checks (by decide +kernel)
theorem marginK_14588 : BoxMarginAt BoxTrial.VBox14588.target (floorOfK 4000 14588 BoxTrial.VBox14588.target) :=
  boxMarginAt_mono marginAt_14588 (by decide +kernel)
open private BoxTrial.VBox14589.whole_ok BoxTrial.VBox14589.node_checks BoxTrial.VBox14589.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14589
/-- archive line 14589: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14589 : BoxMarginAt BoxTrial.VBox14589.target (49/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14589.whole_ok BoxTrial.VBox14589.node_checks (by decide +kernel)
theorem marginK_14589 : BoxMarginAt BoxTrial.VBox14589.target (floorOfK 4000 14589 BoxTrial.VBox14589.target) :=
  boxMarginAt_mono marginAt_14589 (by decide +kernel)
open private BoxTrial.VBox14593.whole_ok BoxTrial.VBox14593.node_checks BoxTrial.VBox14593.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14593
/-- archive line 14593: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14593 : BoxMarginAt BoxTrial.VBox14593.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox14593.whole_ok BoxTrial.VBox14593.node_checks (by decide +kernel)
theorem marginK_14593 : BoxMarginAt BoxTrial.VBox14593.target (floorOfK 4000 14593 BoxTrial.VBox14593.target) :=
  boxMarginAt_mono marginAt_14593 (by decide +kernel)
open private BoxTrial.VBox14594.whole_ok BoxTrial.VBox14594.node_checks BoxTrial.VBox14594.lower from PerBoxGainProof.Enclosures.ValueBoxes.R14.VBox14594
/-- archive line 14594: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_14594 : BoxMarginAt BoxTrial.VBox14594.target (1/3125 : ℚ) :=
  valueMarginAt BoxTrial.VBox14594.whole_ok BoxTrial.VBox14594.node_checks (by decide +kernel)
theorem marginK_14594 : BoxMarginAt BoxTrial.VBox14594.target (floorOfK 4000 14594 BoxTrial.VBox14594.target) :=
  boxMarginAt_mono marginAt_14594 (by decide +kernel)
end BoxTrial.VAt_c097
