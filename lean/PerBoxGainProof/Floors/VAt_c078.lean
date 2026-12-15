import PerBoxGainProof.Enclosures.Library.PerBoxAt
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11576
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11578
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11580
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11581
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11584
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11586
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11587
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11590
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11591
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11594
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11595
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11597
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11603
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11604
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11607
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11613
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11621
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11622
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11624
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11633
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11634
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11636
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11638
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11639
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11642
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11643
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11646
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11647
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11649
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11650
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11655
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11656
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11659
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11660
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11663
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11667
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11668
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11670
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11671
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11674
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11681
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11682
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11684
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11685
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11696
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11697
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11699
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11706
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11708
import PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11710
namespace BoxTrial.VAt_c078
open SphericalLogEnergy SphericalLogEnergy.Sector Smale7.Fast.Profile.Frozen BoxTrial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
open private BoxTrial.VBox11576.whole_ok BoxTrial.VBox11576.node_checks BoxTrial.VBox11576.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11576
/-- archive line 11576: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11576 : BoxMarginAt BoxTrial.VBox11576.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11576.whole_ok BoxTrial.VBox11576.node_checks (by decide +kernel)
theorem marginK_11576 : BoxMarginAt BoxTrial.VBox11576.target (floorOfK 4000 11576 BoxTrial.VBox11576.target) :=
  boxMarginAt_mono marginAt_11576 (by decide +kernel)
open private BoxTrial.VBox11578.whole_ok BoxTrial.VBox11578.node_checks BoxTrial.VBox11578.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11578
/-- archive line 11578: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11578 : BoxMarginAt BoxTrial.VBox11578.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11578.whole_ok BoxTrial.VBox11578.node_checks (by decide +kernel)
theorem marginK_11578 : BoxMarginAt BoxTrial.VBox11578.target (floorOfK 4000 11578 BoxTrial.VBox11578.target) :=
  boxMarginAt_mono marginAt_11578 (by decide +kernel)
open private BoxTrial.VBox11580.whole_ok BoxTrial.VBox11580.node_checks BoxTrial.VBox11580.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11580
/-- archive line 11580: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11580 : BoxMarginAt BoxTrial.VBox11580.target (29/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11580.whole_ok BoxTrial.VBox11580.node_checks (by decide +kernel)
theorem marginK_11580 : BoxMarginAt BoxTrial.VBox11580.target (floorOfK 4000 11580 BoxTrial.VBox11580.target) :=
  boxMarginAt_mono marginAt_11580 (by decide +kernel)
open private BoxTrial.VBox11581.whole_ok BoxTrial.VBox11581.node_checks BoxTrial.VBox11581.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11581
/-- archive line 11581: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11581 : BoxMarginAt BoxTrial.VBox11581.target (13/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11581.whole_ok BoxTrial.VBox11581.node_checks (by decide +kernel)
theorem marginK_11581 : BoxMarginAt BoxTrial.VBox11581.target (floorOfK 4000 11581 BoxTrial.VBox11581.target) :=
  boxMarginAt_mono marginAt_11581 (by decide +kernel)
open private BoxTrial.VBox11584.whole_ok BoxTrial.VBox11584.node_checks BoxTrial.VBox11584.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11584
/-- archive line 11584: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11584 : BoxMarginAt BoxTrial.VBox11584.target (3/20000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11584.whole_ok BoxTrial.VBox11584.node_checks (by decide +kernel)
theorem marginK_11584 : BoxMarginAt BoxTrial.VBox11584.target (floorOfK 4000 11584 BoxTrial.VBox11584.target) :=
  boxMarginAt_mono marginAt_11584 (by decide +kernel)
open private BoxTrial.VBox11586.whole_ok BoxTrial.VBox11586.node_checks BoxTrial.VBox11586.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11586
/-- archive line 11586: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11586 : BoxMarginAt BoxTrial.VBox11586.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11586.whole_ok BoxTrial.VBox11586.node_checks (by decide +kernel)
theorem marginK_11586 : BoxMarginAt BoxTrial.VBox11586.target (floorOfK 4000 11586 BoxTrial.VBox11586.target) :=
  boxMarginAt_mono marginAt_11586 (by decide +kernel)
open private BoxTrial.VBox11587.whole_ok BoxTrial.VBox11587.node_checks BoxTrial.VBox11587.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11587
/-- archive line 11587: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11587 : BoxMarginAt BoxTrial.VBox11587.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11587.whole_ok BoxTrial.VBox11587.node_checks (by decide +kernel)
theorem marginK_11587 : BoxMarginAt BoxTrial.VBox11587.target (floorOfK 4000 11587 BoxTrial.VBox11587.target) :=
  boxMarginAt_mono marginAt_11587 (by decide +kernel)
open private BoxTrial.VBox11590.whole_ok BoxTrial.VBox11590.node_checks BoxTrial.VBox11590.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11590
/-- archive line 11590: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11590 : BoxMarginAt BoxTrial.VBox11590.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11590.whole_ok BoxTrial.VBox11590.node_checks (by decide +kernel)
theorem marginK_11590 : BoxMarginAt BoxTrial.VBox11590.target (floorOfK 4000 11590 BoxTrial.VBox11590.target) :=
  boxMarginAt_mono marginAt_11590 (by decide +kernel)
open private BoxTrial.VBox11591.whole_ok BoxTrial.VBox11591.node_checks BoxTrial.VBox11591.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11591
/-- archive line 11591: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11591 : BoxMarginAt BoxTrial.VBox11591.target (1/6250 : ℚ) :=
  valueMarginAt BoxTrial.VBox11591.whole_ok BoxTrial.VBox11591.node_checks (by decide +kernel)
theorem marginK_11591 : BoxMarginAt BoxTrial.VBox11591.target (floorOfK 4000 11591 BoxTrial.VBox11591.target) :=
  boxMarginAt_mono marginAt_11591 (by decide +kernel)
open private BoxTrial.VBox11594.whole_ok BoxTrial.VBox11594.node_checks BoxTrial.VBox11594.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11594
/-- archive line 11594: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11594 : BoxMarginAt BoxTrial.VBox11594.target (1/4000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11594.whole_ok BoxTrial.VBox11594.node_checks (by decide +kernel)
theorem marginK_11594 : BoxMarginAt BoxTrial.VBox11594.target (floorOfK 4000 11594 BoxTrial.VBox11594.target) :=
  boxMarginAt_mono marginAt_11594 (by decide +kernel)
open private BoxTrial.VBox11595.whole_ok BoxTrial.VBox11595.node_checks BoxTrial.VBox11595.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11595
/-- archive line 11595: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11595 : BoxMarginAt BoxTrial.VBox11595.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11595.whole_ok BoxTrial.VBox11595.node_checks (by decide +kernel)
theorem marginK_11595 : BoxMarginAt BoxTrial.VBox11595.target (floorOfK 4000 11595 BoxTrial.VBox11595.target) :=
  boxMarginAt_mono marginAt_11595 (by decide +kernel)
open private BoxTrial.VBox11597.whole_ok BoxTrial.VBox11597.node_checks BoxTrial.VBox11597.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11597
/-- archive line 11597: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11597 : BoxMarginAt BoxTrial.VBox11597.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11597.whole_ok BoxTrial.VBox11597.node_checks (by decide +kernel)
theorem marginK_11597 : BoxMarginAt BoxTrial.VBox11597.target (floorOfK 4000 11597 BoxTrial.VBox11597.target) :=
  boxMarginAt_mono marginAt_11597 (by decide +kernel)
open private BoxTrial.VBox11603.whole_ok BoxTrial.VBox11603.node_checks BoxTrial.VBox11603.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11603
/-- archive line 11603: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11603 : BoxMarginAt BoxTrial.VBox11603.target (21/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11603.whole_ok BoxTrial.VBox11603.node_checks (by decide +kernel)
theorem marginK_11603 : BoxMarginAt BoxTrial.VBox11603.target (floorOfK 4000 11603 BoxTrial.VBox11603.target) :=
  boxMarginAt_mono marginAt_11603 (by decide +kernel)
open private BoxTrial.VBox11604.whole_ok BoxTrial.VBox11604.node_checks BoxTrial.VBox11604.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11604
/-- archive line 11604: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11604 : BoxMarginAt BoxTrial.VBox11604.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11604.whole_ok BoxTrial.VBox11604.node_checks (by decide +kernel)
theorem marginK_11604 : BoxMarginAt BoxTrial.VBox11604.target (floorOfK 4000 11604 BoxTrial.VBox11604.target) :=
  boxMarginAt_mono marginAt_11604 (by decide +kernel)
open private BoxTrial.VBox11607.whole_ok BoxTrial.VBox11607.node_checks BoxTrial.VBox11607.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11607
/-- archive line 11607: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11607 : BoxMarginAt BoxTrial.VBox11607.target (7/25000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11607.whole_ok BoxTrial.VBox11607.node_checks (by decide +kernel)
theorem marginK_11607 : BoxMarginAt BoxTrial.VBox11607.target (floorOfK 4000 11607 BoxTrial.VBox11607.target) :=
  boxMarginAt_mono marginAt_11607 (by decide +kernel)
open private BoxTrial.VBox11613.whole_ok BoxTrial.VBox11613.node_checks BoxTrial.VBox11613.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11613
/-- archive line 11613: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11613 : BoxMarginAt BoxTrial.VBox11613.target (3/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11613.whole_ok BoxTrial.VBox11613.node_checks (by decide +kernel)
theorem marginK_11613 : BoxMarginAt BoxTrial.VBox11613.target (floorOfK 4000 11613 BoxTrial.VBox11613.target) :=
  boxMarginAt_mono marginAt_11613 (by decide +kernel)
open private BoxTrial.VBox11621.whole_ok BoxTrial.VBox11621.node_checks BoxTrial.VBox11621.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11621
/-- archive line 11621: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11621 : BoxMarginAt BoxTrial.VBox11621.target (23/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11621.whole_ok BoxTrial.VBox11621.node_checks (by decide +kernel)
theorem marginK_11621 : BoxMarginAt BoxTrial.VBox11621.target (floorOfK 4000 11621 BoxTrial.VBox11621.target) :=
  boxMarginAt_mono marginAt_11621 (by decide +kernel)
open private BoxTrial.VBox11622.whole_ok BoxTrial.VBox11622.node_checks BoxTrial.VBox11622.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11622
/-- archive line 11622: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11622 : BoxMarginAt BoxTrial.VBox11622.target (11/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11622.whole_ok BoxTrial.VBox11622.node_checks (by decide +kernel)
theorem marginK_11622 : BoxMarginAt BoxTrial.VBox11622.target (floorOfK 4000 11622 BoxTrial.VBox11622.target) :=
  boxMarginAt_mono marginAt_11622 (by decide +kernel)
open private BoxTrial.VBox11624.whole_ok BoxTrial.VBox11624.node_checks BoxTrial.VBox11624.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11624
/-- archive line 11624: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11624 : BoxMarginAt BoxTrial.VBox11624.target (9/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11624.whole_ok BoxTrial.VBox11624.node_checks (by decide +kernel)
theorem marginK_11624 : BoxMarginAt BoxTrial.VBox11624.target (floorOfK 4000 11624 BoxTrial.VBox11624.target) :=
  boxMarginAt_mono marginAt_11624 (by decide +kernel)
open private BoxTrial.VBox11633.whole_ok BoxTrial.VBox11633.node_checks BoxTrial.VBox11633.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11633
/-- archive line 11633: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11633 : BoxMarginAt BoxTrial.VBox11633.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11633.whole_ok BoxTrial.VBox11633.node_checks (by decide +kernel)
theorem marginK_11633 : BoxMarginAt BoxTrial.VBox11633.target (floorOfK 4000 11633 BoxTrial.VBox11633.target) :=
  boxMarginAt_mono marginAt_11633 (by decide +kernel)
open private BoxTrial.VBox11634.whole_ok BoxTrial.VBox11634.node_checks BoxTrial.VBox11634.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11634
/-- archive line 11634: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11634 : BoxMarginAt BoxTrial.VBox11634.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11634.whole_ok BoxTrial.VBox11634.node_checks (by decide +kernel)
theorem marginK_11634 : BoxMarginAt BoxTrial.VBox11634.target (floorOfK 4000 11634 BoxTrial.VBox11634.target) :=
  boxMarginAt_mono marginAt_11634 (by decide +kernel)
open private BoxTrial.VBox11636.whole_ok BoxTrial.VBox11636.node_checks BoxTrial.VBox11636.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11636
/-- archive line 11636: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11636 : BoxMarginAt BoxTrial.VBox11636.target (63/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11636.whole_ok BoxTrial.VBox11636.node_checks (by decide +kernel)
theorem marginK_11636 : BoxMarginAt BoxTrial.VBox11636.target (floorOfK 4000 11636 BoxTrial.VBox11636.target) :=
  boxMarginAt_mono marginAt_11636 (by decide +kernel)
open private BoxTrial.VBox11638.whole_ok BoxTrial.VBox11638.node_checks BoxTrial.VBox11638.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11638
/-- archive line 11638: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11638 : BoxMarginAt BoxTrial.VBox11638.target (13/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11638.whole_ok BoxTrial.VBox11638.node_checks (by decide +kernel)
theorem marginK_11638 : BoxMarginAt BoxTrial.VBox11638.target (floorOfK 4000 11638 BoxTrial.VBox11638.target) :=
  boxMarginAt_mono marginAt_11638 (by decide +kernel)
open private BoxTrial.VBox11639.whole_ok BoxTrial.VBox11639.node_checks BoxTrial.VBox11639.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11639
/-- archive line 11639: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11639 : BoxMarginAt BoxTrial.VBox11639.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11639.whole_ok BoxTrial.VBox11639.node_checks (by decide +kernel)
theorem marginK_11639 : BoxMarginAt BoxTrial.VBox11639.target (floorOfK 4000 11639 BoxTrial.VBox11639.target) :=
  boxMarginAt_mono marginAt_11639 (by decide +kernel)
open private BoxTrial.VBox11642.whole_ok BoxTrial.VBox11642.node_checks BoxTrial.VBox11642.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11642
/-- archive line 11642: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11642 : BoxMarginAt BoxTrial.VBox11642.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11642.whole_ok BoxTrial.VBox11642.node_checks (by decide +kernel)
theorem marginK_11642 : BoxMarginAt BoxTrial.VBox11642.target (floorOfK 4000 11642 BoxTrial.VBox11642.target) :=
  boxMarginAt_mono marginAt_11642 (by decide +kernel)
open private BoxTrial.VBox11643.whole_ok BoxTrial.VBox11643.node_checks BoxTrial.VBox11643.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11643
/-- archive line 11643: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11643 : BoxMarginAt BoxTrial.VBox11643.target (17/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11643.whole_ok BoxTrial.VBox11643.node_checks (by decide +kernel)
theorem marginK_11643 : BoxMarginAt BoxTrial.VBox11643.target (floorOfK 4000 11643 BoxTrial.VBox11643.target) :=
  boxMarginAt_mono marginAt_11643 (by decide +kernel)
open private BoxTrial.VBox11646.whole_ok BoxTrial.VBox11646.node_checks BoxTrial.VBox11646.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11646
/-- archive line 11646: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11646 : BoxMarginAt BoxTrial.VBox11646.target (77/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11646.whole_ok BoxTrial.VBox11646.node_checks (by decide +kernel)
theorem marginK_11646 : BoxMarginAt BoxTrial.VBox11646.target (floorOfK 4000 11646 BoxTrial.VBox11646.target) :=
  boxMarginAt_mono marginAt_11646 (by decide +kernel)
open private BoxTrial.VBox11647.whole_ok BoxTrial.VBox11647.node_checks BoxTrial.VBox11647.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11647
/-- archive line 11647: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11647 : BoxMarginAt BoxTrial.VBox11647.target (23/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11647.whole_ok BoxTrial.VBox11647.node_checks (by decide +kernel)
theorem marginK_11647 : BoxMarginAt BoxTrial.VBox11647.target (floorOfK 4000 11647 BoxTrial.VBox11647.target) :=
  boxMarginAt_mono marginAt_11647 (by decide +kernel)
open private BoxTrial.VBox11649.whole_ok BoxTrial.VBox11649.node_checks BoxTrial.VBox11649.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11649
/-- archive line 11649: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11649 : BoxMarginAt BoxTrial.VBox11649.target (37/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11649.whole_ok BoxTrial.VBox11649.node_checks (by decide +kernel)
theorem marginK_11649 : BoxMarginAt BoxTrial.VBox11649.target (floorOfK 4000 11649 BoxTrial.VBox11649.target) :=
  boxMarginAt_mono marginAt_11649 (by decide +kernel)
open private BoxTrial.VBox11650.whole_ok BoxTrial.VBox11650.node_checks BoxTrial.VBox11650.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11650
/-- archive line 11650: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11650 : BoxMarginAt BoxTrial.VBox11650.target (13/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11650.whole_ok BoxTrial.VBox11650.node_checks (by decide +kernel)
theorem marginK_11650 : BoxMarginAt BoxTrial.VBox11650.target (floorOfK 4000 11650 BoxTrial.VBox11650.target) :=
  boxMarginAt_mono marginAt_11650 (by decide +kernel)
open private BoxTrial.VBox11655.whole_ok BoxTrial.VBox11655.node_checks BoxTrial.VBox11655.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11655
/-- archive line 11655: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11655 : BoxMarginAt BoxTrial.VBox11655.target (13/250000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11655.whole_ok BoxTrial.VBox11655.node_checks (by decide +kernel)
theorem marginK_11655 : BoxMarginAt BoxTrial.VBox11655.target (floorOfK 4000 11655 BoxTrial.VBox11655.target) :=
  boxMarginAt_mono marginAt_11655 (by decide +kernel)
open private BoxTrial.VBox11656.whole_ok BoxTrial.VBox11656.node_checks BoxTrial.VBox11656.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11656
/-- archive line 11656: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11656 : BoxMarginAt BoxTrial.VBox11656.target (99/10000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11656.whole_ok BoxTrial.VBox11656.node_checks (by decide +kernel)
theorem marginK_11656 : BoxMarginAt BoxTrial.VBox11656.target (floorOfK 4000 11656 BoxTrial.VBox11656.target) :=
  boxMarginAt_mono marginAt_11656 (by decide +kernel)
open private BoxTrial.VBox11659.whole_ok BoxTrial.VBox11659.node_checks BoxTrial.VBox11659.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11659
/-- archive line 11659: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11659 : BoxMarginAt BoxTrial.VBox11659.target (41/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11659.whole_ok BoxTrial.VBox11659.node_checks (by decide +kernel)
theorem marginK_11659 : BoxMarginAt BoxTrial.VBox11659.target (floorOfK 4000 11659 BoxTrial.VBox11659.target) :=
  boxMarginAt_mono marginAt_11659 (by decide +kernel)
open private BoxTrial.VBox11660.whole_ok BoxTrial.VBox11660.node_checks BoxTrial.VBox11660.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11660
/-- archive line 11660: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11660 : BoxMarginAt BoxTrial.VBox11660.target (11/200000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11660.whole_ok BoxTrial.VBox11660.node_checks (by decide +kernel)
theorem marginK_11660 : BoxMarginAt BoxTrial.VBox11660.target (floorOfK 4000 11660 BoxTrial.VBox11660.target) :=
  boxMarginAt_mono marginAt_11660 (by decide +kernel)
open private BoxTrial.VBox11663.whole_ok BoxTrial.VBox11663.node_checks BoxTrial.VBox11663.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11663
/-- archive line 11663: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11663 : BoxMarginAt BoxTrial.VBox11663.target (1/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11663.whole_ok BoxTrial.VBox11663.node_checks (by decide +kernel)
theorem marginK_11663 : BoxMarginAt BoxTrial.VBox11663.target (floorOfK 4000 11663 BoxTrial.VBox11663.target) :=
  boxMarginAt_mono marginAt_11663 (by decide +kernel)
open private BoxTrial.VBox11667.whole_ok BoxTrial.VBox11667.node_checks BoxTrial.VBox11667.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11667
/-- archive line 11667: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11667 : BoxMarginAt BoxTrial.VBox11667.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11667.whole_ok BoxTrial.VBox11667.node_checks (by decide +kernel)
theorem marginK_11667 : BoxMarginAt BoxTrial.VBox11667.target (floorOfK 4000 11667 BoxTrial.VBox11667.target) :=
  boxMarginAt_mono marginAt_11667 (by decide +kernel)
open private BoxTrial.VBox11668.whole_ok BoxTrial.VBox11668.node_checks BoxTrial.VBox11668.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11668
/-- archive line 11668: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11668 : BoxMarginAt BoxTrial.VBox11668.target (7/50000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11668.whole_ok BoxTrial.VBox11668.node_checks (by decide +kernel)
theorem marginK_11668 : BoxMarginAt BoxTrial.VBox11668.target (floorOfK 4000 11668 BoxTrial.VBox11668.target) :=
  boxMarginAt_mono marginAt_11668 (by decide +kernel)
open private BoxTrial.VBox11670.whole_ok BoxTrial.VBox11670.node_checks BoxTrial.VBox11670.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11670
/-- archive line 11670: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11670 : BoxMarginAt BoxTrial.VBox11670.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11670.whole_ok BoxTrial.VBox11670.node_checks (by decide +kernel)
theorem marginK_11670 : BoxMarginAt BoxTrial.VBox11670.target (floorOfK 4000 11670 BoxTrial.VBox11670.target) :=
  boxMarginAt_mono marginAt_11670 (by decide +kernel)
open private BoxTrial.VBox11671.whole_ok BoxTrial.VBox11671.node_checks BoxTrial.VBox11671.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11671
/-- archive line 11671: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11671 : BoxMarginAt BoxTrial.VBox11671.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11671.whole_ok BoxTrial.VBox11671.node_checks (by decide +kernel)
theorem marginK_11671 : BoxMarginAt BoxTrial.VBox11671.target (floorOfK 4000 11671 BoxTrial.VBox11671.target) :=
  boxMarginAt_mono marginAt_11671 (by decide +kernel)
open private BoxTrial.VBox11674.whole_ok BoxTrial.VBox11674.node_checks BoxTrial.VBox11674.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11674
/-- archive line 11674: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11674 : BoxMarginAt BoxTrial.VBox11674.target (33/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11674.whole_ok BoxTrial.VBox11674.node_checks (by decide +kernel)
theorem marginK_11674 : BoxMarginAt BoxTrial.VBox11674.target (floorOfK 4000 11674 BoxTrial.VBox11674.target) :=
  boxMarginAt_mono marginAt_11674 (by decide +kernel)
open private BoxTrial.VBox11681.whole_ok BoxTrial.VBox11681.node_checks BoxTrial.VBox11681.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11681
/-- archive line 11681: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11681 : BoxMarginAt BoxTrial.VBox11681.target (51/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11681.whole_ok BoxTrial.VBox11681.node_checks (by decide +kernel)
theorem marginK_11681 : BoxMarginAt BoxTrial.VBox11681.target (floorOfK 4000 11681 BoxTrial.VBox11681.target) :=
  boxMarginAt_mono marginAt_11681 (by decide +kernel)
open private BoxTrial.VBox11682.whole_ok BoxTrial.VBox11682.node_checks BoxTrial.VBox11682.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11682
/-- archive line 11682: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11682 : BoxMarginAt BoxTrial.VBox11682.target (31/500000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11682.whole_ok BoxTrial.VBox11682.node_checks (by decide +kernel)
theorem marginK_11682 : BoxMarginAt BoxTrial.VBox11682.target (floorOfK 4000 11682 BoxTrial.VBox11682.target) :=
  boxMarginAt_mono marginAt_11682 (by decide +kernel)
open private BoxTrial.VBox11684.whole_ok BoxTrial.VBox11684.node_checks BoxTrial.VBox11684.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11684
/-- archive line 11684: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11684 : BoxMarginAt BoxTrial.VBox11684.target (1/62500 : ℚ) :=
  valueMarginAt BoxTrial.VBox11684.whole_ok BoxTrial.VBox11684.node_checks (by decide +kernel)
theorem marginK_11684 : BoxMarginAt BoxTrial.VBox11684.target (floorOfK 4000 11684 BoxTrial.VBox11684.target) :=
  boxMarginAt_mono marginAt_11684 (by decide +kernel)
open private BoxTrial.VBox11685.whole_ok BoxTrial.VBox11685.node_checks BoxTrial.VBox11685.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11685
/-- archive line 11685: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11685 : BoxMarginAt BoxTrial.VBox11685.target (29/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11685.whole_ok BoxTrial.VBox11685.node_checks (by decide +kernel)
theorem marginK_11685 : BoxMarginAt BoxTrial.VBox11685.target (floorOfK 4000 11685 BoxTrial.VBox11685.target) :=
  boxMarginAt_mono marginAt_11685 (by decide +kernel)
open private BoxTrial.VBox11696.whole_ok BoxTrial.VBox11696.node_checks BoxTrial.VBox11696.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11696
/-- archive line 11696: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11696 : BoxMarginAt BoxTrial.VBox11696.target (9/125000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11696.whole_ok BoxTrial.VBox11696.node_checks (by decide +kernel)
theorem marginK_11696 : BoxMarginAt BoxTrial.VBox11696.target (floorOfK 4000 11696 BoxTrial.VBox11696.target) :=
  boxMarginAt_mono marginAt_11696 (by decide +kernel)
open private BoxTrial.VBox11697.whole_ok BoxTrial.VBox11697.node_checks BoxTrial.VBox11697.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11697
/-- archive line 11697: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11697 : BoxMarginAt BoxTrial.VBox11697.target (1/12500 : ℚ) :=
  valueMarginAt BoxTrial.VBox11697.whole_ok BoxTrial.VBox11697.node_checks (by decide +kernel)
theorem marginK_11697 : BoxMarginAt BoxTrial.VBox11697.target (floorOfK 4000 11697 BoxTrial.VBox11697.target) :=
  boxMarginAt_mono marginAt_11697 (by decide +kernel)
open private BoxTrial.VBox11699.whole_ok BoxTrial.VBox11699.node_checks BoxTrial.VBox11699.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11699
/-- archive line 11699: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11699 : BoxMarginAt BoxTrial.VBox11699.target (43/1000000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11699.whole_ok BoxTrial.VBox11699.node_checks (by decide +kernel)
theorem marginK_11699 : BoxMarginAt BoxTrial.VBox11699.target (floorOfK 4000 11699 BoxTrial.VBox11699.target) :=
  boxMarginAt_mono marginAt_11699 (by decide +kernel)
open private BoxTrial.VBox11706.whole_ok BoxTrial.VBox11706.node_checks BoxTrial.VBox11706.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11706
/-- archive line 11706: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11706 : BoxMarginAt BoxTrial.VBox11706.target (1/10000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11706.whole_ok BoxTrial.VBox11706.node_checks (by decide +kernel)
theorem marginK_11706 : BoxMarginAt BoxTrial.VBox11706.target (floorOfK 4000 11706 BoxTrial.VBox11706.target) :=
  boxMarginAt_mono marginAt_11706 (by decide +kernel)
open private BoxTrial.VBox11708.whole_ok BoxTrial.VBox11708.node_checks BoxTrial.VBox11708.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11708
/-- archive line 11708: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11708 : BoxMarginAt BoxTrial.VBox11708.target (11/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11708.whole_ok BoxTrial.VBox11708.node_checks (by decide +kernel)
theorem marginK_11708 : BoxMarginAt BoxTrial.VBox11708.target (floorOfK 4000 11708 BoxTrial.VBox11708.target) :=
  boxMarginAt_mono marginAt_11708 (by decide +kernel)
open private BoxTrial.VBox11710.whole_ok BoxTrial.VBox11710.node_checks BoxTrial.VBox11710.lower from PerBoxGainProof.Enclosures.ValueBoxes.R11.VBox11710
/-- archive line 11710: value-route floor (exact sum rounded down to 2 digits) -/
theorem marginAt_11710 : BoxMarginAt BoxTrial.VBox11710.target (17/100000 : ℚ) :=
  valueMarginAt BoxTrial.VBox11710.whole_ok BoxTrial.VBox11710.node_checks (by decide +kernel)
theorem marginK_11710 : BoxMarginAt BoxTrial.VBox11710.target (floorOfK 4000 11710 BoxTrial.VBox11710.target) :=
  boxMarginAt_mono marginAt_11710 (by decide +kernel)
end BoxTrial.VAt_c078
